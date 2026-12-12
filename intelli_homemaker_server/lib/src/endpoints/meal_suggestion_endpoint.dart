import 'package:intelli_homemaker_server/src/generated/protocol.dart';
import 'package:intelli_homemaker_server/src/services/app_user_service.dart';
import 'package:intelli_homemaker_server/src/services/family_group_service.dart';
import 'package:intelli_homemaker_server/src/services/meal_suggestion_service.dart';
import 'package:intelli_homemaker_server/src/services/service_exceptions.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

/// API gợi ý bữa ăn dựa trên thực phẩm trong tủ lạnh gia đình.
class MealSuggestionEndpoint extends Endpoint {
  final MealSuggestionService _suggestions = MealSuggestionService();
  final FamilyGroupService _familyGroups = FamilyGroupService();
  final AppUserService _appUsers = AppUserService();

  @override
  bool get requireLogin => true;

  /// Gợi ý danh sách công thức nấu ăn cho nhóm gia đình [familyGroupId].
  Future<List<MealRecipeSuggestion>> suggestForFamily(
    Session session,
    UuidValue familyGroupId, {
    MealSuggestionSort? sort,
    MealSuggestionRange? range,
  }) async {
    final me = await _currentAppUser(session);
    await _requireMembership(session, familyGroupId, me.id!);

    return _suggestions.suggestForFamily(
      session,
      familyGroupId: familyGroupId,
      appUserId: me.id!,
      sort: sort ?? MealSuggestionSort.smart,
      range: range ?? MealSuggestionRange.all,
    );
  }

  Future<AppUser> _currentAppUser(Session session) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw const ForbiddenException('Phiên đăng nhập không hợp lệ.');
    }
    return _appUsers.getOrCreateByAuthUserId(session, authUserId);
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
        'Bạn không phải thành viên của nhóm gia đình này.',
      );
    }
  }
}
