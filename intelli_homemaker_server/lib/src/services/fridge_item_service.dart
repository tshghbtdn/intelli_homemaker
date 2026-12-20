import 'package:intelli_homemaker_server/src/generated/protocol.dart';
import 'package:intelli_homemaker_server/src/helpers/pagination_helper.dart';
import 'package:intelli_homemaker_server/src/services/service_exceptions.dart';
import 'package:serverpod/serverpod.dart';

/// Nghiệp vụ quản lý thực phẩm trong tủ lạnh gia đình ([FridgeItem]).
///
/// Service chỉ bảo vệ các invariant của dữ liệu và truy vấn DB;
/// việc kiểm tra quyền thành viên gia đình và tạo thông báo nhắc hạn
/// thuộc về tầng Endpoint.
class FridgeItemService {
  static final RegExp _unitTagRegex = RegExp(r'^\[UNIT:([^\]]+)\]\s*');

  /// Lấy danh sách thực phẩm trong tủ lạnh của nhóm gia đình [familyGroupId].
  Future<List<FridgeItem>> listForFamily(
    Session session,
    UuidValue familyGroupId, {
    int? limit,
    int? offset,
  }) {
    return FridgeItem.db.find(
      session,
      where: (t) => t.familyId.equals(familyGroupId),
      include: FridgeItem.include(
        foodItem: FoodItem.include(),
        measuringUnit: MeasuringUnit.include(),
      ),
      orderBy: (t) => t.createdAt,
      limit: PaginationHelper.limit(limit),
      offset: PaginationHelper.offset(offset),
    );
  }

  /// Lấy chi tiết thực phẩm trong tủ lạnh theo [id].
  Future<FridgeItem?> getById(Session session, UuidValue id) {
    return FridgeItem.db.findById(
      session,
      id,
      include: FridgeItem.include(
        family: FamilyGroup.include(),
        foodItem: FoodItem.include(),
        measuringUnit: MeasuringUnit.include(),
      ),
    );
  }

  /// Tìm thực phẩm đã có sẵn trong tủ lạnh của nhóm [familyGroupId] theo [foodItemId].
  Future<FridgeItem?> findByFamilyAndFood(
    Session session,
    UuidValue familyGroupId,
    UuidValue foodItemId,
  ) async {
    final rows = await FridgeItem.db.find(
      session,
      where: (t) =>
          t.familyId.equals(familyGroupId) & t.foodItemId.equals(foodItemId),
      include: FridgeItem.include(
        foodItem: FoodItem.include(),
        measuringUnit: MeasuringUnit.include(),
      ),
      orderBy: (t) => t.createdAt,
    );
    return rows.isEmpty ? null : rows.first;
  }

  /// Giải quyết đơn vị đo lường cố định được Admin cấu hình trên [FoodItem].
  /// Nếu [food] chưa gắn đơn vị cố định thì fallback về [fallbackUnitId].
  Future<UuidValue> resolveLockedUnitId(
    Session session,
    FoodItem food,
    UuidValue fallbackUnitId,
  ) async {
    final lockedUnitName = extractUnitName(food.description);
    if (lockedUnitName != null && lockedUnitName.isNotEmpty) {
      final allUnits = await MeasuringUnit.db.find(session);
      final target = lockedUnitName.toLowerCase();
      for (final u in allUnits) {
        if (u.id != null && u.name.trim().toLowerCase() == target) {
          return u.id!;
        }
      }
    }
    return fallbackUnitId;
  }

  static String? extractUnitName(String? rawDescription) {
    final text = (rawDescription ?? '').trim();
    if (text.isEmpty) return null;
    final match = _unitTagRegex.firstMatch(text);
    final unit = match?.group(1)?.trim();
    return (unit == null || unit.isEmpty) ? null : unit;
  }

  /// Thêm thực phẩm vào tủ lạnh (tạo dòng mới với đơn vị cố định).
  Future<FridgeItem> create(Session session, FridgeItem item) async {
    final normalized = await _validateAndNormalize(session, item);
    return FridgeItem.db.insertRow(session, normalized);
  }

  /// Cập nhật thông tin thực phẩm trong tủ lạnh.
  ///
  /// Giữ chặt `measuringUnitId` theo đơn vị cố định của thực phẩm.
  Future<FridgeItem> update(Session session, FridgeItem item) async {
    if (item.id == null) {
      throw const ValidationException('ID không được để trống.');
    }

    final existing = await FridgeItem.db.findById(session, item.id!);
    if (existing == null) {
      throw const NotFoundException('Thực phẩm không tồn tại trong tủ lạnh.');
    }

    final normalized = await _validateAndNormalize(
      session,
      item,
      existingUnitId: existing.measuringUnitId,
    );

    final updated = existing.copyWith(
      foodItemId: normalized.foodItemId,
      quantity: normalized.quantity,
      measuringUnitId: normalized.measuringUnitId,
      expiry: normalized.expiry,
    );

    return FridgeItem.db.updateRow(
      session,
      updated,
      columns: (t) => [
        t.foodItemId,
        t.quantity,
        t.measuringUnitId,
        t.expiry,
      ],
    );
  }

  /// Xóa thực phẩm khỏi tủ lạnh theo [id].
  Future<bool> delete(Session session, UuidValue id) async {
    final existing = await FridgeItem.db.findById(session, id);
    if (existing == null) {
      throw const NotFoundException('Thực phẩm không tồn tại trong tủ lạnh.');
    }

    final deleted = await FridgeItem.db.deleteRow(session, existing);
    return deleted.id != null;
  }

  Future<FridgeItem> _validateAndNormalize(
    Session session,
    FridgeItem item, {
    UuidValue? existingUnitId,
  }) async {
    if (item.quantity == null || item.quantity! <= 0) {
      throw const ValidationException('Số lượng phải lớn hơn 0.');
    }

    final food = await FoodItem.db.findById(session, item.foodItemId);
    if (food == null) {
      throw const ValidationException('Thực phẩm không tồn tại.');
    }

    final lockedUnitId = await resolveLockedUnitId(
      session,
      food,
      existingUnitId ?? item.measuringUnitId,
    );

    final unit = await MeasuringUnit.db.findById(session, lockedUnitId);
    if (unit == null) {
      throw const ValidationException('Đơn vị đo lường không tồn tại.');
    }

    return item.copyWith(measuringUnitId: lockedUnitId);
  }
}