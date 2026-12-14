import 'package:intelli_homemaker_client/intelli_homemaker_client.dart';
import '../../../client.dart' as app_client;
import '../../../shared/utils/catalog_fetch_helper.dart';
import '../domain/meal_suggestion.dart';
import '../domain/recipe.dart';
import '../domain/recipe_draft.dart';
import '../domain/recipe_ingredient.dart';
import 'meal_recipe_repository.dart';

class ServerpodMealRecipeRepository implements MealRecipeRepository {
  ServerpodMealRecipeRepository({
    this.client,
    this.activeFamilyGroupIdProvider,
  });

  final Client? client;
  final UuidValue? Function()? activeFamilyGroupIdProvider;
  Client get _client => client ?? app_client.client;

  @override
  Future<List<Recipe>> listRecipes({int? limit, int? offset}) async {
    final recipes = await _client.mealRecipe.list(limit: limit, offset: offset);
    return recipes.map(_mapRecipe).toList();
  }

  @override
  Future<Recipe?> getRecipe(String id) async {
    try {
      final r = await _client.mealRecipe.getById(UuidValue.fromString(id));
      return _mapRecipe(r);
    } catch (_) {
      return null;
    }
  }

  static String _formatIngredient(FoodItemInstance instance) =>
      _mapIngredient(instance).displayLabel;

  static RecipeIngredient _mapIngredient(FoodItemInstance instance) =>
      RecipeIngredient(
        foodItemId: instance.foodItem?.id?.uuid,
        name: instance.foodItem?.name ?? 'Nguyên liệu',
        quantity: instance.quantity > 0 ? instance.quantity : 1.0,
        measuringUnitId: instance.measuringUnit?.id?.uuid,
        unitName: instance.measuringUnit?.name,
      );

  static ({double quantity, String name}) parseIngredientEntry(String raw) {
    final trimmed = raw.trim();
    final match = RegExp(r'^(\d+(?:[.,]\d+)?)\s+(.+)$').firstMatch(trimmed);
    if (match != null) {
      final qty = double.tryParse(match.group(1)!.replaceAll(',', '.')) ?? 1.0;
      return (quantity: qty > 0 ? qty : 1.0, name: match.group(2)!.trim());
    }
    return (quantity: 1.0, name: trimmed);
  }

  Future<List<FoodItemInstance>> _resolveInstancesFromStructured(
    List<RecipeIngredient> structured,
  ) async {
    final foodPool = await fetchAllFoodItems(_client);
    List<MeasuringUnit> unitPool = const [];
    try {
      unitPool = await _client.measuringUnit.list(limit: 100);
    } catch (_) {}

    final foodById = <String, FoodItem>{
      for (final f in foodPool)
        if (f.id != null) f.id!.uuid: f,
    };
    final foodByName = <String, FoodItem>{
      for (final f in foodPool) f.name.trim().toLowerCase(): f,
    };
    final unitById = <String, MeasuringUnit>{
      for (final u in unitPool)
        if (u.id != null) u.id!.uuid: u,
    };
    final unitByName = <String, MeasuringUnit>{
      for (final u in unitPool) u.name.trim().toLowerCase(): u,
    };

    final instances = <FoodItemInstance>[];
    for (final item in structured) {
      final cleanName = item.name.trim();
      if (cleanName.isEmpty) continue;

      FoodItem? resolvedFood = item.foodItemId != null
          ? foodById[item.foodItemId!]
          : null;
      resolvedFood ??= foodByName[cleanName.toLowerCase()];
      resolvedFood ??= foodPool
          .where((f) => f.name.toLowerCase().contains(cleanName.toLowerCase()))
          .firstOrNull;
      if (resolvedFood == null) {
        try {
          final matches = await _client.foodItem.search(
            query: cleanName,
            limit: 10,
          );
          if (matches.isNotEmpty) {
            resolvedFood =
                matches
                    .where(
                      (f) =>
                          f.name.trim().toLowerCase() ==
                          cleanName.toLowerCase(),
                    )
                    .firstOrNull ??
                matches.first;
          }
        } catch (_) {}
      }
      if (resolvedFood == null) {
        throw StateError(
          'Không tìm thấy thực phẩm "$cleanName" trong danh mục.',
        );
      }

      MeasuringUnit? resolvedUnit = item.measuringUnitId != null
          ? unitById[item.measuringUnitId!]
          : null;
      final cleanUnitName = item.unitName?.trim().toLowerCase();
      if (resolvedUnit == null &&
          cleanUnitName != null &&
          cleanUnitName.isNotEmpty) {
        resolvedUnit = unitByName[cleanUnitName];
      }

      instances.add(
        FoodItemInstance(
          foodItem: resolvedFood,
          quantity: item.quantity > 0 ? item.quantity : 1.0,
          measuringUnit: resolvedUnit,
        ),
      );
    }

    if (instances.isEmpty) {
      throw StateError('Công thức cần ít nhất một nguyên liệu.');
    }
    return instances;
  }

  Future<List<FoodItemInstance>> _resolveIngredientsForNames(
    List<String> names, {
    List<FoodItemInstance>? existingInstances,
  }) async {
    final existingByFormatted = <String, FoodItemInstance>{};
    final existingByFoodName = <String, FoodItemInstance>{};
    if (existingInstances != null) {
      for (final inst in existingInstances) {
        existingByFormatted[_formatIngredient(inst).trim().toLowerCase()] =
            inst;
        final foodName = inst.foodItem?.name.trim().toLowerCase();
        if (foodName != null && foodName.isNotEmpty) {
          existingByFoodName[foodName] = inst;
        }
      }
    }

    final foodPool = await fetchAllFoodItems(_client);
    final instances = <FoodItemInstance>[];

    for (final rawLine in names) {
      final cleaned = rawLine.trim();
      if (cleaned.isEmpty) continue;

      final exactFormatted = existingByFormatted[cleaned.toLowerCase()];
      if (exactFormatted != null) {
        instances.add(exactFormatted);
        continue;
      }

      final parsed = parseIngredientEntry(cleaned);
      final target = parsed.name.toLowerCase();
      if (target.isEmpty) continue;

      final existingMatch = existingByFoodName[target];
      if (existingMatch != null) {
        instances.add(existingMatch.copyWith(quantity: parsed.quantity));
        continue;
      }

      FoodItem? resolved;
      for (final f in foodPool) {
        if (f.name.trim().toLowerCase() == target) {
          resolved = f;
          break;
        }
      }
      resolved ??= foodPool
          .where((f) => f.name.toLowerCase().contains(target))
          .firstOrNull;

      if (resolved == null) {
        try {
          final matches = await _client.foodItem.search(
            query: parsed.name,
            limit: 10,
          );
          if (matches.isNotEmpty) {
            resolved =
                matches
                    .where((f) => f.name.trim().toLowerCase() == target)
                    .firstOrNull ??
                matches.first;
          }
        } catch (_) {}
      }

      if (resolved == null) {
        throw StateError(
          'Không tìm thấy thực phẩm "${parsed.name}" trong danh mục.',
        );
      }

      instances.add(
        FoodItemInstance(foodItem: resolved, quantity: parsed.quantity),
      );
    }

    if (instances.isEmpty) {
      if (existingInstances != null && existingInstances.isNotEmpty) {
        return existingInstances;
      }
      if (foodPool.isNotEmpty) {
        return [FoodItemInstance(foodItem: foodPool.first, quantity: 1)];
      }
      throw StateError('Danh mục thực phẩm trống, chưa thể tạo nguyên liệu.');
    }

    return instances;
  }

  @override
  Future<Recipe> createRecipe(RecipeDraft draft) async {
    final normalized = draft.normalized();
    final instances = normalized.structuredIngredients.isNotEmpty
        ? await _resolveInstancesFromStructured(
            normalized.structuredIngredients,
          )
        : await _resolveIngredientsForNames(normalized.ingredients);
    final steps = normalized.instructions.isNotEmpty
        ? normalized.instructions
              .map((s) => MealRecipeStep(description: s))
              .toList()
        : [MealRecipeStep(description: 'Chế biến món ăn')];

    final created = await _client.mealRecipe.create(
      MealRecipe(
        name: normalized.name,
        mealType: normalized.mealType,
        prepTimeMinutes: normalized.prepTimeMinutes,
        servings: normalized.servings,
        familyGroupId: normalized.shareWithFamily
            ? activeFamilyGroupIdProvider?.call()
            : null,
        isPublic: normalized.isPublic,
        ingredients: instances,
        step: steps,
      ),
    );

    return _mapRecipe(created);
  }

  @override
  Future<Recipe> updateRecipe(Recipe recipe) async {
    final existing = await _client.mealRecipe.getById(
      UuidValue.fromString(recipe.id),
    );
    final List<FoodItemInstance> ingredients;
    if (recipe.structuredIngredients.isNotEmpty) {
      final existingStructured = existing.ingredients
          .map(_mapIngredient)
          .toList();
      final structuredChanged =
          recipe.structuredIngredients.length != existingStructured.length ||
          Iterable<int>.generate(recipe.structuredIngredients.length).any(
            (i) => recipe.structuredIngredients[i] != existingStructured[i],
          );
      ingredients = structuredChanged
          ? await _resolveInstancesFromStructured(recipe.structuredIngredients)
          : existing.ingredients;
    } else {
      final existingFormatted = existing.ingredients
          .map(_formatIngredient)
          .toList();
      final ingredientsChanged =
          recipe.ingredients.length != existingFormatted.length ||
          Iterable<int>.generate(recipe.ingredients.length).any(
            (i) => recipe.ingredients[i].trim() != existingFormatted[i].trim(),
          );
      ingredients = ingredientsChanged && recipe.ingredients.isNotEmpty
          ? await _resolveIngredientsForNames(
              recipe.ingredients,
              existingInstances: existing.ingredients,
            )
          : existing.ingredients;
    }
    final UuidValue? familyGroupId;
    if (recipe.familyGroupId != null && recipe.familyGroupId!.isNotEmpty) {
      familyGroupId = UuidValue.fromString(recipe.familyGroupId!);
    } else {
      familyGroupId = null;
    }

    final updated = await _client.mealRecipe.update(
      existing.copyWith(
        name: recipe.name,
        mealType: recipe.mealType,
        prepTimeMinutes: recipe.prepTimeMinutes,
        servings: recipe.servings,
        familyGroupId: familyGroupId,
        isPublic: recipe.isPublic,
        ingredients: ingredients,
        step: recipe.instructions.isNotEmpty
            ? recipe.instructions
                  .map((s) => MealRecipeStep(description: s))
                  .toList()
            : existing.step,
      ),
    );
    return _mapRecipe(updated);
  }

  @override
  Future<void> deleteRecipe(String id) async {
    await _client.mealRecipe.delete(UuidValue.fromString(id));
  }

  @override
  Future<List<Recipe>> listMineRecipes({int? limit, int? offset}) async {
    final list = await _client.mealRecipe.listMine(
      limit: limit,
      offset: offset,
    );
    return list.map(_mapRecipe).toList();
  }

  @override
  Future<List<Recipe>> listFamilyRecipes(
    String familyId, {
    int? limit,
    int? offset,
  }) async {
    final list = await _client.mealRecipe.listFamily(
      UuidValue.fromString(familyId),
      limit: limit,
      offset: offset,
    );
    return list.map(_mapRecipe).toList();
  }

  @override
  Future<List<Recipe>> listSavedRecipes({int? limit, int? offset}) async {
    final list = await _client.mealRecipe.listSaved(
      limit: limit,
      offset: offset,
    );
    return list.map(_mapRecipe).toList();
  }

  @override
  Future<List<Recipe>> listPublicRecipes({
    String? search,
    int? limit,
    int? offset,
  }) async {
    final list = await _client.mealRecipe.listPublic(
      search: search,
      limit: limit,
      offset: offset,
    );
    return list.map(_mapRecipe).toList();
  }

  @override
  Future<bool> bookmarkRecipe(String id) async {
    return _client.mealRecipe.saveBookmark(UuidValue.fromString(id));
  }

  @override
  Future<bool> unbookmarkRecipe(String id) async {
    return _client.mealRecipe.removeBookmark(UuidValue.fromString(id));
  }

  @override
  Future<List<MealSuggestion>> suggestMeals(
    String familyGroupId, {
    MealSuggestionSortOption sort = MealSuggestionSortOption.smart,
    MealSuggestionRangeOption range = MealSuggestionRangeOption.all,
  }) async {
    final results = await _client.mealSuggestion.suggestForFamily(
      UuidValue.fromString(familyGroupId),
      sort: _mapSort(sort),
      range: _mapRange(range),
    );
    return results.map(_mapSuggestion).toList();
  }

  MealSuggestion _mapSuggestion(MealRecipeSuggestion s) => MealSuggestion(
    recipe: _mapRecipe(s.mealRecipe),
    score: s.score,
    matchRatio: s.matchRatio,
    expiryScore: s.expiryScore,
    missingIngredientNames: s.missingFoodItems.map((f) => f.name).toList(),
  );

  MealSuggestionSort _mapSort(MealSuggestionSortOption sort) =>
      switch (sort) {
        MealSuggestionSortOption.smart => MealSuggestionSort.smart,
        MealSuggestionSortOption.expiringFirst =>
          MealSuggestionSort.expiringFirst,
        MealSuggestionSortOption.matchRatio =>
          MealSuggestionSort.matchRatio,
      };

  MealSuggestionRange _mapRange(MealSuggestionRangeOption range) =>
      switch (range) {
        MealSuggestionRangeOption.all => MealSuggestionRange.all,
        MealSuggestionRangeOption.personal => MealSuggestionRange.personal,
        MealSuggestionRangeOption.publicOnly =>
          MealSuggestionRange.publicOnly,
      };

  Recipe _mapRecipe(MealRecipe r) {
    final id = r.id?.uuid ?? '';
    final shortId = id.length > 8 ? id.substring(0, 8) : id;
    final structuredList = r.ingredients.map(_mapIngredient).toList();
    final ingredientsList = structuredList.map((e) => e.displayLabel).toList();
    final stepsList = r.step.map((s) => s.description ?? '').toList();

    final resolvedCreator = (r.creatorName?.trim().isNotEmpty ?? false)
        ? r.creatorName!.trim()
        : ((r.creatorId ?? 0) > 0 ? 'Thành viên #${r.creatorId}' : null);

    return Recipe(
      id: id,
      name: r.name.isNotEmpty ? r.name : 'Công thức #$shortId',
      mealType: _localizeMealType(r.mealType),
      prepTimeMinutes: r.prepTimeMinutes,
      servings: r.servings,
      authorName: resolvedCreator,
      familyGroupId: r.familyGroupId?.uuid,
      isPublic: r.isPublic,
      ingredients: ingredientsList,
      structuredIngredients: structuredList,
      instructions: stepsList,
      lastUsed: r.createdAt?.toIso8601String().substring(0, 10),
    );
  }

  String _localizeMealType(String? raw) {
    switch (raw?.trim().toLowerCase()) {
      case 'breakfast':
      case 'bữa sáng':
        return 'Bữa sáng';
      case 'lunch':
      case 'bữa trưa':
        return 'Bữa trưa';
      case 'dinner':
      case 'bữa tối':
        return 'Bữa tối';
      case 'snack':
      case 'ăn vặt':
        return 'Ăn vặt';
      default:
        final trimmed = raw?.trim();
        return (trimmed == null || trimmed.isEmpty) ? 'Món ăn' : trimmed;
    }
  }
}
