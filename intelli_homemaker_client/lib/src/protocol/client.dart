/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:http/http.dart' as _i85jenna;
import 'package:intelli_homemaker_client/src/protocol/app_user.dart'
    as _ik066mrt;
import 'package:intelli_homemaker_client/src/protocol/category.dart'
    as _i84vwr39;
import 'package:intelli_homemaker_client/src/protocol/category_food_item.dart'
    as _izcqmkb1;
import 'package:intelli_homemaker_client/src/protocol/family_group.dart'
    as _ia8mvgin;
import 'package:intelli_homemaker_client/src/protocol/family_group_app_user.dart'
    as _ialmqlwy;
import 'package:intelli_homemaker_client/src/protocol/family_task.dart'
    as _ijd0lc37;
import 'package:intelli_homemaker_client/src/protocol/food_item.dart'
    as _ixm5jmpo;
import 'package:intelli_homemaker_client/src/protocol/fridge_food_monthly_stat.dart'
    as _i6zhq424;
import 'package:intelli_homemaker_client/src/protocol/fridge_Item.dart'
    as _ifbb5uaf;
import 'package:intelli_homemaker_client/src/protocol/meal_plan_entry.dart'
    as _ilmf0lor;
import 'package:intelli_homemaker_client/src/protocol/meal_recipe.dart'
    as _i4di53mu;
import 'package:intelli_homemaker_client/src/protocol/meal_recipe_suggestion.dart'
    as _i3c28jfb;
import 'package:intelli_homemaker_client/src/protocol/meal_suggestion_range.dart'
    as _iixgci2n;
import 'package:intelli_homemaker_client/src/protocol/meal_suggestion_sort.dart'
    as _i9t28r8u;
import 'package:intelli_homemaker_client/src/protocol/measuring_unit.dart'
    as _iwlxyl1a;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailIdpBaseEndpoint], the email identity provider endpoints
/// are made available on the server and enable the corresponding sign-in widget
/// on the client.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// API nhóm gia đình.
///
/// Phân quyền:
/// - Mọi method yêu cầu đăng nhập.
/// - Xem nhóm / danh sách thành viên: chỉ thành viên của nhóm.
/// - Đổi tên, thêm thành viên, xóa nhóm: chỉ trưởng nhóm (người tạo).
/// - Xóa thành viên: trưởng nhóm xóa bất kỳ ai (trừ chính mình), hoặc một
///   thành viên tự rời nhóm.
/// {@category Endpoint}
class EndpointFamilyGroup extends _isc.EndpointRef {
  EndpointFamilyGroup(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'familyGroup';

  /// Tạo nhóm; người gọi trở thành trưởng nhóm và thành viên đầu tiên.
  _ida.Future<_ia8mvgin.FamilyGroup> create(String name) =>
      caller.callServerEndpoint<_ia8mvgin.FamilyGroup>(
        'familyGroup',
        'create',
        {'name': name},
      );

  /// Các nhóm người gọi đang tham gia.
  _ida.Future<List<_ia8mvgin.FamilyGroup>> listMine() =>
      caller.callServerEndpoint<List<_ia8mvgin.FamilyGroup>>(
        'familyGroup',
        'listMine',
        {},
      );

  _ida.Future<_ia8mvgin.FamilyGroup> getById(_isc.UuidValue groupId) =>
      caller.callServerEndpoint<_ia8mvgin.FamilyGroup>(
        'familyGroup',
        'getById',
        {'groupId': groupId},
      );

  _ida.Future<List<_ialmqlwy.FamilyGroupAppUser>> listMembers(
    _isc.UuidValue groupId,
  ) => caller.callServerEndpoint<List<_ialmqlwy.FamilyGroupAppUser>>(
    'familyGroup',
    'listMembers',
    {'groupId': groupId},
  );

  _ida.Future<_ia8mvgin.FamilyGroup> rename(
    _isc.UuidValue groupId,
    String name,
  ) => caller.callServerEndpoint<_ia8mvgin.FamilyGroup>(
    'familyGroup',
    'rename',
    {
      'groupId': groupId,
      'name': name,
    },
  );

  /// Thêm thành viên bằng email đăng nhập của họ (chỉ trưởng nhóm).
  _ida.Future<_ialmqlwy.FamilyGroupAppUser> addMemberByEmail(
    _isc.UuidValue groupId,
    String email,
  ) => caller.callServerEndpoint<_ialmqlwy.FamilyGroupAppUser>(
    'familyGroup',
    'addMemberByEmail',
    {
      'groupId': groupId,
      'email': email,
    },
  );

  /// Xóa [appUserId] khỏi nhóm, hoặc tự rời nhóm khi [appUserId] là chính mình.
  _ida.Future<void> removeMember(
    _isc.UuidValue groupId,
    int appUserId,
  ) => caller.callServerEndpoint<void>(
    'familyGroup',
    'removeMember',
    {
      'groupId': groupId,
      'appUserId': appUserId,
    },
  );

  /// Xóa nhóm (chỉ trưởng nhóm).
  _ida.Future<void> delete(_isc.UuidValue groupId) =>
      caller.callServerEndpoint<void>(
        'familyGroup',
        'delete',
        {'groupId': groupId},
      );
}

/// API quản lý công việc gia đình ([FamilyTask]).
///
/// Yêu cầu đăng nhập. Mọi thao tác đều kiểm tra quyền thành viên trong nhóm gia đình
/// tương ứng trước khi xử lý.
/// {@category Endpoint}
class EndpointFamilyTask extends _isc.EndpointRef {
  EndpointFamilyTask(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'familyTask';

  /// Tạo công việc mới trong nhóm gia đình.
  ///
  /// Người gọi phải là thành viên nhóm. Người được giao việc (`assignedToId`)
  /// cũng phải là thành viên nhóm.
  /// Nếu có hạn chót (`dueDate`), tự động lên lịch thông báo nhắc việc.
  _ida.Future<_ijd0lc37.FamilyTask> create(_ijd0lc37.FamilyTask task) =>
      caller.callServerEndpoint<_ijd0lc37.FamilyTask>(
        'familyTask',
        'create',
        {'task': task},
      );

  /// Lấy danh sách công việc của nhóm gia đình [familyGroupId].
  ///
  /// Người gọi phải là thành viên của nhóm. Công việc cá nhân chỉ hiển thị cho người tạo.
  _ida.Future<List<_ijd0lc37.FamilyTask>> listByFamily(
    _isc.UuidValue familyGroupId, {
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_ijd0lc37.FamilyTask>>(
    'familyTask',
    'listByFamily',
    {
      'familyGroupId': familyGroupId,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Lấy chi tiết công việc theo [taskId].
  ///
  /// Người gọi phải là thành viên của nhóm gia đình sở hữu công việc này.
  _ida.Future<_ijd0lc37.FamilyTask> getById(_isc.UuidValue taskId) =>
      caller.callServerEndpoint<_ijd0lc37.FamilyTask>(
        'familyTask',
        'getById',
        {'taskId': taskId},
      );

  /// Cập nhật thông tin công việc.
  ///
  /// Người gọi phải là thành viên của nhóm gia đình sở hữu công việc này.
  /// Nếu chỉ định người thực hiện mới (`assignedToId`), người đó cũng phải là thành viên nhóm.
  _ida.Future<_ijd0lc37.FamilyTask> update(_ijd0lc37.FamilyTask task) =>
      caller.callServerEndpoint<_ijd0lc37.FamilyTask>(
        'familyTask',
        'update',
        {'task': task},
      );

  /// Xóa công việc theo [taskId].
  ///
  /// Người gọi phải là thành viên của nhóm gia đình sở hữu công việc này.
  _ida.Future<bool> delete(_isc.UuidValue taskId) =>
      caller.callServerEndpoint<bool>(
        'familyTask',
        'delete',
        {'taskId': taskId},
      );
}

/// API quản lý thực phẩm trong tủ lạnh gia đình ([FridgeItem]).
///
/// Yêu cầu đăng nhập. Mọi thành viên trong nhóm gia đình đều có quyền xem, thêm,
/// sửa và xóa thực phẩm trong tủ lạnh của nhóm.
/// {@category Endpoint}
class EndpointFridgeItem extends _isc.EndpointRef {
  EndpointFridgeItem(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'fridgeItem';

  /// Lấy danh sách thực phẩm trong tủ lạnh của nhóm gia đình [familyGroupId].
  _ida.Future<List<_ifbb5uaf.FridgeItem>> listByFamily(
    _isc.UuidValue familyGroupId, {
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_ifbb5uaf.FridgeItem>>(
    'fridgeItem',
    'listByFamily',
    {
      'familyGroupId': familyGroupId,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Lấy chi tiết thực phẩm trong tủ lạnh theo [id].
  _ida.Future<_ifbb5uaf.FridgeItem> getById(_isc.UuidValue id) =>
      caller.callServerEndpoint<_ifbb5uaf.FridgeItem>(
        'fridgeItem',
        'getById',
        {'id': id},
      );

  /// Thêm thực phẩm vào tủ lạnh.
  ///
  /// Nếu thực phẩm có hạn sử dụng (`expiry`), hệ thống sẽ tự động lên lịch thông báo
  /// nhắc hết hạn cho tất cả thành viên hiện tại trong nhóm gia đình.
  _ida.Future<_ifbb5uaf.FridgeItem> create(_ifbb5uaf.FridgeItem item) =>
      caller.callServerEndpoint<_ifbb5uaf.FridgeItem>(
        'fridgeItem',
        'create',
        {'item': item},
      );

  /// Cập nhật thực phẩm trong tủ lạnh.
  /// Tự động đồng bộ lại lịch thông báo nhắc hết hạn nếu hạn sử dụng thay đổi.
  _ida.Future<_ifbb5uaf.FridgeItem> update(_ifbb5uaf.FridgeItem item) =>
      caller.callServerEndpoint<_ifbb5uaf.FridgeItem>(
        'fridgeItem',
        'update',
        {'item': item},
      );

  /// Xóa thực phẩm khỏi tủ lạnh theo [id].
  /// Tự động xóa thông báo nhắc hết hạn tương ứng.
  _ida.Future<bool> delete(_isc.UuidValue id) =>
      caller.callServerEndpoint<bool>(
        'fridgeItem',
        'delete',
        {'id': id},
      );
}

/// API thống kê mua sắm và tiêu thụ thực phẩm theo tháng của nhóm gia đình.
/// {@category Endpoint}
class EndpointFridgeStats extends _isc.EndpointRef {
  EndpointFridgeStats(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'fridgeStats';

  /// Lấy báo cáo thống kê thực phẩm của gia đình [familyGroupId] trong [year]/[month].
  _ida.Future<List<_i6zhq424.FridgeFoodMonthlyStat>> getMonthlyStats(
    _isc.UuidValue familyGroupId, {
    required int year,
    required int month,
  }) => caller.callServerEndpoint<List<_i6zhq424.FridgeFoodMonthlyStat>>(
    'fridgeStats',
    'getMonthlyStats',
    {
      'familyGroupId': familyGroupId,
      'year': year,
      'month': month,
    },
  );
}

/// API xử lý ảnh (lưu trong storage `datacloud`).
///
/// Đường dẫn ảnh: `<Type>/<id>/<version>`
/// - Ảnh thực phẩm:  `FoodItem/<uuid>/<version>`   (chỉ admin)
/// - Ảnh danh mục:   `Category/<uuid>/<version>`   (chỉ admin)
/// - Avatar cá nhân: `User/Avatar/<appUserId>/<version>` (chính chủ)
///
/// Mỗi lần tạo sinh một version mới và chỉ giữ 5 version mới nhất; "sửa ảnh"
/// do client thực hiện bằng cách tạo ảnh mới (hoặc xóa rồi tạo). Xóa sẽ xóa mọi
/// version. Xóa thực phẩm hoặc danh mục cũng xóa mọi version ảnh của nó. Ảnh tối đa 2MB
/// (xem `maxRequestSize` trong config để request đủ lớn).
///
/// `getFoodItemImage` / `getCategoryImage` / `getUserAvatar` đọc ảnh version mới
/// nhất, trả về `null` nếu chưa có; ai đăng nhập cũng đọc được, không cần admin.
/// {@category Endpoint}
class EndpointImage extends _isc.EndpointRef {
  EndpointImage(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'image';

  /// Thêm ảnh (version mới) cho thực phẩm; trả về path đã lưu.
  _ida.Future<String> createFoodItemImage(
    _isc.UuidValue foodItemId,
    _idt.ByteData data,
  ) => caller.callServerEndpoint<String>(
    'image',
    'createFoodItemImage',
    {
      'foodItemId': foodItemId,
      'data': data,
    },
  );

  /// Xóa mọi version ảnh của thực phẩm; trả về số ảnh đã xóa.
  ///
  /// Không yêu cầu thực phẩm còn tồn tại để dọn được ảnh mồ côi.
  _ida.Future<int> deleteFoodItemImage(_isc.UuidValue foodItemId) =>
      caller.callServerEndpoint<int>(
        'image',
        'deleteFoodItemImage',
        {'foodItemId': foodItemId},
      );

  /// Ảnh version mới nhất của thực phẩm; `null` nếu chưa có ảnh. Ai đăng nhập
  /// cũng đọc được (khớp quyền đọc của `FoodItemEndpoint`).
  _ida.Future<_idt.ByteData?> getFoodItemImage(_isc.UuidValue foodItemId) =>
      caller.callServerEndpoint<_idt.ByteData?>(
        'image',
        'getFoodItemImage',
        {'foodItemId': foodItemId},
      );

  /// Thêm ảnh (version mới) cho danh mục; trả về path đã lưu.
  _ida.Future<String> createCategoryImage(
    _isc.UuidValue categoryId,
    _idt.ByteData data,
  ) => caller.callServerEndpoint<String>(
    'image',
    'createCategoryImage',
    {
      'categoryId': categoryId,
      'data': data,
    },
  );

  /// Xóa mọi version ảnh của danh mục; trả về số ảnh đã xóa.
  _ida.Future<int> deleteCategoryImage(_isc.UuidValue categoryId) =>
      caller.callServerEndpoint<int>(
        'image',
        'deleteCategoryImage',
        {'categoryId': categoryId},
      );

  /// Ảnh version mới nhất của danh mục; `null` nếu chưa có ảnh. Ai đăng nhập
  /// cũng đọc được (khớp quyền đọc của `CategoryEndpoint`).
  _ida.Future<_idt.ByteData?> getCategoryImage(_isc.UuidValue categoryId) =>
      caller.callServerEndpoint<_idt.ByteData?>(
        'image',
        'getCategoryImage',
        {'categoryId': categoryId},
      );

  /// Thêm avatar (version mới) cho người gọi; trả về path đã lưu.
  _ida.Future<String> createUserAvatar(_idt.ByteData data) =>
      caller.callServerEndpoint<String>(
        'image',
        'createUserAvatar',
        {'data': data},
      );

  /// Xóa mọi version avatar của người gọi; trả về số ảnh đã xóa.
  _ida.Future<int> deleteUserAvatar() => caller.callServerEndpoint<int>(
    'image',
    'deleteUserAvatar',
    {},
  );

  /// Avatar version mới nhất; `null` nếu chưa có ảnh.
  ///
  /// [appUserId] xác định người dùng cần xem (ví dụ thành viên khác trong gia đình).
  /// Avatar không phải dữ liệu nhạy cảm nên ai đăng nhập cũng xem được.
  _ida.Future<_idt.ByteData?> getUserAvatar(int appUserId) =>
      caller.callServerEndpoint<_idt.ByteData?>(
        'image',
        'getUserAvatar',
        {'appUserId': appUserId},
      );

  /// Avatar của chính người gọi.
  _ida.Future<_idt.ByteData?> getMyAvatar() =>
      caller.callServerEndpoint<_idt.ByteData?>(
        'image',
        'getMyAvatar',
        {},
      );

  /// Thêm ảnh (version mới) cho công thức nấu ăn; chỉ chủ sở hữu hoặc Admin.
  _ida.Future<String> createMealRecipeImage(
    _isc.UuidValue recipeId,
    _idt.ByteData data,
  ) => caller.callServerEndpoint<String>(
    'image',
    'createMealRecipeImage',
    {
      'recipeId': recipeId,
      'data': data,
    },
  );

  /// Xóa mọi version ảnh của công thức; chỉ chủ sở hữu hoặc Admin.
  _ida.Future<int> deleteMealRecipeImage(_isc.UuidValue recipeId) =>
      caller.callServerEndpoint<int>(
        'image',
        'deleteMealRecipeImage',
        {'recipeId': recipeId},
      );

  /// Lấy ảnh mới nhất của công thức; trả về null nếu chưa có ảnh.
  _ida.Future<_idt.ByteData?> getMealRecipeImage(_isc.UuidValue recipeId) =>
      caller.callServerEndpoint<_idt.ByteData?>(
        'image',
        'getMealRecipeImage',
        {'recipeId': recipeId},
      );
}

/// API quản lý kế hoạch bữa ăn ([MealPlanEntry]).
///
/// Yêu cầu đăng nhập. Mọi thành viên trong nhóm gia đình đều có quyền xem, tạo,
/// sửa và xóa kế hoạch bữa ăn của nhóm.
/// {@category Endpoint}
class EndpointMealPlanEntry extends _isc.EndpointRef {
  EndpointMealPlanEntry(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'mealPlanEntry';

  /// Lấy danh sách kế hoạch bữa ăn của nhóm gia đình [familyGroupId].
  _ida.Future<List<_ilmf0lor.MealPlanEntry>> listByFamily(
    _isc.UuidValue familyGroupId, {
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_ilmf0lor.MealPlanEntry>>(
    'mealPlanEntry',
    'listByFamily',
    {
      'familyGroupId': familyGroupId,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Lấy chi tiết kế hoạch bữa ăn theo [id].
  _ida.Future<_ilmf0lor.MealPlanEntry> getById(_isc.UuidValue id) =>
      caller.callServerEndpoint<_ilmf0lor.MealPlanEntry>(
        'mealPlanEntry',
        'getById',
        {'id': id},
      );

  /// Tạo một kế hoạch bữa ăn mới cho nhóm gia đình.
  _ida.Future<_ilmf0lor.MealPlanEntry> create(_ilmf0lor.MealPlanEntry entry) =>
      caller.callServerEndpoint<_ilmf0lor.MealPlanEntry>(
        'mealPlanEntry',
        'create',
        {'entry': entry},
      );

  /// Cập nhật kế hoạch bữa ăn.
  _ida.Future<_ilmf0lor.MealPlanEntry> update(_ilmf0lor.MealPlanEntry entry) =>
      caller.callServerEndpoint<_ilmf0lor.MealPlanEntry>(
        'mealPlanEntry',
        'update',
        {'entry': entry},
      );

  /// Xóa kế hoạch bữa ăn theo [id].
  _ida.Future<bool> delete(_isc.UuidValue id) =>
      caller.callServerEndpoint<bool>(
        'mealPlanEntry',
        'delete',
        {'id': id},
      );
}

/// API công thức nấu ăn.
/// {@category Endpoint}
class EndpointMealRecipe extends _isc.EndpointRef {
  EndpointMealRecipe(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'mealRecipe';

  /// Tạo công thức. `id` và `createdAt` trong [recipe] bị bỏ qua.
  _ida.Future<_i4di53mu.MealRecipe> create(_i4di53mu.MealRecipe recipe) =>
      caller.callServerEndpoint<_i4di53mu.MealRecipe>(
        'mealRecipe',
        'create',
        {'recipe': recipe},
      );

  /// Cập nhật công thức (chỉ người tạo hoặc Admin).
  _ida.Future<_i4di53mu.MealRecipe> update(_i4di53mu.MealRecipe recipe) =>
      caller.callServerEndpoint<_i4di53mu.MealRecipe>(
        'mealRecipe',
        'update',
        {'recipe': recipe},
      );

  /// Xóa công thức (chỉ người tạo hoặc Admin).
  _ida.Future<void> delete(_isc.UuidValue id) =>
      caller.callServerEndpoint<void>(
        'mealRecipe',
        'delete',
        {'id': id},
      );

  _ida.Future<_i4di53mu.MealRecipe> getById(_isc.UuidValue id) =>
      caller.callServerEndpoint<_i4di53mu.MealRecipe>(
        'mealRecipe',
        'getById',
        {'id': id},
      );

  /// Danh sách công thức do người gọi tạo.
  _ida.Future<List<_i4di53mu.MealRecipe>> listMine({
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_i4di53mu.MealRecipe>>(
    'mealRecipe',
    'listMine',
    {
      'limit': limit,
      'offset': offset,
    },
  );

  /// Danh sách công thức chia sẻ cho nhóm gia đình.
  _ida.Future<List<_i4di53mu.MealRecipe>> listFamily(
    _isc.UuidValue familyGroupId, {
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_i4di53mu.MealRecipe>>(
    'mealRecipe',
    'listFamily',
    {
      'familyGroupId': familyGroupId,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Khám phá công thức công khai (toàn hệ thống).
  _ida.Future<List<_i4di53mu.MealRecipe>> listPublic({
    String? search,
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_i4di53mu.MealRecipe>>(
    'mealRecipe',
    'listPublic',
    {
      'search': search,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Danh sách công thức người dùng đã lưu (bookmark).
  _ida.Future<List<_i4di53mu.MealRecipe>> listSaved({
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_i4di53mu.MealRecipe>>(
    'mealRecipe',
    'listSaved',
    {
      'limit': limit,
      'offset': offset,
    },
  );

  /// Lưu công thức (bookmark).
  _ida.Future<bool> saveBookmark(_isc.UuidValue recipeId) =>
      caller.callServerEndpoint<bool>(
        'mealRecipe',
        'saveBookmark',
        {'recipeId': recipeId},
      );

  /// Bỏ lưu công thức (unbookmark).
  _ida.Future<bool> removeBookmark(_isc.UuidValue recipeId) =>
      caller.callServerEndpoint<bool>(
        'mealRecipe',
        'removeBookmark',
        {'recipeId': recipeId},
      );

  /// Danh sách công thức mà người gọi có quyền xem.
  _ida.Future<List<_i4di53mu.MealRecipe>> list({
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_i4di53mu.MealRecipe>>(
    'mealRecipe',
    'list',
    {
      'limit': limit,
      'offset': offset,
    },
  );
}

/// API gợi ý bữa ăn dựa trên thực phẩm trong tủ lạnh gia đình.
/// {@category Endpoint}
class EndpointMealSuggestion extends _isc.EndpointRef {
  EndpointMealSuggestion(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'mealSuggestion';

  /// Gợi ý danh sách công thức nấu ăn cho nhóm gia đình [familyGroupId].
  _ida.Future<List<_i3c28jfb.MealRecipeSuggestion>> suggestForFamily(
    _isc.UuidValue familyGroupId, {
    _i9t28r8u.MealSuggestionSort? sort,
    _iixgci2n.MealSuggestionRange? range,
  }) => caller.callServerEndpoint<List<_i3c28jfb.MealRecipeSuggestion>>(
    'mealSuggestion',
    'suggestForFamily',
    {
      'familyGroupId': familyGroupId,
      'sort': sort,
      'range': range,
    },
  );
}

/// API quản trị tài khoản người dùng hệ thống.
/// Chỉ người dùng [Scope.admin] mới gọi được.
/// {@category Endpoint}
class EndpointUserAdmin extends _isc.EndpointRef {
  EndpointUserAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'userAdmin';

  /// Lấy danh sách tài khoản
  _ida.Future<List<_ik066mrt.AppUser>> listUsers({
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_ik066mrt.AppUser>>(
    'userAdmin',
    'listUsers',
    {
      'limit': limit,
      'offset': offset,
    },
  );

  /// Tìm tài khoản theo email đăng nhập
  _ida.Future<_ik066mrt.AppUser?> findByEmail(String email) =>
      caller.callServerEndpoint<_ik066mrt.AppUser?>(
        'userAdmin',
        'findByEmail',
        {'email': email},
      );

  /// Lấy email theo [authUserId].
  _ida.Future<String?> getEmail(_isc.UuidValue authUserId) =>
      caller.callServerEndpoint<String?>(
        'userAdmin',
        'getEmail',
        {'authUserId': authUserId},
      );

  /// Cấp / gỡ quyền Admin
  _ida.Future<_ik066mrt.AppUser> setAdminRole(
    _isc.UuidValue authUserId,
    bool isAdmin,
  ) => caller.callServerEndpoint<_ik066mrt.AppUser>(
    'userAdmin',
    'setAdminRole',
    {
      'authUserId': authUserId,
      'isAdmin': isAdmin,
    },
  );

  /// Khóa / mở khóa tài khoản.
  _ida.Future<_ik066mrt.AppUser> setBlocked(
    _isc.UuidValue authUserId,
    bool blocked,
  ) => caller.callServerEndpoint<_ik066mrt.AppUser>(
    'userAdmin',
    'setBlocked',
    {
      'authUserId': authUserId,
      'blocked': blocked,
    },
  );

  /// Xóa tài khoản
  _ida.Future<void> deleteUser(_isc.UuidValue authUserId) =>
      caller.callServerEndpoint<void>(
        'userAdmin',
        'deleteUser',
        {'authUserId': authUserId},
      );
}

/// API quản trị danh mục thực phẩm: thêm, sửa, xóa và gán/gỡ thực phẩm.
/// Chỉ người dùng có scope [Scope.admin] mới gọi được.
/// {@category Endpoint}
class EndpointCategoryAdmin extends _isc.EndpointRef {
  EndpointCategoryAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'categoryAdmin';

  _ida.Future<_i84vwr39.Category> create(
    String name, {
    String? description,
  }) => caller.callServerEndpoint<_i84vwr39.Category>(
    'categoryAdmin',
    'create',
    {
      'name': name,
      'description': description,
    },
  );

  _ida.Future<_i84vwr39.Category> update(
    _isc.UuidValue id,
    String name, {
    String? description,
  }) => caller.callServerEndpoint<_i84vwr39.Category>(
    'categoryAdmin',
    'update',
    {
      'id': id,
      'name': name,
      'description': description,
    },
  );

  /// Xóa danh mục và mọi version ảnh của nó.
  ///
  /// Ảnh chỉ bị xóa khi danh mục đã xóa thành công; nếu bị chặn (còn thực phẩm
  /// liên kết) thì ảnh được giữ nguyên.
  _ida.Future<void> delete(_isc.UuidValue id) =>
      caller.callServerEndpoint<void>(
        'categoryAdmin',
        'delete',
        {'id': id},
      );

  _ida.Future<_izcqmkb1.CategoryFoodItem> assignFoodItem(
    _isc.UuidValue categoryId,
    _isc.UuidValue foodItemId,
  ) => caller.callServerEndpoint<_izcqmkb1.CategoryFoodItem>(
    'categoryAdmin',
    'assignFoodItem',
    {
      'categoryId': categoryId,
      'foodItemId': foodItemId,
    },
  );

  _ida.Future<void> removeFoodItem(
    _isc.UuidValue categoryId,
    _isc.UuidValue foodItemId,
  ) => caller.callServerEndpoint<void>(
    'categoryAdmin',
    'removeFoodItem',
    {
      'categoryId': categoryId,
      'foodItemId': foodItemId,
    },
  );
}

/// API danh mục thực phẩm. Người dùng thường chỉ được đọc.
/// {@category Endpoint}
class EndpointCategory extends _isc.EndpointRef {
  EndpointCategory(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'category';

  _ida.Future<_i84vwr39.Category> getById(_isc.UuidValue id) =>
      caller.callServerEndpoint<_i84vwr39.Category>(
        'category',
        'getById',
        {'id': id},
      );

  /// Tìm danh mục theo tên. [limit] mặc định 20, tối đa 100.
  _ida.Future<List<_i84vwr39.Category>> search({
    String? query,
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_i84vwr39.Category>>(
    'category',
    'search',
    {
      'query': query,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Danh sách thực phẩm thuộc một danh mục.
  _ida.Future<List<_ixm5jmpo.FoodItem>> listFoodItems(
    _isc.UuidValue categoryId,
  ) => caller.callServerEndpoint<List<_ixm5jmpo.FoodItem>>(
    'category',
    'listFoodItems',
    {'categoryId': categoryId},
  );

  /// Danh sách danh mục của một thực phẩm.
  _ida.Future<List<_i84vwr39.Category>> listCategoriesForFoodItem(
    _isc.UuidValue foodItemId,
  ) => caller.callServerEndpoint<List<_i84vwr39.Category>>(
    'category',
    'listCategoriesForFoodItem',
    {'foodItemId': foodItemId},
  );
}

/// API quản trị danh mục thực phẩm: thêm, sửa, xóa.
///
/// Chỉ người dùng có scope [Scope.admin] mới gọi được; người dùng thường chỉ
/// đọc qua `FoodItemEndpoint`. Gán quyền admin cho một tài khoản bằng
/// `AuthServices.instance.authUsers.update(session, authUserId: ..., scopes: {Scope.admin})`.
/// {@category Endpoint}
class EndpointFoodItemAdmin extends _isc.EndpointRef {
  EndpointFoodItemAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'foodItemAdmin';

  _ida.Future<_ixm5jmpo.FoodItem> create(
    String name, {
    String? description,
  }) => caller.callServerEndpoint<_ixm5jmpo.FoodItem>(
    'foodItemAdmin',
    'create',
    {
      'name': name,
      'description': description,
    },
  );

  /// Thay thế tên và mô tả của thực phẩm [id].
  _ida.Future<_ixm5jmpo.FoodItem> update(
    _isc.UuidValue id,
    String name, {
    String? description,
  }) => caller.callServerEndpoint<_ixm5jmpo.FoodItem>(
    'foodItemAdmin',
    'update',
    {
      'id': id,
      'name': name,
      'description': description,
    },
  );

  /// Xóa thực phẩm và mọi version ảnh của nó.
  ///
  /// Ảnh chỉ bị xóa khi thực phẩm đã xóa thành công; nếu bị chặn (đang được
  /// dùng) thì ảnh được giữ nguyên.
  _ida.Future<void> delete(_isc.UuidValue id) =>
      caller.callServerEndpoint<void>(
        'foodItemAdmin',
        'delete',
        {'id': id},
      );
}

/// API danh mục thực phẩm. Người dùng chỉ được đọc; không có method ghi.
/// {@category Endpoint}
class EndpointFoodItem extends _isc.EndpointRef {
  EndpointFoodItem(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'foodItem';

  _ida.Future<_ixm5jmpo.FoodItem> getById(_isc.UuidValue id) =>
      caller.callServerEndpoint<_ixm5jmpo.FoodItem>(
        'foodItem',
        'getById',
        {'id': id},
      );

  /// Tìm thực phẩm theo tên. [limit] mặc định 20, tối đa 100.
  _ida.Future<List<_ixm5jmpo.FoodItem>> search({
    String? query,
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_ixm5jmpo.FoodItem>>(
    'foodItem',
    'search',
    {
      'query': query,
      'limit': limit,
      'offset': offset,
    },
  );
}

/// API quản trị đơn vị đo lường: thêm, sửa, xóa.
/// Chỉ người dùng có scope [Scope.admin] mới gọi được.
/// {@category Endpoint}
class EndpointMeasuringUnitAdmin extends _isc.EndpointRef {
  EndpointMeasuringUnitAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'measuringUnitAdmin';

  _ida.Future<_iwlxyl1a.MeasuringUnit> create(
    String name, {
    _isc.UuidValue? baseUnitId,
    double? scaleFactor,
  }) => caller.callServerEndpoint<_iwlxyl1a.MeasuringUnit>(
    'measuringUnitAdmin',
    'create',
    {
      'name': name,
      'baseUnitId': baseUnitId,
      'scaleFactor': scaleFactor,
    },
  );

  _ida.Future<_iwlxyl1a.MeasuringUnit> update(
    _isc.UuidValue id,
    String name, {
    required _isc.UuidValue baseUnitId,
    double? scaleFactor,
  }) => caller.callServerEndpoint<_iwlxyl1a.MeasuringUnit>(
    'measuringUnitAdmin',
    'update',
    {
      'id': id,
      'name': name,
      'baseUnitId': baseUnitId,
      'scaleFactor': scaleFactor,
    },
  );

  _ida.Future<void> delete(_isc.UuidValue id) =>
      caller.callServerEndpoint<void>(
        'measuringUnitAdmin',
        'delete',
        {'id': id},
      );
}

/// API đơn vị đo lường. Người dùng thường chỉ được đọc.
/// {@category Endpoint}
class EndpointMeasuringUnit extends _isc.EndpointRef {
  EndpointMeasuringUnit(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'measuringUnit';

  _ida.Future<_iwlxyl1a.MeasuringUnit> getById(_isc.UuidValue id) =>
      caller.callServerEndpoint<_iwlxyl1a.MeasuringUnit>(
        'measuringUnit',
        'getById',
        {'id': id},
      );

  /// Tìm đơn vị đo theo tên hoặc theo đơn vị gốc.
  _ida.Future<List<_iwlxyl1a.MeasuringUnit>> list({
    String? query,
    _isc.UuidValue? baseUnitId,
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<List<_iwlxyl1a.MeasuringUnit>>(
    'measuringUnit',
    'list',
    {
      'query': query,
      'baseUnitId': baseUnitId,
      'limit': limit,
      'offset': offset,
    },
  );
}

/// Endpoint quản lý thông tin cá nhân của người dùng đã đăng nhập.
///
/// Thừa kế các hàm chuẩn từ [UserProfileEditBaseEndpoint]:
/// - `get(session)`: Lấy thông tin [UserProfileModel] (email, userName, fullName).
/// - `changeUserName(session, userName)`: Đổi tên hiển thị ngắn/nickname.
/// - `changeFullName(session, fullName)`: Đổi họ và tên đầy đủ.
/// - `removeUserImage(session)`: Xóa ảnh đại diện.
/// - `setUserImage(session, image)`: Cập nhật ảnh đại diện dạng bytes.
/// {@category Endpoint}
class EndpointUserProfile extends _iacc.EndpointUserProfileEditBase {
  EndpointUserProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'userProfile';

  @override
  _ida.Future<_iacc.UserProfileModel> get() =>
      caller.callServerEndpoint<_iacc.UserProfileModel>(
        'userProfile',
        'get',
        {},
      );

  @override
  _ida.Future<_iacc.UserProfileModel> changeUserName(String? userName) =>
      caller.callServerEndpoint<_iacc.UserProfileModel>(
        'userProfile',
        'changeUserName',
        {'userName': userName},
      );

  @override
  _ida.Future<_iacc.UserProfileModel> changeFullName(String? fullName) =>
      caller.callServerEndpoint<_iacc.UserProfileModel>(
        'userProfile',
        'changeFullName',
        {'fullName': fullName},
      );

  /// Cập nhật hoặc xóa (`null`) FCM token của người dùng hiện tại.
  _ida.Future<void> updateFcmToken(String? fcmToken) =>
      caller.callServerEndpoint<void>(
        'userProfile',
        'updateFcmToken',
        {'fcmToken': fcmToken},
      );

  /// Tự xóa tài khoản của chính mình.
  _ida.Future<void> deleteMe() => caller.callServerEndpoint<void>(
    'userProfile',
    'deleteMe',
    {},
  );

  /// Removes the user's uploaded image, setting it to null.
  ///
  /// The client should handle displaying a placeholder for users without images.
  @override
  _ida.Future<_iacc.UserProfileModel> removeUserImage() =>
      caller.callServerEndpoint<_iacc.UserProfileModel>(
        'userProfile',
        'removeUserImage',
        {},
      );

  /// Sets a new user image for the signed in user.
  @override
  _ida.Future<_iacc.UserProfileModel> setUserImage(_idt.ByteData image) =>
      caller.callServerEndpoint<_iacc.UserProfileModel>(
        'userProfile',
        'setUserImage',
        {'image': image},
      );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _iaic.Caller(client);
    serverpod_auth_core = _iacc.Caller(client);
  }

  late final _iaic.Caller serverpod_auth_idp;

  late final _iacc.Caller serverpod_auth_core;
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    emailIdp = EndpointEmailIdp(this);
    jwtRefresh = EndpointJwtRefresh(this);
    familyGroup = EndpointFamilyGroup(this);
    familyTask = EndpointFamilyTask(this);
    fridgeItem = EndpointFridgeItem(this);
    fridgeStats = EndpointFridgeStats(this);
    image = EndpointImage(this);
    mealPlanEntry = EndpointMealPlanEntry(this);
    mealRecipe = EndpointMealRecipe(this);
    mealSuggestion = EndpointMealSuggestion(this);
    userAdmin = EndpointUserAdmin(this);
    categoryAdmin = EndpointCategoryAdmin(this);
    category = EndpointCategory(this);
    foodItemAdmin = EndpointFoodItemAdmin(this);
    foodItem = EndpointFoodItem(this);
    measuringUnitAdmin = EndpointMeasuringUnitAdmin(this);
    measuringUnit = EndpointMeasuringUnit(this);
    userProfile = EndpointUserProfile(this);
    modules = Modules(this);
  }

  late final EndpointEmailIdp emailIdp;

  late final EndpointJwtRefresh jwtRefresh;

  late final EndpointFamilyGroup familyGroup;

  late final EndpointFamilyTask familyTask;

  late final EndpointFridgeItem fridgeItem;

  late final EndpointFridgeStats fridgeStats;

  late final EndpointImage image;

  late final EndpointMealPlanEntry mealPlanEntry;

  late final EndpointMealRecipe mealRecipe;

  late final EndpointMealSuggestion mealSuggestion;

  late final EndpointUserAdmin userAdmin;

  late final EndpointCategoryAdmin categoryAdmin;

  late final EndpointCategory category;

  late final EndpointFoodItemAdmin foodItemAdmin;

  late final EndpointFoodItem foodItem;

  late final EndpointMeasuringUnitAdmin measuringUnitAdmin;

  late final EndpointMeasuringUnit measuringUnit;

  late final EndpointUserProfile userProfile;

  late final Modules modules;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'familyGroup': familyGroup,
    'familyTask': familyTask,
    'fridgeItem': fridgeItem,
    'fridgeStats': fridgeStats,
    'image': image,
    'mealPlanEntry': mealPlanEntry,
    'mealRecipe': mealRecipe,
    'mealSuggestion': mealSuggestion,
    'userAdmin': userAdmin,
    'categoryAdmin': categoryAdmin,
    'category': category,
    'foodItemAdmin': foodItemAdmin,
    'foodItem': foodItem,
    'measuringUnitAdmin': measuringUnitAdmin,
    'measuringUnit': measuringUnit,
    'userProfile': userProfile,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
