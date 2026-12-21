import 'package:intelli_homemaker_server/src/generated/protocol.dart';
import 'package:intelli_homemaker_server/src/services/app_user_service.dart';
import 'package:intelli_homemaker_server/src/services/family_group_service.dart';
import 'package:intelli_homemaker_server/src/services/fridge_item_service.dart';
import 'package:intelli_homemaker_server/src/services/scheduled_notify_instance_service.dart';
import 'package:intelli_homemaker_server/src/services/service_exceptions.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:uuid/uuid.dart' as uuid;

/// API quản lý thực phẩm trong tủ lạnh gia đình ([FridgeItem]).
///
/// Yêu cầu đăng nhập. Mọi thành viên trong nhóm gia đình đều có quyền xem, thêm,
/// sửa và xóa thực phẩm trong tủ lạnh của nhóm.
class FridgeItemEndpoint extends Endpoint {
  final FridgeItemService _fridgeItems = FridgeItemService();
  final FamilyGroupService _familyGroups = FamilyGroupService();
  final AppUserService _appUsers = AppUserService();
  final ScheduledNotifyInstanceService _notifications =
      ScheduledNotifyInstanceService();

  @override
  bool get requireLogin => true;

  /// Lấy danh sách thực phẩm trong tủ lạnh của nhóm gia đình [familyGroupId].
  Future<List<FridgeItem>> listByFamily(
    Session session,
    UuidValue familyGroupId, {
    int? limit,
    int? offset,
  }) async {
    final currentUser = await _requireCurrentAppUser(session);
    await _requireMembership(session, familyGroupId, currentUser.id!);

    return _fridgeItems.listForFamily(
      session,
      familyGroupId,
      limit: limit,
      offset: offset,
    );
  }

  /// Lấy chi tiết thực phẩm trong tủ lạnh theo [id].
  Future<FridgeItem> getById(Session session, UuidValue id) async {
    final currentUser = await _requireCurrentAppUser(session);
    final item = await _fridgeItems.getById(session, id);
    if (item == null) {
      throw const NotFoundException('Thực phẩm không tồn tại trong tủ lạnh.');
    }

    await _requireMembership(session, item.familyId, currentUser.id!);
    return item;
  }

  /// Thêm thực phẩm vào tủ lạnh.
  ///
  /// - Ép buộc sử dụng đơn vị cố định đã cấu hình cho thực phẩm.
  /// - Nếu thực phẩm đã có sẵn trong tủ lạnh của nhóm gia đình, hệ thống sẽ
  ///   cộng dồn số lượng thay vì tạo bản ghi trùng hoặc ghi đè mất dữ liệu cũ.
  Future<FridgeItem> create(Session session, FridgeItem item) async {
    final currentUser = await _requireCurrentAppUser(session);
    await _requireMembership(session, item.familyId, currentUser.id!);

    if (item.quantity == null || item.quantity! <= 0) {
      throw const ValidationException('Số lượng phải lớn hơn 0.');
    }

    final existing = await _fridgeItems.findByFamilyAndFood(
      session,
      item.familyId,
      item.foodItemId,
    );

    if (existing != null && existing.id != null) {
      final addQty = item.quantity!;
      final mergedQty = ((existing.quantity ?? 0) + addQty);
      // Ưu tiên hạn sử dụng gần hơn nếu cả 2 đều có expiry, hoặc lấy expiry mới nếu cũ chưa có
      final mergedExpiry = _mergeExpiry(existing.expiry, item.expiry);

      final updated = await _fridgeItems.update(
        session,
        existing.copyWith(
          quantity: mergedQty,
          expiry: mergedExpiry,
        ),
      );

      await _logTransaction(
        session,
        familyId: updated.familyId,
        foodItemId: updated.foodItemId,
        measuringUnitId: updated.measuringUnitId,
        quantityChange: addQty,
      );

      if (existing.expiry != updated.expiry) {
        await _syncExpiryNotifications(
          session,
          familyId: updated.familyId,
          itemId: updated.id!,
          foodItemId: updated.foodItemId,
          oldExpiry: existing.expiry,
          newExpiry: updated.expiry,
        );
      }

      return (await _fridgeItems.getById(session, updated.id!)) ?? updated;
    }

    final created = await _fridgeItems.create(session, item);

    await _logTransaction(
      session,
      familyId: created.familyId,
      foodItemId: created.foodItemId,
      measuringUnitId: created.measuringUnitId,
      quantityChange: created.quantity ?? 0,
    );

    if (created.expiry != null && created.id != null) {
      await _syncExpiryNotifications(
        session,
        familyId: created.familyId,
        itemId: created.id!,
        foodItemId: created.foodItemId,
        oldExpiry: null,
        newExpiry: created.expiry,
      );
    }

    return (created.id != null
            ? await _fridgeItems.getById(session, created.id!)
            : null) ??
        created;
  }

  DateTime? _mergeExpiry(DateTime? oldExpiry, DateTime? newExpiry) {
    if (oldExpiry == null) return newExpiry;
    if (newExpiry == null) return oldExpiry;
    return newExpiry.isBefore(oldExpiry) ? newExpiry : oldExpiry;
  }

  Future<void> _syncExpiryNotifications(
    Session session, {
    required UuidValue familyId,
    required UuidValue itemId,
    required UuidValue foodItemId,
    required DateTime? oldExpiry,
    required DateTime? newExpiry,
  }) async {
    if (oldExpiry != null) {
      await _deleteNotificationsForItem(session, familyId, itemId);
    }
    if (newExpiry == null) return;

    final food = await FoodItem.db.findById(session, foodItemId);
    final foodName = food?.name ?? 'Thực phẩm';
    final members = await _familyGroups.listMembers(session, familyId);

    final now = DateTime.now();
    final remindAt = newExpiry.subtract(const Duration(days: 3));
    final scheduledAt = remindAt.isBefore(now) ? now : remindAt;

    final notifications = [
      for (final member in members)
        ScheduledNotifyInstance(
          id: _reminderId(itemId, member.appUserId),
          description: 'Thực phẩm sắp hết hạn: $foodName',
          targetId: member.appUserId,
          scheduledAt: scheduledAt,
        ),
    ];

    if (notifications.isNotEmpty) {
      await _notifications.createBatch(session, notifications);
    }
  }

  /// Cập nhật thực phẩm trong tủ lạnh.
  /// Tự động đồng bộ lại lịch thông báo nhắc hết hạn nếu hạn sử dụng thay đổi.
  Future<FridgeItem> update(Session session, FridgeItem item) async {
    final itemId = item.id;
    if (itemId == null) {
      throw const ValidationException('ID không được để trống.');
    }

    final currentUser = await _requireCurrentAppUser(session);
    final existing = await _fridgeItems.getById(session, itemId);
    if (existing == null) {
      throw const NotFoundException('Thực phẩm không tồn tại trong tủ lạnh.');
    }

    await _requireMembership(session, existing.familyId, currentUser.id!);
    final updated = await _fridgeItems.update(session, item);

    final oldQty = existing.quantity ?? 0;
    final newQty = updated.quantity ?? 0;

    if (existing.foodItemId == updated.foodItemId &&
        existing.measuringUnitId == updated.measuringUnitId) {
      await _logTransaction(
        session,
        familyId: updated.familyId,
        foodItemId: updated.foodItemId,
        measuringUnitId: updated.measuringUnitId,
        quantityChange: newQty - oldQty,
      );
    } else {
      await _logTransaction(
        session,
        familyId: existing.familyId,
        foodItemId: existing.foodItemId,
        measuringUnitId: existing.measuringUnitId,
        quantityChange: -oldQty,
      );
      await _logTransaction(
        session,
        familyId: updated.familyId,
        foodItemId: updated.foodItemId,
        measuringUnitId: updated.measuringUnitId,
        quantityChange: newQty,
      );
    }

    if (existing.expiry != updated.expiry) {
      final food = await FoodItem.db.findById(session, existing.foodItemId);
      final foodName = food?.name ?? 'Thực phẩm';
      if (existing.expiry != null) {
        await _deleteNotificationsForItem(
          session,
          existing.familyId,
          existing.id!,
        );
      }

      if (updated.expiry != null) {
        final members = await _familyGroups.listMembers(
          session,
          updated.familyId,
        );
        final now = DateTime.now();
        final remindAt = updated.expiry!.subtract(const Duration(days: 3));
        final scheduledAt = remindAt.isBefore(now) ? now : remindAt;

        final notifications = [
          for (final member in members)
            ScheduledNotifyInstance(
              id: _reminderId(updated.id!, member.appUserId),
              description: 'Thực phẩm sắp hết hạn: $foodName',
              targetId: member.appUserId,
              scheduledAt: scheduledAt,
            ),
        ];

        if (notifications.isNotEmpty) {
          await _notifications.createBatch(session, notifications);
        }
      }
    }

    return updated;
  }

  /// Xóa thực phẩm khỏi tủ lạnh theo [id].
  /// Tự động xóa thông báo nhắc hết hạn tương ứng.
  Future<bool> delete(Session session, UuidValue id) async {
    final currentUser = await _requireCurrentAppUser(session);
    final existing = await _fridgeItems.getById(session, id);
    if (existing == null) {
      throw const NotFoundException('Thực phẩm không tồn tại trong tủ lạnh.');
    }

    await _requireMembership(session, existing.familyId, currentUser.id!);
    if (existing.expiry != null) {
      await _deleteNotificationsForItem(
        session,
        existing.familyId,
        existing.id!,
      );
    }

    await _logTransaction(
      session,
      familyId: existing.familyId,
      foodItemId: existing.foodItemId,
      measuringUnitId: existing.measuringUnitId,
      quantityChange: -(existing.quantity ?? 0),
    );

    return _fridgeItems.delete(session, id);
  }

  Future<void> _deleteNotificationsForItem(
    Session session,
    UuidValue familyId,
    UuidValue itemId,
  ) async {
    final members = await _familyGroups.listMembers(session, familyId);
    final memberIds = members.map((m) => m.appUserId).toSet();
    if (memberIds.isEmpty) return;

    final reminderIds = memberIds.map((id) => _reminderId(itemId, id)).toSet();
    await ScheduledNotifyInstance.db.deleteWhere(
      session,
      where: (t) => t.id.inSet(reminderIds),
    );
  }

  UuidValue _reminderId(UuidValue itemId, int memberId) => UuidValue.fromString(
    const uuid.Uuid().v5(
      uuid.Namespace.url.value,
      'fridge-reminder:${itemId.uuid}:$memberId',
    ),
  );

  Future<AppUser> _requireCurrentAppUser(Session session) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw const ForbiddenException('Yêu cầu đăng nhập.');
    }
    return _appUsers.getOrCreateByAuthUserId(session, authInfo.authUserId);
  }

  Future<void> _requireMembership(
    Session session,
    UuidValue familyGroupId,
    int appUserId,
  ) async {
    final isMember = await _familyGroups.isMember(
      session,
      familyGroupId,
      appUserId,
    );
    if (!isMember) {
      throw const ForbiddenException(
        'Bạn không phải là thành viên của nhóm gia đình này.',
      );
    }
  }

  Future<void> _logTransaction(
    Session session, {
    required UuidValue familyId,
    required UuidValue foodItemId,
    required UuidValue measuringUnitId,
    required double quantityChange,
  }) async {
    if (quantityChange.abs() < 1e-9) return;
    await FridgeTransaction.db.insertRow(
      session,
      FridgeTransaction(
        familyId: familyId,
        foodItemId: foodItemId,
        measuringUnitId: measuringUnitId,
        quantityChange: quantityChange,
        createdAt: DateTime.now(),
      ),
    );
  }
}
