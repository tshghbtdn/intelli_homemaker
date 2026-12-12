import 'package:intelli_homemaker_server/src/generated/protocol.dart';
import 'package:intelli_homemaker_server/src/helpers/pagination_helper.dart';
import 'package:intelli_homemaker_server/src/services/service_exceptions.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

/// Quản lý bản ghi [AppUser] gắn với tài khoản đăng nhập (auth user).
///
/// Dự án chưa có hook tạo [AppUser] khi đăng ký, nên bản ghi được tạo lười
/// (lazy) ở lần đầu người dùng gọi một API cần đến nó.
class AppUserService {
  /// Lấy [AppUser] của [authUserId]; tạo mới nếu chưa có.
  ///
  /// Không gọi hàm này bên trong một transaction: khi hai request cùng tạo,
  /// insert thất bại làm hỏng transaction đang mở.
  Future<AppUser> getOrCreateByAuthUserId(
    Session session,
    UuidValue authUserId,
  ) async {
    final existing = await _findByAuthUserId(session, authUserId);
    if (existing != null) return existing;

    try {
      return await AppUser.db.insertRow(
        session,
        AppUser(authUserId: authUserId),
      );
    } on DatabaseException {
      // Unique index trên authUserId: request song song đã tạo trước.
      final created = await _findByAuthUserId(session, authUserId);
      if (created != null) return created;
      rethrow;
    }
  }

  /// Tìm [AppUser] theo email đăng nhập; `null` nếu không có tài khoản.
  Future<AppUser?> getOrCreateByEmail(Session session, String email) async {
    final normalized = email.trim().toLowerCase();
    final account = await EmailAccount.db.findFirstRow(
      session,
      where: (t) => t.email.equals(normalized),
    );
    if (account == null) return null;
    return getOrCreateByAuthUserId(session, account.authUserId);
  }

  Future<AppUser?> _findByAuthUserId(Session session, UuidValue authUserId) {
    return AppUser.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
  }

  /// Cập nhật hoặc xóa (`null`) FCM token cho [appUserId].
  Future<AppUser> updateFcmToken(
    Session session,
    int appUserId,
    String? fcmToken,
  ) async {
    final existing = await AppUser.db.findById(session, appUserId);
    if (existing == null) {
      throw const NotFoundException('Người dùng không tồn tại.');
    }

    final normalized = fcmToken?.trim();
    final updated = existing.copyWith(
      fcmToken: (normalized == null || normalized.isEmpty) ? null : normalized,
    );
    return AppUser.db.updateRow(
      session,
      updated,
      columns: (t) => [t.fcmToken],
    );
  }

  /// Lấy danh sách tất cả [AppUser] kèm thông tin [AuthUser].
  Future<List<AppUser>> listAll(
    Session session, {
    int? limit,
    int? offset,
  }) {
    return AppUser.db.find(
      session,
      include: AppUser.include(authUser: AuthUser.include()),
      orderBy: (t) => t.id,
      limit: PaginationHelper.limit(limit),
      offset: PaginationHelper.offset(offset),
    );
  }

  /// Lấy [AppUser] theo ID kèm thông tin [AuthUser].
  Future<AppUser?> getByIdWithAuth(Session session, int appUserId) {
    return AppUser.db.findById(
      session,
      appUserId,
      include: AppUser.include(authUser: AuthUser.include()),
    );
  }

  /// Lấy email [authUserId]
  Future<String?> getEmailByAuthUserId(
    Session session,
    UuidValue authUserId,
  ) async {
    final account = await EmailAccount.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    return account?.email;
  }

  /// Cấp / gỡ quyền [Scope.admin] cho [targetAuthUserId].
  Future<AppUser> setAdminRole(
    Session session, {
    required UuidValue targetAuthUserId,
    required bool isAdmin,
    required UuidValue currentAdminAuthUserId,
  }) async {
    if (!isAdmin && targetAuthUserId == currentAdminAuthUserId) {
      throw const ValidationException(
        'Không thể tự gỡ quyền quản trị của chính mình.',
      );
    }

    final existing = await _findByAuthUserId(session, targetAuthUserId);
    if (existing == null) {
      throw const NotFoundException('Người dùng không tồn tại.');
    }

    final authUser = await AuthServices.instance.authUsers.get(
      session,
      authUserId: targetAuthUserId,
    );
    final updatedScopes = {...authUser.scopes};
    if (isAdmin) {
      updatedScopes.add(Scope.admin);
    } else {
      updatedScopes.remove(Scope.admin);
    }

    await AuthServices.instance.authUsers.update(
      session,
      authUserId: targetAuthUserId,
      scopes: updatedScopes,
    );

    return (await getByIdWithAuth(session, existing.id!))!;
  }

  /// Khóa / mở khóa tài khoản [targetAuthUserId].
  Future<AppUser> setBlocked(
    Session session, {
    required UuidValue targetAuthUserId,
    required bool blocked,
    required UuidValue currentAdminAuthUserId,
  }) async {
    if (blocked && targetAuthUserId == currentAdminAuthUserId) {
      throw const ValidationException(
        'Không thể tự khóa tài khoản của chính mình.',
      );
    }

    final existing = await _findByAuthUserId(session, targetAuthUserId);
    if (existing == null) {
      throw const NotFoundException('Người dùng không tồn tại.');
    }

    await AuthServices.instance.authUsers.update(
      session,
      authUserId: targetAuthUserId,
      blocked: blocked,
    );

    return (await getByIdWithAuth(session, existing.id!))!;
  }

  /// Xóa tài khoản
  Future<void> deleteUser(
    Session session, {
    required UuidValue targetAuthUserId,
    required UuidValue currentAdminAuthUserId,
  }) async {
    if (targetAuthUserId == currentAdminAuthUserId) {
      throw const ValidationException(
        'Không thể tự xóa tài khoản của chính mình.',
      );
    }

    final existing = await _findByAuthUserId(session, targetAuthUserId);
    if (existing == null) {
      throw const NotFoundException('Người dùng không tồn tại.');
    }

    try {
      await AuthServices.instance.authUsers.delete(
        session,
        authUserId: targetAuthUserId,
      );
    } on DatabaseException catch (e) {
      session.log(
        'Không xóa được người dùng $targetAuthUserId: $e',
        level: LogLevel.warning,
      );
      throw const ConflictException(
        'Người dùng đang là trưởng nhóm hoặc có dữ liệu liên quan nên chưa thể xóa.',
      );
    }
  }
}
