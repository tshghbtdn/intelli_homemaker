import '../domain/meal_suggestion.dart';
import '../domain/recipe.dart';
import '../domain/recipe_draft.dart';
import 'meal_recipe_repository.dart';

class MockMealRecipeRepository implements MealRecipeRepository {
  MockMealRecipeRepository({List<Recipe>? initialRecipes})
    : _recipes = List<Recipe>.from(initialRecipes ?? _defaultRecipes);

  static const List<Recipe> _defaultRecipes = [
    Recipe(
      id: '018dc3f0-0000-7000-8000-000000000201',
      name: 'Canh chua cá lóc',
      mealType: 'Bữa tối',
      prepTimeMinutes: 30,
      servings: 4,
      authorName: 'Minh Châu',
      ingredients: ['Cá lóc', 'Cà chua', 'Dứa', 'Đậu bắp'],
      instructions: ['Sơ chế cá', 'Nấu nước dùng', 'Nêm nếm gia vị'],
    ),
    Recipe(
      id: '018dc3f0-0000-7000-8000-000000000202',
      name: 'Thịt kho tàu',
      mealType: 'Bữa tối',
      prepTimeMinutes: 45,
      servings: 4,
      authorName: 'Lan Chi',
      ingredients: ['Thịt ba chỉ', 'Trứng gà', 'Nước dừa'],
      instructions: ['Ướp thịt', 'Thắng nước màu', 'Kho liu riu'],
    ),
  ];

  final List<Recipe> _recipes;
  int _nextId = 300;

  @override
  Future<List<Recipe>> listRecipes({int? limit, int? offset}) async {
    await Future<void>.delayed(const Duration(milliseconds: 30));
    final skipped = _recipes.skip(offset ?? 0);
    return List.unmodifiable(skipped.take(limit ?? 50));
  }

  @override
  Future<Recipe?> getRecipe(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 20));
    final match = _recipes.where((r) => r.id == id);
    return match.isNotEmpty ? match.first : null;
  }

  @override
  Future<Recipe> createRecipe(RecipeDraft draft) async {
    await Future<void>.delayed(const Duration(milliseconds: 50));
    final normalized = draft.normalized();
    final recipe = Recipe(
      id: '018dc3f0-0000-7000-8000-${(_nextId++).toString().padLeft(12, '0')}',
      name: normalized.name,
      mealType: normalized.mealType,
      prepTimeMinutes: normalized.prepTimeMinutes,
      servings: normalized.servings,
      imageAsset: normalized.imageAsset,
      authorName: 'Bạn',
      familyGroupId: normalized.shareWithFamily ? 'mock_family' : null,
      isPublic: normalized.isPublic,
      ingredients: normalized.ingredients,
      structuredIngredients: normalized.structuredIngredients,
      instructions: normalized.instructions,
    );
    _recipes.insert(0, recipe);
    return recipe;
  }

  @override
  Future<Recipe> updateRecipe(Recipe recipe) async {
    await Future<void>.delayed(const Duration(milliseconds: 50));
    final index = _recipes.indexWhere((r) => r.id == recipe.id);
    if (index == -1) throw Exception('Công thức không tồn tại.');
    _recipes[index] = recipe;
    return recipe;
  }

  @override
  Future<void> deleteRecipe(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 50));
    _recipes.removeWhere((r) => r.id == id);
  }

  @override
  Future<List<Recipe>> listMineRecipes({int? limit, int? offset}) =>
      listRecipes(limit: limit, offset: offset);

  @override
  Future<List<Recipe>> listFamilyRecipes(
    String familyId, {
    int? limit,
    int? offset,
  }) => listRecipes(limit: limit, offset: offset);

  @override
  Future<List<Recipe>> listSavedRecipes({int? limit, int? offset}) =>
      listRecipes(limit: limit, offset: offset);

  @override
  Future<List<Recipe>> listPublicRecipes({
    String? search,
    int? limit,
    int? offset,
  }) async {
    final all = await listRecipes(limit: limit, offset: offset);
    if (search != null && search.isNotEmpty) {
      return all
          .where((r) => r.name.toLowerCase().contains(search.toLowerCase()))
          .toList();
    }
    return all;
  }

  @override
  Future<bool> bookmarkRecipe(String id) async => true;

  @override
  Future<bool> unbookmarkRecipe(String id) async => true;

  @override
  Future<List<MealSuggestion>> suggestMeals(
    String familyGroupId, {
    MealSuggestionSortOption sort = MealSuggestionSortOption.smart,
    MealSuggestionRangeOption range = MealSuggestionRangeOption.all,
  }) async {
    // Chế độ demo: không có dữ liệu tủ lạnh thật, nên giả lập điểm khớp giảm
    // dần theo thứ tự công thức để màn hình gợi ý vẫn có gì đó để hiển thị.
    await Future<void>.delayed(const Duration(milliseconds: 40));
    final recipes = await listRecipes();
    final total = recipes.length;
    if (total == 0) return const [];

    final suggestions = <MealSuggestion>[
      for (var i = 0; i < total; i++)
        MealSuggestion(
          recipe: recipes[i],
          score: 1 - (i / total),
          matchRatio: 1 - (i / total) * 0.6,
          expiryScore: i == 0 ? 1 : 0,
          missingIngredientNames: recipes[i].ingredients.isNotEmpty
              ? [recipes[i].ingredients.last]
              : const [],
        ),
    ];
    suggestions.sort((a, b) => b.score.compareTo(a.score));
    return suggestions;
  }
}
