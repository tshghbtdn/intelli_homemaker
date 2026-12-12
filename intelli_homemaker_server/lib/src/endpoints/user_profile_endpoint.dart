import 'package:intelli_homemaker_server/src/services/app_user_service.dart';
import 'package:intelli_homemaker_server/src/services/service_exceptions.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

/// Endpoint quản lý thông tin cá nhân của người dùng đã đăng nhập.
///
/// Thừa kế các hàm chuẩn từ [UserProfileEditBaseEndpoint]:
/// - `get(session)`: Lấy thông tin [UserProfileModel] (email, userName, fullName).
/// - `changeUserName(session, userName)`: Đổi tên hiển thị ngắn/nickname.
/// - `changeFullName(session, fullName)`: Đổi họ và tên đầy đủ.
/// - `removeUserImage(session)`: Xóa ảnh đại diện.
/// - `setUserImage(session, image)`: Cập nhật ảnh đại diện dạng bytes.
class UserProfileEndpoint extends UserProfileEditBaseEndpoint {
  @override
  bool get requireLogin => true;

  Future<void> _ensureProfileExists(
    Session session,
    UuidValue authUserId,
  ) async {
    final existing = await userProfiles.maybeFindUserProfileByUserId(
      session,
      authUserId,
    );
    if (existing == null) {
      final account = await EmailAccount.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authUserId),
      );
      final email = account?.email;
      await userProfiles.createUserProfile(
        session,
        authUserId,
        UserProfileData(
          email: email,
          userName: email != null && email.contains('@')
              ? email.split('@').first
              : null,
        ),
      );
    }
  }

  @override
  Future<UserProfileModel> get(final Session session) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw const ForbiddenException('Yêu cầu đăng nhập.');
    }
    final authUserId = authInfo.authUserId;
    await _ensureProfileExists(session, authUserId);
    return super.get(session);
  }

  @override
  Future<UserProfileModel> changeUserName(
    final Session session,
    final String? userName,
  ) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw const ForbiddenException('Yêu cầu đăng nhập.');
    }
    await _ensureProfileExists(session, authInfo.authUserId);
    return super.changeUserName(session, userName);
  }

  @override
  Future<UserProfileModel> changeFullName(
    final Session session,
    final String? fullName,
  ) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw const ForbiddenException('Yêu cầu đăng nhập.');
    }
    await _ensureProfileExists(session, authInfo.authUserId);
    return super.changeFullName(session, fullName);
  }

  /// Cập nhật hoặc xóa (`null`) FCM token của người dùng hiện tại.
  Future<void> updateFcmToken(Session session, String? fcmToken) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw const ForbiddenException('Yêu cầu đăng nhập.');
    }
    final appUsers = AppUserService();
    final appUser = await appUsers.getOrCreateByAuthUserId(
      session,
      authInfo.authUserId,
    );
    await appUsers.updateFcmToken(session, appUser.id!, fcmToken);
  }

  /// Tự xóa tài khoản của chính mình.
  Future<void> deleteMe(Session session) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw const ForbiddenException('Yêu cầu đăng nhập.');
    }

    try {
      await AuthServices.instance.authUsers.delete(
        session,
        authUserId: authInfo.authUserId,
      );
    } on DatabaseException catch (e) {
      session.log(
        'Không thể xóa tài khoản ${authInfo.authUserId}: $e',
        level: LogLevel.warning,
      );
      throw const ConflictException(
        'Không thể xóa tài khoản do đang là trưởng nhóm gia đình hoặc có dữ liệu liên kết.',
      );
    }
  }
}
