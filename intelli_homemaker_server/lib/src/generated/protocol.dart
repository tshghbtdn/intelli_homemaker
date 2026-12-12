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
import 'package:intelli_homemaker_server/src/generated/app_user.dart'
    as _ifdf3km9;
import 'package:intelli_homemaker_server/src/generated/category.dart'
    as _ipqjuy63;
import 'package:intelli_homemaker_server/src/generated/family_group.dart'
    as _i3powr5x;
import 'package:intelli_homemaker_server/src/generated/family_group_app_user.dart'
    as _il8l8kqd;
import 'package:intelli_homemaker_server/src/generated/family_task.dart'
    as _in30pp4x;
import 'package:intelli_homemaker_server/src/generated/food_item.dart'
    as _i75wpk44;
import 'package:intelli_homemaker_server/src/generated/fridge_food_monthly_stat.dart'
    as _ik8tle4g;
import 'package:intelli_homemaker_server/src/generated/fridge_Item.dart'
    as _iopgzxz2;
import 'package:intelli_homemaker_server/src/generated/meal_plan_entry.dart'
    as _iex3noqm;
import 'package:intelli_homemaker_server/src/generated/meal_recipe.dart'
    as _ivpng59x;
import 'package:intelli_homemaker_server/src/generated/meal_recipe_suggestion.dart'
    as _i4b37i29;
import 'package:intelli_homemaker_server/src/generated/measuring_unit.dart'
    as _iimgs5v6;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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

class Protocol extends _is.DatabaseSerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    _isp.TableDefinition(
      name: 'app_user',
      dartName: 'AppUser',
      schema: 'public',
      module: 'intelli_homemaker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'fcmToken',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'app_user_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'app_user_auth_user_id_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'category',
      dartName: 'Category',
      schema: 'public',
      module: 'intelli_homemaker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'category_food_item',
      dartName: 'CategoryFoodItem',
      schema: 'public',
      module: 'intelli_homemaker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'categoryId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'foodItemId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'category_food_item_fk_0',
          columns: ['categoryId'],
          referenceTable: 'category',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'category_food_item_fk_1',
          columns: ['foodItemId'],
          referenceTable: 'food_item',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'family_group',
      dartName: 'FamilyGroup',
      schema: 'public',
      module: 'intelli_homemaker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'createById',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'family_group_fk_0',
          columns: ['createById'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'family_group_app_user',
      dartName: 'FamilyGroupAppUser',
      schema: 'public',
      module: 'intelli_homemaker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'familyGroupId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'appUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'family_group_app_user_fk_0',
          columns: ['familyGroupId'],
          referenceTable: 'family_group',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'family_group_app_user_fk_1',
          columns: ['appUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'family_task',
      dartName: 'FamilyTask',
      schema: 'public',
      module: 'intelli_homemaker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'scheduledNotifyInstanceId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'items',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:FoodItemInstance>',
        ),
        _isp.ColumnDefinition(
          name: 'familyGroupId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'assignedToId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createById',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'dueDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'family_task_fk_0',
          columns: ['scheduledNotifyInstanceId'],
          referenceTable: 'scheduled_notify_instance',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'family_task_fk_1',
          columns: ['familyGroupId'],
          referenceTable: 'family_group',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'family_task_fk_2',
          columns: ['assignedToId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'family_task_fk_3',
          columns: ['createById'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'food_item',
      dartName: 'FoodItem',
      schema: 'public',
      module: 'intelli_homemaker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'fridge_item',
      dartName: 'FridgeItem',
      schema: 'public',
      module: 'intelli_homemaker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'familyId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'foodItemId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'quantity',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'measuringUnitId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'expiry',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'fridge_item_fk_0',
          columns: ['familyId'],
          referenceTable: 'family_group',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'fridge_item_fk_1',
          columns: ['foodItemId'],
          referenceTable: 'food_item',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'fridge_item_fk_2',
          columns: ['measuringUnitId'],
          referenceTable: 'measuring_unit',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'fridge_transaction',
      dartName: 'FridgeTransaction',
      schema: 'public',
      module: 'intelli_homemaker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'familyId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'foodItemId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'measuringUnitId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'quantityChange',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'fridge_transaction_fk_0',
          columns: ['familyId'],
          referenceTable: 'family_group',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'fridge_transaction_fk_1',
          columns: ['foodItemId'],
          referenceTable: 'food_item',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'fridge_transaction_fk_2',
          columns: ['measuringUnitId'],
          referenceTable: 'measuring_unit',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'meal_plan_entry',
      dartName: 'MealPlanEntry',
      schema: 'public',
      module: 'intelli_homemaker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'familyGroupId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'meals',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<protocol:MealRecipe>?',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'scheduledAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'meal_plan_entry_fk_0',
          columns: ['familyGroupId'],
          referenceTable: 'family_group',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'meal_recipe',
      dartName: 'MealRecipe',
      schema: 'public',
      module: 'intelli_homemaker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'mealType',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
          columnDefault: '\'dinner\'',
        ),
        _isp.ColumnDefinition(
          name: 'prepTimeMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
          columnDefault: '30',
        ),
        _isp.ColumnDefinition(
          name: 'servings',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
          columnDefault: '2',
        ),
        _isp.ColumnDefinition(
          name: 'creatorId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'familyGroupId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'isPublic',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'ingredients',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:FoodItemInstance>',
        ),
        _isp.ColumnDefinition(
          name: 'step',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:MealRecipeStep>',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'meal_recipe_fk_0',
          columns: ['creatorId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'meal_recipe_fk_1',
          columns: ['familyGroupId'],
          referenceTable: 'family_group',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'meal_recipe_is_public_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isPublic',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'meal_recipe_bookmark',
      dartName: 'MealRecipeBookmark',
      schema: 'public',
      module: 'intelli_homemaker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'recipeId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'appUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'meal_recipe_bookmark_fk_0',
          columns: ['recipeId'],
          referenceTable: 'meal_recipe',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'meal_recipe_bookmark_fk_1',
          columns: ['appUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'meal_recipe_bookmark_user_recipe_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'appUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipeId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'measuring_unit',
      dartName: 'MeasuringUnit',
      schema: 'public',
      module: 'intelli_homemaker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'baseUnitId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'scaleFactor',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'measuring_unit_fk_0',
          columns: ['baseUnitId'],
          referenceTable: 'measuring_unit',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'scheduled_notify_instance',
      dartName: 'ScheduledNotifyInstance',
      schema: 'public',
      module: 'intelli_homemaker',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'targetId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'scheduledAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'scheduled_notify_instance_fk_0',
          columns: ['targetId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    ..._iais.Protocol.targetTableDefinitions,
    ..._iacs.Protocol.targetTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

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
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_i2j2xfrn.AppUser?>()) {
      return (data != null ? _i2j2xfrn.AppUser.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_issw2w8j.Category?>()) {
      return (data != null ? _issw2w8j.Category.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ihd4mbt2.CategoryFoodItem?>()) {
      return (data != null ? _ihd4mbt2.CategoryFoodItem.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7t9z3g1.FamilyGroup?>()) {
      return (data != null ? _i7t9z3g1.FamilyGroup.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iivfykzx.FamilyGroupAppUser?>()) {
      return (data != null ? _iivfykzx.FamilyGroupAppUser.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqf3em2w.FamilyTask?>()) {
      return (data != null ? _iqf3em2w.FamilyTask.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqti4kgg.FoodItem?>()) {
      return (data != null ? _iqti4kgg.FoodItem.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_intjia2q.FoodItemInstance?>()) {
      return (data != null ? _intjia2q.FoodItemInstance.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i9vgydk0.FridgeItem?>()) {
      return (data != null ? _i9vgydk0.FridgeItem.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i9t4qv5h.FridgeFoodMonthlyStat?>()) {
      return (data != null
              ? _i9t4qv5h.FridgeFoodMonthlyStat.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ien4nokt.FridgeStatEntry?>()) {
      return (data != null ? _ien4nokt.FridgeStatEntry.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ix7hnkha.FridgeTransaction?>()) {
      return (data != null ? _ix7hnkha.FridgeTransaction.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iecttyo8.MealPlanEntry?>()) {
      return (data != null ? _iecttyo8.MealPlanEntry.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4hta2am.MealRecipe?>()) {
      return (data != null ? _i4hta2am.MealRecipe.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijuwyk0r.MealRecipeBookmark?>()) {
      return (data != null ? _ijuwyk0r.MealRecipeBookmark.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i19tcbi3.MealRecipeStep?>()) {
      return (data != null ? _i19tcbi3.MealRecipeStep.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i23pzbri.MealRecipeSuggestion?>()) {
      return (data != null
              ? _i23pzbri.MealRecipeSuggestion.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i8fbw743.MealSuggestionRange?>()) {
      return (data != null
              ? _i8fbw743.MealSuggestionRange.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iixjjjrc.MealSuggestionSort?>()) {
      return (data != null ? _iixjjjrc.MealSuggestionSort.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ildps4zx.MeasuringUnit?>()) {
      return (data != null ? _ildps4zx.MeasuringUnit.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i17kiril.ScheduledNotifyInstance?>()) {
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
    if (t == _is.getType<List<_i4hta2am.MealRecipe>?>()) {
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
    if (t == List<_i3powr5x.FamilyGroup>) {
      return (data as List)
              .map((e) => deserialize<_i3powr5x.FamilyGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_il8l8kqd.FamilyGroupAppUser>) {
      return (data as List)
              .map((e) => deserialize<_il8l8kqd.FamilyGroupAppUser>(e))
              .toList()
          as T;
    }
    if (t == List<_in30pp4x.FamilyTask>) {
      return (data as List)
              .map((e) => deserialize<_in30pp4x.FamilyTask>(e))
              .toList()
          as T;
    }
    if (t == List<_iopgzxz2.FridgeItem>) {
      return (data as List)
              .map((e) => deserialize<_iopgzxz2.FridgeItem>(e))
              .toList()
          as T;
    }
    if (t == List<_ik8tle4g.FridgeFoodMonthlyStat>) {
      return (data as List)
              .map((e) => deserialize<_ik8tle4g.FridgeFoodMonthlyStat>(e))
              .toList()
          as T;
    }
    if (t == List<_iex3noqm.MealPlanEntry>) {
      return (data as List)
              .map((e) => deserialize<_iex3noqm.MealPlanEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_ivpng59x.MealRecipe>) {
      return (data as List)
              .map((e) => deserialize<_ivpng59x.MealRecipe>(e))
              .toList()
          as T;
    }
    if (t == List<_i4b37i29.MealRecipeSuggestion>) {
      return (data as List)
              .map((e) => deserialize<_i4b37i29.MealRecipeSuggestion>(e))
              .toList()
          as T;
    }
    if (t == List<_ifdf3km9.AppUser>) {
      return (data as List)
              .map((e) => deserialize<_ifdf3km9.AppUser>(e))
              .toList()
          as T;
    }
    if (t == List<_ipqjuy63.Category>) {
      return (data as List)
              .map((e) => deserialize<_ipqjuy63.Category>(e))
              .toList()
          as T;
    }
    if (t == List<_i75wpk44.FoodItem>) {
      return (data as List)
              .map((e) => deserialize<_i75wpk44.FoodItem>(e))
              .toList()
          as T;
    }
    if (t == List<_iimgs5v6.MeasuringUnit>) {
      return (data as List)
              .map((e) => deserialize<_iimgs5v6.MeasuringUnit>(e))
              .toList()
          as T;
    }
    try {
      return _iais.Protocol().deserialize<T>(data, t);
    } on _is.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _iacs.Protocol().deserialize<T>(data, t);
    } on _is.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _isp.Protocol().deserialize<T>(data, t);
    } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _iacs.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod.')) {
      data['className'] = dataClassName.substring(10);
      return _isp.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('intelli_homemaker', this);
    _iacs.Protocol().registerHostProtocol('intelli_homemaker', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i2j2xfrn.AppUser:
        return _i2j2xfrn.AppUser.t;
      case _issw2w8j.Category:
        return _issw2w8j.Category.t;
      case _ihd4mbt2.CategoryFoodItem:
        return _ihd4mbt2.CategoryFoodItem.t;
      case _i7t9z3g1.FamilyGroup:
        return _i7t9z3g1.FamilyGroup.t;
      case _iivfykzx.FamilyGroupAppUser:
        return _iivfykzx.FamilyGroupAppUser.t;
      case _iqf3em2w.FamilyTask:
        return _iqf3em2w.FamilyTask.t;
      case _iqti4kgg.FoodItem:
        return _iqti4kgg.FoodItem.t;
      case _i9vgydk0.FridgeItem:
        return _i9vgydk0.FridgeItem.t;
      case _ix7hnkha.FridgeTransaction:
        return _ix7hnkha.FridgeTransaction.t;
      case _iecttyo8.MealPlanEntry:
        return _iecttyo8.MealPlanEntry.t;
      case _i4hta2am.MealRecipe:
        return _i4hta2am.MealRecipe.t;
      case _ijuwyk0r.MealRecipeBookmark:
        return _ijuwyk0r.MealRecipeBookmark.t;
      case _ildps4zx.MeasuringUnit:
        return _ildps4zx.MeasuringUnit.t;
      case _i17kiril.ScheduledNotifyInstance:
        return _i17kiril.ScheduledNotifyInstance.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
