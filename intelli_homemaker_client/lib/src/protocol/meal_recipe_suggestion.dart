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
import 'package:intelli_homemaker_client/src/protocol/protocol.dart'
    as _ihwr3b3k;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'food_item.dart' as _iqti4kgg;
import 'meal_recipe.dart' as _i4hta2am;

abstract class MealRecipeSuggestion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MealRecipeSuggestion._({
    required this.mealRecipe,
    required this.missingFoodItems,
    required this.score,
    required this.matchRatio,
    required this.expiryScore,
  });

  factory MealRecipeSuggestion({
    required _i4hta2am.MealRecipe mealRecipe,
    required List<_iqti4kgg.FoodItem> missingFoodItems,
    required double score,
    required double matchRatio,
    required double expiryScore,
  }) = _MealRecipeSuggestionImpl;

  factory MealRecipeSuggestion.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return MealRecipeSuggestion(
      mealRecipe: _ihwr3b3k.Protocol().deserialize<_i4hta2am.MealRecipe>(
        jsonSerialization['mealRecipe'],
      ),
      missingFoodItems: _ihwr3b3k.Protocol()
          .deserialize<List<_iqti4kgg.FoodItem>>(
            jsonSerialization['missingFoodItems'],
          ),
      score: (jsonSerialization['score'] as num).toDouble(),
      matchRatio: (jsonSerialization['matchRatio'] as num).toDouble(),
      expiryScore: (jsonSerialization['expiryScore'] as num).toDouble(),
    );
  }

  _i4hta2am.MealRecipe mealRecipe;

  List<_iqti4kgg.FoodItem> missingFoodItems;

  double score;

  double matchRatio;

  double expiryScore;

  /// Returns a shallow copy of this [MealRecipeSuggestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MealRecipeSuggestion copyWith({
    _i4hta2am.MealRecipe? mealRecipe,
    List<_iqti4kgg.FoodItem>? missingFoodItems,
    double? score,
    double? matchRatio,
    double? expiryScore,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MealRecipeSuggestion',
      'mealRecipe': mealRecipe.toJson(),
      'missingFoodItems': missingFoodItems.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'score': score,
      'matchRatio': matchRatio,
      'expiryScore': expiryScore,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MealRecipeSuggestion',
      'mealRecipe': mealRecipe.toJsonForProtocol(),
      'missingFoodItems': missingFoodItems.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'score': score,
      'matchRatio': matchRatio,
      'expiryScore': expiryScore,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MealRecipeSuggestionImpl extends MealRecipeSuggestion {
  _MealRecipeSuggestionImpl({
    required _i4hta2am.MealRecipe mealRecipe,
    required List<_iqti4kgg.FoodItem> missingFoodItems,
    required double score,
    required double matchRatio,
    required double expiryScore,
  }) : super._(
         mealRecipe: mealRecipe,
         missingFoodItems: missingFoodItems,
         score: score,
         matchRatio: matchRatio,
         expiryScore: expiryScore,
       );

  /// Returns a shallow copy of this [MealRecipeSuggestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MealRecipeSuggestion copyWith({
    _i4hta2am.MealRecipe? mealRecipe,
    List<_iqti4kgg.FoodItem>? missingFoodItems,
    double? score,
    double? matchRatio,
    double? expiryScore,
  }) {
    return MealRecipeSuggestion(
      mealRecipe: mealRecipe ?? this.mealRecipe.copyWith(),
      missingFoodItems:
          missingFoodItems ??
          this.missingFoodItems.map((e0) => e0.copyWith()).toList(),
      score: score ?? this.score,
      matchRatio: matchRatio ?? this.matchRatio,
      expiryScore: expiryScore ?? this.expiryScore,
    );
  }
}
