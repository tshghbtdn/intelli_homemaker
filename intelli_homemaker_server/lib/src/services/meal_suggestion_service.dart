import 'dart:math' as math;

import 'package:intelli_homemaker_server/src/generated/protocol.dart';
import 'package:intelli_homemaker_server/src/helpers/user_profile_lookup.dart';
import 'package:serverpod/serverpod.dart';

/// Nghiệp vụ gợi ý bữa ăn thuần tính toán dựa trên thực phẩm trong tủ lạnh
/// ([FridgeItem]) và công thức nấu ăn ([MealRecipe]).
class MealSuggestionService {
  static const int maxExternalWithPersonal = 20;
  static const int maxExternalOnly = 30;

  /// Gợi ý danh sách công thức nấu ăn cho gia đình [familyGroupId].
  Future<List<MealRecipeSuggestion>> suggestForFamily(
    Session session, {
    required UuidValue familyGroupId,
    required int appUserId,
    MealSuggestionSort sort = MealSuggestionSort.smart,
    MealSuggestionRange range = MealSuggestionRange.all,
    DateTime? now,
  }) async {
    final expiryPointsByFoodId = await _loadAvailableFoodExpiryPoints(
      session,
      familyGroupId: familyGroupId,
      now: now ?? DateTime.now(),
    );

    final candidates = await _loadCandidateRecipes(
      session,
      appUserId: appUserId,
      range: range,
    );
    if (candidates.isEmpty) return [];

    final enriched = await _attachCreatorNames(session, candidates);

    final scored = [
      for (final recipe in enriched)
        _scoreRecipe(
          recipe,
          expiryPointsByFoodId: expiryPointsByFoodId,
          sort: sort,
        ),
    ];

    scored.sort((a, b) => _compareSuggestions(a, b, sort));
    return scored;
  }

  Future<Map<UuidValue, int>> _loadAvailableFoodExpiryPoints(
    Session session, {
    required UuidValue familyGroupId,
    required DateTime now,
  }) async {
    final items = await FridgeItem.db.find(
      session,
      where: (t) => t.familyId.equals(familyGroupId),
    );

    final nowUtc = now.toUtc();
    final todayUtc = DateTime.utc(nowUtc.year, nowUtc.month, nowUtc.day);
    final pointsByFoodId = <UuidValue, int>{};

    for (final item in items) {
      final expiry = item.expiry;
      int points = 0;

      if (expiry != null) {
        final expUtc = expiry.toUtc();
        final expDateUtc = DateTime.utc(expUtc.year, expUtc.month, expUtc.day);
        final daysLeft = expDateUtc.difference(todayUtc).inDays;

        // Bỏ qua thực phẩm đã quá hạn.
        if (daysLeft < 0) continue;

        if (daysLeft <= 2) {
          points = 3;
        } else if (daysLeft <= 4) {
          points = 1;
        }
      }

      final existing = pointsByFoodId[item.foodItemId];
      if (existing == null) {
        pointsByFoodId[item.foodItemId] = points;
      } else {
        pointsByFoodId[item.foodItemId] = math.max(existing, points);
      }
    }

    return pointsByFoodId;
  }

  Future<List<MealRecipe>> _loadCandidateRecipes(
    Session session, {
    required int appUserId,
    required MealSuggestionRange range,
  }) async {
    switch (range) {
      case MealSuggestionRange.personal:
        return _fetchBookmarkedRecipes(session, appUserId);
      case MealSuggestionRange.publicOnly:
        return _fetchPublicRecipes(session, limit: maxExternalOnly);
      case MealSuggestionRange.all:
        final personal = await _fetchBookmarkedRecipes(session, appUserId);
        final external = await _fetchPublicRecipes(
          session,
          limit: maxExternalWithPersonal,
        );
        final seenIds = <UuidValue>{};
        final merged = <MealRecipe>[];
        for (final recipe in [...personal, ...external]) {
          final id = recipe.id;
          if (id != null && seenIds.add(id)) {
            merged.add(recipe);
          }
        }
        return merged;
    }
  }

  Future<List<MealRecipe>> _fetchBookmarkedRecipes(
    Session session,
    int appUserId,
  ) async {
    final bookmarks = await MealRecipeBookmark.db.find(
      session,
      where: (t) => t.appUserId.equals(appUserId),
      orderByList: (t) => [t.createdAt.desc()],
    );
    if (bookmarks.isEmpty) return [];

    final recipeIds = bookmarks.map((b) => b.recipeId).toList();
    final recipes = await MealRecipe.db.find(
      session,
      where: (t) => t.id.inSet(recipeIds.toSet()),
    );

    final memberships = await FamilyGroupAppUser.db.find(
      session,
      where: (t) => t.appUserId.equals(appUserId),
    );
    final familyIds = memberships.map((m) => m.familyGroupId).toSet();

    final byId = <UuidValue, MealRecipe>{};
    for (final r in recipes) {
      final canRead =
          r.isPublic ||
          r.creatorId == appUserId ||
          (r.familyGroupId != null && familyIds.contains(r.familyGroupId));
      if (canRead && r.id != null) {
        byId[r.id!] = r;
      }
    }

    return [
      for (final id in recipeIds)
        if (byId[id] != null) byId[id]!,
    ];
  }

  Future<List<MealRecipe>> _fetchPublicRecipes(
    Session session, {
    required int limit,
  }) {
    // Luôn lọc isPublic trước khi giới hạn số lượng lấy.
    return MealRecipe.db.find(
      session,
      where: (t) => t.isPublic.equals(true),
      orderByList: (t) => [t.createdAt.desc(), t.id.desc()],
      limit: limit,
    );
  }

  MealRecipeSuggestion _scoreRecipe(
    MealRecipe recipe, {
    required Map<UuidValue, int> expiryPointsByFoodId,
    required MealSuggestionSort sort,
  }) {
    final seenFoodIds = <UuidValue>{};
    final uniqueIngredients = <FoodItem>[];

    for (final ing in recipe.ingredients) {
      final food = ing.foodItem;
      final foodId = food?.id;
      if (food != null && foodId != null && seenFoodIds.add(foodId)) {
        uniqueIngredients.add(food);
      }
    }

    final count = uniqueIngredients.length;
    if (count == 0) {
      return MealRecipeSuggestion(
        mealRecipe: recipe,
        missingFoodItems: const [],
        score: 0,
        matchRatio: 0,
        expiryScore: 0,
      );
    }

    var matchedCount = 0;
    var sumExpiryPoints = 0;
    final missingFoodItems = <FoodItem>[];

    for (final food in uniqueIngredients) {
      final points = expiryPointsByFoodId[food.id!];
      if (points != null) {
        matchedCount++;
        sumExpiryPoints += points;
      } else {
        missingFoodItems.add(food);
      }
    }

    final expiryScore = sumExpiryPoints / count;
    final matchRatio = (matchedCount + 1) / count;
    final smartScore = (matchedCount + 1) * (expiryScore + 1) / count;

    final primaryScore = switch (sort) {
      MealSuggestionSort.smart => smartScore,
      MealSuggestionSort.expiringFirst => expiryScore,
      MealSuggestionSort.matchRatio => matchRatio,
    };

    return MealRecipeSuggestion(
      mealRecipe: recipe,
      missingFoodItems: missingFoodItems,
      score: primaryScore,
      matchRatio: matchRatio,
      expiryScore: expiryScore,
    );
  }

  int _compareSuggestions(
    MealRecipeSuggestion a,
    MealRecipeSuggestion b,
    MealSuggestionSort sort,
  ) {
    final primaryCmp = switch (sort) {
      MealSuggestionSort.smart => b.score.compareTo(a.score),
      MealSuggestionSort.expiringFirst => b.expiryScore.compareTo(
        a.expiryScore,
      ),
      MealSuggestionSort.matchRatio => b.matchRatio.compareTo(a.matchRatio),
    };
    if (primaryCmp != 0) return primaryCmp;

    // Tie-breaker: chế độ lẻ vẫn so sánh yếu tố còn lại; smart so thêm matchRatio rồi expiryScore.
    final secondaryCmp = switch (sort) {
      MealSuggestionSort.smart => () {
        final matchCmp = b.matchRatio.compareTo(a.matchRatio);
        return matchCmp != 0
            ? matchCmp
            : b.expiryScore.compareTo(a.expiryScore);
      }(),
      MealSuggestionSort.expiringFirst => b.matchRatio.compareTo(a.matchRatio),
      MealSuggestionSort.matchRatio => b.expiryScore.compareTo(a.expiryScore),
    };
    if (secondaryCmp != 0) return secondaryCmp;

    final aCreated = a.mealRecipe.createdAt;
    final bCreated = b.mealRecipe.createdAt;
    if (aCreated != null && bCreated != null) {
      final dateCmp = bCreated.compareTo(aCreated);
      if (dateCmp != 0) return dateCmp;
    }

    final aId = a.mealRecipe.id?.uuid ?? '';
    final bId = b.mealRecipe.id?.uuid ?? '';
    return bId.compareTo(aId);
  }

  Future<List<MealRecipe>> _attachCreatorNames(
    Session session,
    List<MealRecipe> recipes,
  ) async {
    final creatorIds = recipes.map((r) => r.creatorId).whereType<int>().toSet();
    if (creatorIds.isEmpty) return recipes;
    final infoByUser = await UserProfileLookupHelper.resolveByAppUserIds(
      session,
      creatorIds,
    );
    return [
      for (final r in recipes)
        if (r.creatorId != null &&
            infoByUser[r.creatorId!]?.displayName != null)
          r.copyWith(creatorName: infoByUser[r.creatorId!]!.displayName)
        else
          r,
    ];
  }
}
