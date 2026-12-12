/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:intelli_homemaker_client/src/protocol/app_user.dart'
    as _ik066mrt;
import 'package:intelli_homemaker_client/src/protocol/category.dart'
    as _i84vwr39;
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
import 'package:intelli_homemaker_client/src/protocol/measuring_unit.dart'
    as _iwlxyl1a;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'app_user.dart' as _i2j2xfrn;
import 'category.dart' as _issw2w8j;
import 'category_food_item.dart' as _ihd4mbt2;
import 'family_group.dart' as _i7t9z3g1;
import 'family_group_app_user.dart' as _iivfykzx;
import 'family_task.dart' as _iqf3em2w;
import 'food_item.dart' as _iqti4kgg;
import 'food_item_instance.dart' as _intjia2q;
import 'fridge_food_monthly_stat.dart' as _i9t4qv5h;
import 'fridge_Item.dart' as _i9vgydk0;
import 'fridge_stat_entry.dart' as _ien4nokt;
import 'fridge_transaction.dart' as _ix7hnkha;
import 'meal_plan_entry.dart' as _iecttyo8;
import 'meal_recipe.dart' as _i4hta2am;
import 'meal_recipe_bookmark.dart' as _ijuwyk0r;
import 'meal_recipe_step.dart' as _i19tcbi3;
import 'meal_recipe_suggestion.dart' as _i23pzbri;
import 'meal_suggestion_range.dart' as _i8fbw743;
import 'meal_suggestion_sort.dart' as _iixjjjrc;
import 'measuring_unit.dart' as _ildps4zx;
import 'scheduled_notify_instance.dart' as _i17kiril;
export 'app_user.dart';
export 'category.dart';
export 'category_food_item.dart';
export 'family_group.dart';
export 'family_group_app_user.dart';
export 'family_task.dart';
export 'food_item.dart';
export 'food_item_instance.dart';
export 'fridge_Item.dart';
export 'fridge_food_monthly_stat.dart';
export 'fridge_stat_entry.dart';
export 'fridge_transaction.dart';
export 'meal_plan_entry.dart';
export 'meal_recipe.dart';
export 'meal_recipe_bookmark.dart';
export 'meal_recipe_step.dart';
export 'meal_recipe_suggestion.dart';
export 'meal_suggestion_range.dart';
export 'meal_suggestion_sort.dart';
export 'measuring_unit.dart';
export 'scheduled_notify_instance.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2j2xfrn.AppUser) {
      return _i2j2xfrn.AppUser.fromJson(data) as T;
    }
    if (t == _issw2w8j.Category) {
      return _issw2w8j.Category.fromJson(data) as T;
    }
    if (t == _ihd4mbt2.CategoryFoodItem) {
      return _ihd4mbt2.CategoryFoodItem.fromJson(data) as T;
    }
    if (t == _i7t9z3g1.FamilyGroup) {
      return _i7t9z3g1.FamilyGroup.fromJson(data) as T;
    }
    if (t == _iivfykzx.FamilyGroupAppUser) {
      return _iivfykzx.FamilyGroupAppUser.fromJson(data) as T;
    }
    if (t == _iqf3em2w.FamilyTask) {
      return _iqf3em2w.FamilyTask.fromJson(data) as T;
    }
    if (t == _iqti4kgg.FoodItem) {
      return _iqti4kgg.FoodItem.fromJson(data) as T;
    }
    if (t == _intjia2q.FoodItemInstance) {
      return _intjia2q.FoodItemInstance.fromJson(data) as T;
    }
    if (t == _i9vgydk0.FridgeItem) {
      return _i9vgydk0.FridgeItem.fromJson(data) as T;
    }
    if (t == _i9t4qv5h.FridgeFoodMonthlyStat) {
      return _i9t4qv5h.FridgeFoodMonthlyStat.fromJson(data) as T;
    }
    if (t == _ien4nokt.FridgeStatEntry) {
      return _ien4nokt.FridgeStatEntry.fromJson(data) as T;
    }
    if (t == _ix7hnkha.FridgeTransaction) {
      return _ix7hnkha.FridgeTransaction.fromJson(data) as T;
    }
    if (t == _iecttyo8.MealPlanEntry) {
      return _iecttyo8.MealPlanEntry.fromJson(data) as T;
    }
    if (t == _i4hta2am.MealRecipe) {
      return _i4hta2am.MealRecipe.fromJson(data) as T;
    }
    if (t == _ijuwyk0r.MealRecipeBookmark) {
      return _ijuwyk0r.MealRecipeBookmark.fromJson(data) as T;
    }
    if (t == _i19tcbi3.MealRecipeStep) {
      return _i19tcbi3.MealRecipeStep.fromJson(data) as T;
    }
    if (t == _i23pzbri.MealRecipeSuggestion) {
      return _i23pzbri.MealRecipeSuggestion.fromJson(data) as T;
    }
    if (t == _i8fbw743.MealSuggestionRange) {
      return _i8fbw743.MealSuggestionRange.fromJson(data) as T;
    }
    if (t == _iixjjjrc.MealSuggestionSort) {
      return _iixjjjrc.MealSuggestionSort.fromJson(data) as T;
    }
    if (t == _ildps4zx.MeasuringUnit) {
      return _ildps4zx.MeasuringUnit.fromJson(data) as T;
    }
    if (t == _i17kiril.ScheduledNotifyInstance) {
      return _i17kiril.ScheduledNotifyInstance.fromJson(data) as T;
    }
    if (t == _isc.getType<_i2j2xfrn.AppUser?>()) {
      return (data != null ? _i2j2xfrn.AppUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_issw2w8j.Category?>()) {
      return (data != null ? _issw2w8j.Category.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihd4mbt2.CategoryFoodItem?>()) {
      return (data != null ? _ihd4mbt2.CategoryFoodItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i7t9z3g1.FamilyGroup?>()) {
      return (data != null ? _i7t9z3g1.FamilyGroup.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iivfykzx.FamilyGroupAppUser?>()) {
      return (data != null ? _iivfykzx.FamilyGroupAppUser.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqf3em2w.FamilyTask?>()) {
      return (data != null ? _iqf3em2w.FamilyTask.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqti4kgg.FoodItem?>()) {
      return (data != null ? _iqti4kgg.FoodItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_intjia2q.FoodItemInstance?>()) {
      return (data != null ? _intjia2q.FoodItemInstance.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i9vgydk0.FridgeItem?>()) {
      return (data != null ? _i9vgydk0.FridgeItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i9t4qv5h.FridgeFoodMonthlyStat?>()) {
      return (data != null
              ? _i9t4qv5h.FridgeFoodMonthlyStat.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ien4nokt.FridgeStatEntry?>()) {
      return (data != null ? _ien4nokt.FridgeStatEntry.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ix7hnkha.FridgeTransaction?>()) {
      return (data != null ? _ix7hnkha.FridgeTransaction.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iecttyo8.MealPlanEntry?>()) {
      return (data != null ? _iecttyo8.MealPlanEntry.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4hta2am.MealRecipe?>()) {
      return (data != null ? _i4hta2am.MealRecipe.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijuwyk0r.MealRecipeBookmark?>()) {
      return (data != null ? _ijuwyk0r.MealRecipeBookmark.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i19tcbi3.MealRecipeStep?>()) {
      return (data != null ? _i19tcbi3.MealRecipeStep.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i23pzbri.MealRecipeSuggestion?>()) {
      return (data != null
              ? _i23pzbri.MealRecipeSuggestion.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i8fbw743.MealSuggestionRange?>()) {
      return (data != null
              ? _i8fbw743.MealSuggestionRange.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iixjjjrc.MealSuggestionSort?>()) {
      return (data != null ? _iixjjjrc.MealSuggestionSort.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ildps4zx.MeasuringUnit?>()) {
      return (data != null ? _ildps4zx.MeasuringUnit.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i17kiril.ScheduledNotifyInstance?>()) {
      return (data != null
              ? _i17kiril.ScheduledNotifyInstance.fromJson(data)
              : null)
          as T;
    }
    if (t == List<_intjia2q.FoodItemInstance>) {
      return (data as List)
              .map((e) => deserialize<_intjia2q.FoodItemInstance>(e))
              .toList()
          as T;
    }
    if (t == List<_ien4nokt.FridgeStatEntry>) {
      return (data as List)
              .map((e) => deserialize<_ien4nokt.FridgeStatEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_i4hta2am.MealRecipe>) {
      return (data as List)
              .map((e) => deserialize<_i4hta2am.MealRecipe>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_i4hta2am.MealRecipe>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i4hta2am.MealRecipe>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i19tcbi3.MealRecipeStep>) {
      return (data as List)
              .map((e) => deserialize<_i19tcbi3.MealRecipeStep>(e))
              .toList()
          as T;
    }
    if (t == List<_iqti4kgg.FoodItem>) {
      return (data as List)
              .map((e) => deserialize<_iqti4kgg.FoodItem>(e))
              .toList()
          as T;
    }
    if (t == List<_ia8mvgin.FamilyGroup>) {
      return (data as List)
              .map((e) => deserialize<_ia8mvgin.FamilyGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_ialmqlwy.FamilyGroupAppUser>) {
      return (data as List)
              .map((e) => deserialize<_ialmqlwy.FamilyGroupAppUser>(e))
              .toList()
          as T;
    }
    if (t == List<_ijd0lc37.FamilyTask>) {
      return (data as List)
              .map((e) => deserialize<_ijd0lc37.FamilyTask>(e))
              .toList()
          as T;
    }
    if (t == List<_ifbb5uaf.FridgeItem>) {
      return (data as List)
              .map((e) => deserialize<_ifbb5uaf.FridgeItem>(e))
              .toList()
          as T;
    }
    if (t == List<_i6zhq424.FridgeFoodMonthlyStat>) {
      return (data as List)
              .map((e) => deserialize<_i6zhq424.FridgeFoodMonthlyStat>(e))
              .toList()
          as T;
    }
    if (t == List<_ilmf0lor.MealPlanEntry>) {
      return (data as List)
              .map((e) => deserialize<_ilmf0lor.MealPlanEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_i4di53mu.MealRecipe>) {
      return (data as List)
              .map((e) => deserialize<_i4di53mu.MealRecipe>(e))
              .toList()
          as T;
    }
    if (t == List<_i3c28jfb.MealRecipeSuggestion>) {
      return (data as List)
              .map((e) => deserialize<_i3c28jfb.MealRecipeSuggestion>(e))
              .toList()
          as T;
    }
    if (t == List<_ik066mrt.AppUser>) {
      return (data as List)
              .map((e) => deserialize<_ik066mrt.AppUser>(e))
              .toList()
          as T;
    }
    if (t == List<_i84vwr39.Category>) {
      return (data as List)
              .map((e) => deserialize<_i84vwr39.Category>(e))
              .toList()
          as T;
    }
    if (t == List<_ixm5jmpo.FoodItem>) {
      return (data as List)
              .map((e) => deserialize<_ixm5jmpo.FoodItem>(e))
              .toList()
          as T;
    }
    if (t == List<_iwlxyl1a.MeasuringUnit>) {
      return (data as List)
              .map((e) => deserialize<_iwlxyl1a.MeasuringUnit>(e))
              .toList()
          as T;
    }
    try {
      return _iaic.Protocol().deserialize<T>(data, t);
    } on _isc.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _iacc.Protocol().deserialize<T>(data, t);
    } on _isc.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2j2xfrn.AppUser => 'AppUser',
      _issw2w8j.Category => 'Category',
      _ihd4mbt2.CategoryFoodItem => 'CategoryFoodItem',
      _i7t9z3g1.FamilyGroup => 'FamilyGroup',
      _iivfykzx.FamilyGroupAppUser => 'FamilyGroupAppUser',
      _iqf3em2w.FamilyTask => 'FamilyTask',
      _iqti4kgg.FoodItem => 'FoodItem',
      _intjia2q.FoodItemInstance => 'FoodItemInstance',
      _i9vgydk0.FridgeItem => 'FridgeItem',
      _i9t4qv5h.FridgeFoodMonthlyStat => 'FridgeFoodMonthlyStat',
      _ien4nokt.FridgeStatEntry => 'FridgeStatEntry',
      _ix7hnkha.FridgeTransaction => 'FridgeTransaction',
      _iecttyo8.MealPlanEntry => 'MealPlanEntry',
      _i4hta2am.MealRecipe => 'MealRecipe',
      _ijuwyk0r.MealRecipeBookmark => 'MealRecipeBookmark',
      _i19tcbi3.MealRecipeStep => 'MealRecipeStep',
      _i23pzbri.MealRecipeSuggestion => 'MealRecipeSuggestion',
      _i8fbw743.MealSuggestionRange => 'MealSuggestionRange',
      _iixjjjrc.MealSuggestionSort => 'MealSuggestionSort',
      _ildps4zx.MeasuringUnit => 'MeasuringUnit',
      _i17kiril.ScheduledNotifyInstance => 'ScheduledNotifyInstance',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'intelli_homemaker.',
        '',
      );
    }

    switch (data) {
      case _i2j2xfrn.AppUser():
        return 'AppUser';
      case _issw2w8j.Category():
        return 'Category';
      case _ihd4mbt2.CategoryFoodItem():
        return 'CategoryFoodItem';
      case _i7t9z3g1.FamilyGroup():
        return 'FamilyGroup';
      case _iivfykzx.FamilyGroupAppUser():
        return 'FamilyGroupAppUser';
      case _iqf3em2w.FamilyTask():
        return 'FamilyTask';
      case _iqti4kgg.FoodItem():
        return 'FoodItem';
      case _intjia2q.FoodItemInstance():
        return 'FoodItemInstance';
      case _i9vgydk0.FridgeItem():
        return 'FridgeItem';
      case _i9t4qv5h.FridgeFoodMonthlyStat():
        return 'FridgeFoodMonthlyStat';
      case _ien4nokt.FridgeStatEntry():
        return 'FridgeStatEntry';
      case _ix7hnkha.FridgeTransaction():
        return 'FridgeTransaction';
      case _iecttyo8.MealPlanEntry():
        return 'MealPlanEntry';
      case _i4hta2am.MealRecipe():
        return 'MealRecipe';
      case _ijuwyk0r.MealRecipeBookmark():
        return 'MealRecipeBookmark';
      case _i19tcbi3.MealRecipeStep():
        return 'MealRecipeStep';
      case _i23pzbri.MealRecipeSuggestion():
        return 'MealRecipeSuggestion';
      case _i8fbw743.MealSuggestionRange():
        return 'MealSuggestionRange';
      case _iixjjjrc.MealSuggestionSort():
        return 'MealSuggestionSort';
      case _ildps4zx.MeasuringUnit():
        return 'MeasuringUnit';
      case _i17kiril.ScheduledNotifyInstance():
        return 'ScheduledNotifyInstance';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AppUser') {
      return deserialize<_i2j2xfrn.AppUser>(data['data']);
    }
    if (dataClassName == 'Category') {
      return deserialize<_issw2w8j.Category>(data['data']);
    }
    if (dataClassName == 'CategoryFoodItem') {
      return deserialize<_ihd4mbt2.CategoryFoodItem>(data['data']);
    }
    if (dataClassName == 'FamilyGroup') {
      return deserialize<_i7t9z3g1.FamilyGroup>(data['data']);
    }
    if (dataClassName == 'FamilyGroupAppUser') {
      return deserialize<_iivfykzx.FamilyGroupAppUser>(data['data']);
    }
    if (dataClassName == 'FamilyTask') {
      return deserialize<_iqf3em2w.FamilyTask>(data['data']);
    }
    if (dataClassName == 'FoodItem') {
      return deserialize<_iqti4kgg.FoodItem>(data['data']);
    }
    if (dataClassName == 'FoodItemInstance') {
      return deserialize<_intjia2q.FoodItemInstance>(data['data']);
    }
    if (dataClassName == 'FridgeItem') {
      return deserialize<_i9vgydk0.FridgeItem>(data['data']);
    }
    if (dataClassName == 'FridgeFoodMonthlyStat') {
      return deserialize<_i9t4qv5h.FridgeFoodMonthlyStat>(data['data']);
    }
    if (dataClassName == 'FridgeStatEntry') {
      return deserialize<_ien4nokt.FridgeStatEntry>(data['data']);
    }
    if (dataClassName == 'FridgeTransaction') {
      return deserialize<_ix7hnkha.FridgeTransaction>(data['data']);
    }
    if (dataClassName == 'MealPlanEntry') {
      return deserialize<_iecttyo8.MealPlanEntry>(data['data']);
    }
    if (dataClassName == 'MealRecipe') {
      return deserialize<_i4hta2am.MealRecipe>(data['data']);
    }
    if (dataClassName == 'MealRecipeBookmark') {
      return deserialize<_ijuwyk0r.MealRecipeBookmark>(data['data']);
    }
    if (dataClassName == 'MealRecipeStep') {
      return deserialize<_i19tcbi3.MealRecipeStep>(data['data']);
    }
    if (dataClassName == 'MealRecipeSuggestion') {
      return deserialize<_i23pzbri.MealRecipeSuggestion>(data['data']);
    }
    if (dataClassName == 'MealSuggestionRange') {
      return deserialize<_i8fbw743.MealSuggestionRange>(data['data']);
    }
    if (dataClassName == 'MealSuggestionSort') {
      return deserialize<_iixjjjrc.MealSuggestionSort>(data['data']);
    }
    if (dataClassName == 'MeasuringUnit') {
      return deserialize<_ildps4zx.MeasuringUnit>(data['data']);
    }
    if (dataClassName == 'ScheduledNotifyInstance') {
      return deserialize<_i17kiril.ScheduledNotifyInstance>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _iaic.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _iacc.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('intelli_homemaker', this);
    _iacc.Protocol().registerHostProtocol('intelli_homemaker', this);
  }

  @override
  String getModuleName() => 'intelli_homemaker';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
