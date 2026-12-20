/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:intelli_homemaker_server/src/generated/protocol.dart'
    as _i6dd99fd;
import 'package:serverpod/serverpod.dart' as _is;
import 'app_user.dart' as _i2j2xfrn;
import 'family_group.dart' as _i7t9z3g1;
import 'food_item_instance.dart' as _intjia2q;
import 'scheduled_notify_instance.dart' as _i17kiril;

abstract class FamilyTask
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  FamilyTask._({
    this.id,
    this.scheduledNotifyInstanceId,
    this.scheduledNotifyInstance,
    this.name,
    this.description,
    required this.items,
    required this.familyGroupId,
    this.familyGroup,
    required this.assignedToId,
    this.assignedTo,
    required this.createById,
    this.createBy,
    this.dueDate,
    this.createdAt,
    this.assignedToName,
  });

  factory FamilyTask({
    _is.UuidValue? id,
    _is.UuidValue? scheduledNotifyInstanceId,
    _i17kiril.ScheduledNotifyInstance? scheduledNotifyInstance,
    String? name,
    String? description,
    required List<_intjia2q.FoodItemInstance> items,
    required _is.UuidValue familyGroupId,
    _i7t9z3g1.FamilyGroup? familyGroup,
    required int assignedToId,
    _i2j2xfrn.AppUser? assignedTo,
    required int createById,
    _i2j2xfrn.AppUser? createBy,
    DateTime? dueDate,
    DateTime? createdAt,
    String? assignedToName,
  }) = _FamilyTaskImpl;

  factory FamilyTask.fromJson(Map<String, dynamic> jsonSerialization) {
    return FamilyTask(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      scheduledNotifyInstanceId:
          jsonSerialization['scheduledNotifyInstanceId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['scheduledNotifyInstanceId'],
            ),
      scheduledNotifyInstance:
          jsonSerialization['scheduledNotifyInstance'] == null
          ? null
          : _i6dd99fd.Protocol().deserialize<_i17kiril.ScheduledNotifyInstance>(
              jsonSerialization['scheduledNotifyInstance'],
            ),
      name: jsonSerialization['name'] as String?,
      description: jsonSerialization['description'] as String?,
      items: _i6dd99fd.Protocol().deserialize<List<_intjia2q.FoodItemInstance>>(
        jsonSerialization['items'],
      ),
      familyGroupId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['familyGroupId'],
      ),
      familyGroup: jsonSerialization['familyGroup'] == null
          ? null
          : _i6dd99fd.Protocol().deserialize<_i7t9z3g1.FamilyGroup>(
              jsonSerialization['familyGroup'],
            ),
      assignedToId: jsonSerialization['assignedToId'] as int,
      assignedTo: jsonSerialization['assignedTo'] == null
          ? null
          : _i6dd99fd.Protocol().deserialize<_i2j2xfrn.AppUser>(
              jsonSerialization['assignedTo'],
            ),
      createById: jsonSerialization['createById'] as int,
      createBy: jsonSerialization['createBy'] == null
          ? null
          : _i6dd99fd.Protocol().deserialize<_i2j2xfrn.AppUser>(
              jsonSerialization['createBy'],
            ),
      dueDate: jsonSerialization['dueDate'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['dueDate']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      assignedToName: jsonSerialization['assignedToName'] as String?,
    );
  }

  static final t = FamilyTaskTable();

  static const db = FamilyTaskRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue? scheduledNotifyInstanceId;

  _i17kiril.ScheduledNotifyInstance? scheduledNotifyInstance;

  String? name;

  String? description;

  List<_intjia2q.FoodItemInstance> items;

  _is.UuidValue familyGroupId;

  _i7t9z3g1.FamilyGroup? familyGroup;

  int assignedToId;

  _i2j2xfrn.AppUser? assignedTo;

  int createById;

  _i2j2xfrn.AppUser? createBy;

  DateTime? dueDate;

  DateTime? createdAt;

  String? assignedToName;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [FamilyTask]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  FamilyTask copyWith({
    _is.UuidValue? id,
    _is.UuidValue? scheduledNotifyInstanceId,
    _i17kiril.ScheduledNotifyInstance? scheduledNotifyInstance,
    String? name,
    String? description,
    List<_intjia2q.FoodItemInstance>? items,
    _is.UuidValue? familyGroupId,
    _i7t9z3g1.FamilyGroup? familyGroup,
    int? assignedToId,
    _i2j2xfrn.AppUser? assignedTo,
    int? createById,
    _i2j2xfrn.AppUser? createBy,
    DateTime? dueDate,
    DateTime? createdAt,
    String? assignedToName,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FamilyTask',
      if (id != null) 'id': id?.toJson(),
      if (scheduledNotifyInstanceId != null)
        'scheduledNotifyInstanceId': scheduledNotifyInstanceId?.toJson(),
      if (scheduledNotifyInstance != null)
        'scheduledNotifyInstance': scheduledNotifyInstance?.toJson(),
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'familyGroupId': familyGroupId.toJson(),
      if (familyGroup != null) 'familyGroup': familyGroup?.toJson(),
      'assignedToId': assignedToId,
      if (assignedTo != null) 'assignedTo': assignedTo?.toJson(),
      'createById': createById,
      if (createBy != null) 'createBy': createBy?.toJson(),
      if (dueDate != null) 'dueDate': dueDate?.toJson(),
      if (createdAt != null) 'createdAt': createdAt?.toJson(),
      if (assignedToName != null) 'assignedToName': assignedToName,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FamilyTask',
      if (id != null) 'id': id?.toJson(),
      if (scheduledNotifyInstanceId != null)
        'scheduledNotifyInstanceId': scheduledNotifyInstanceId?.toJson(),
      if (scheduledNotifyInstance != null)
        'scheduledNotifyInstance': scheduledNotifyInstance?.toJsonForProtocol(),
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'familyGroupId': familyGroupId.toJson(),
      if (familyGroup != null) 'familyGroup': familyGroup?.toJsonForProtocol(),
      'assignedToId': assignedToId,
      if (assignedTo != null) 'assignedTo': assignedTo?.toJsonForProtocol(),
      'createById': createById,
      if (createBy != null) 'createBy': createBy?.toJsonForProtocol(),
      if (dueDate != null) 'dueDate': dueDate?.toJson(),
      if (createdAt != null) 'createdAt': createdAt?.toJson(),
      if (assignedToName != null) 'assignedToName': assignedToName,
    };
  }

  static FamilyTaskInclude include({
    _i17kiril.ScheduledNotifyInstanceInclude? scheduledNotifyInstance,
    _i7t9z3g1.FamilyGroupInclude? familyGroup,
    _i2j2xfrn.AppUserInclude? assignedTo,
    _i2j2xfrn.AppUserInclude? createBy,
  }) {
    return FamilyTaskInclude._(
      scheduledNotifyInstance: scheduledNotifyInstance,
      familyGroup: familyGroup,
      assignedTo: assignedTo,
      createBy: createBy,
    );
  }

  static FamilyTaskIncludeList includeList({
    _is.WhereExpressionBuilder<FamilyTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FamilyTaskTable>? orderBy,
    _is.OrderByListBuilder<FamilyTaskTable>? orderByList,
    FamilyTaskInclude? include,
  }) {
    return FamilyTaskIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FamilyTask.t),
      orderByList: orderByList?.call(FamilyTask.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FamilyTaskImpl extends FamilyTask {
  _FamilyTaskImpl({
    _is.UuidValue? id,
    _is.UuidValue? scheduledNotifyInstanceId,
    _i17kiril.ScheduledNotifyInstance? scheduledNotifyInstance,
    String? name,
    String? description,
    required List<_intjia2q.FoodItemInstance> items,
    required _is.UuidValue familyGroupId,
    _i7t9z3g1.FamilyGroup? familyGroup,
    required int assignedToId,
    _i2j2xfrn.AppUser? assignedTo,
    required int createById,
    _i2j2xfrn.AppUser? createBy,
    DateTime? dueDate,
    DateTime? createdAt,
    String? assignedToName,
  }) : super._(
         id: id,
         scheduledNotifyInstanceId: scheduledNotifyInstanceId,
         scheduledNotifyInstance: scheduledNotifyInstance,
         name: name,
         description: description,
         items: items,
         familyGroupId: familyGroupId,
         familyGroup: familyGroup,
         assignedToId: assignedToId,
         assignedTo: assignedTo,
         createById: createById,
         createBy: createBy,
         dueDate: dueDate,
         createdAt: createdAt,
         assignedToName: assignedToName,
       );

  /// Returns a shallow copy of this [FamilyTask]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  FamilyTask copyWith({
    Object? id = _Undefined,
    Object? scheduledNotifyInstanceId = _Undefined,
    Object? scheduledNotifyInstance = _Undefined,
    Object? name = _Undefined,
    Object? description = _Undefined,
    List<_intjia2q.FoodItemInstance>? items,
    _is.UuidValue? familyGroupId,
    Object? familyGroup = _Undefined,
    int? assignedToId,
    Object? assignedTo = _Undefined,
    int? createById,
    Object? createBy = _Undefined,
    Object? dueDate = _Undefined,
    Object? createdAt = _Undefined,
    Object? assignedToName = _Undefined,
  }) {
    return FamilyTask(
      id: id is _is.UuidValue? ? id : this.id,
      scheduledNotifyInstanceId: scheduledNotifyInstanceId is _is.UuidValue?
          ? scheduledNotifyInstanceId
          : this.scheduledNotifyInstanceId,
      scheduledNotifyInstance:
          scheduledNotifyInstance is _i17kiril.ScheduledNotifyInstance?
          ? scheduledNotifyInstance
          : this.scheduledNotifyInstance?.copyWith(),
      name: name is String? ? name : this.name,
      description: description is String? ? description : this.description,
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      familyGroupId: familyGroupId ?? this.familyGroupId,
      familyGroup: familyGroup is _i7t9z3g1.FamilyGroup?
          ? familyGroup
          : this.familyGroup?.copyWith(),
      assignedToId: assignedToId ?? this.assignedToId,
      assignedTo: assignedTo is _i2j2xfrn.AppUser?
          ? assignedTo
          : this.assignedTo?.copyWith(),
      createById: createById ?? this.createById,
      createBy: createBy is _i2j2xfrn.AppUser?
          ? createBy
          : this.createBy?.copyWith(),
      dueDate: dueDate is DateTime? ? dueDate : this.dueDate,
      createdAt: createdAt is DateTime? ? createdAt : this.createdAt,
      assignedToName: assignedToName is String?
          ? assignedToName
          : this.assignedToName,
    );
  }
}

class FamilyTaskUpdateTable extends _is.UpdateTable<FamilyTaskTable> {
  FamilyTaskUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> scheduledNotifyInstanceId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.scheduledNotifyInstanceId,
    value,
  );

  _is.ColumnValue<String, String> name(String? value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> description(String? value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<
    List<_intjia2q.FoodItemInstance>,
    List<_intjia2q.FoodItemInstance>
  >
  items(List<_intjia2q.FoodItemInstance> value) => _is.ColumnValue(
    table.items,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> familyGroupId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.familyGroupId,
    value,
  );

  _is.ColumnValue<int, int> assignedToId(int value) => _is.ColumnValue(
    table.assignedToId,
    value,
  );

  _is.ColumnValue<int, int> createById(int value) => _is.ColumnValue(
    table.createById,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> dueDate(DateTime? value) =>
      _is.ColumnValue(
        table.dueDate,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime? value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class FamilyTaskTable extends _is.Table<_is.UuidValue?> {
  FamilyTaskTable({super.tableRelation}) : super(tableName: 'family_task') {
    updateTable = FamilyTaskUpdateTable(this);
    scheduledNotifyInstanceId = _is.ColumnUuid(
      'scheduledNotifyInstanceId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
      hasDefault: true,
    );
    description = _is.ColumnString(
      'description',
      this,
      hasDefault: true,
    );
    items = _is.ColumnSerializable<List<_intjia2q.FoodItemInstance>>(
      'items',
      this,
    );
    familyGroupId = _is.ColumnUuid(
      'familyGroupId',
      this,
    );
    assignedToId = _is.ColumnInt(
      'assignedToId',
      this,
    );
    createById = _is.ColumnInt(
      'createById',
      this,
    );
    dueDate = _is.ColumnDateTime(
      'dueDate',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final FamilyTaskUpdateTable updateTable;

  late final _is.ColumnUuid scheduledNotifyInstanceId;

  _i17kiril.ScheduledNotifyInstanceTable? _scheduledNotifyInstance;

  late final _is.ColumnString name;

  late final _is.ColumnString description;

  late final _is.ColumnSerializable<List<_intjia2q.FoodItemInstance>> items;

  late final _is.ColumnUuid familyGroupId;

  _i7t9z3g1.FamilyGroupTable? _familyGroup;

  late final _is.ColumnInt assignedToId;

  _i2j2xfrn.AppUserTable? _assignedTo;

  late final _is.ColumnInt createById;

  _i2j2xfrn.AppUserTable? _createBy;

  late final _is.ColumnDateTime dueDate;

  late final _is.ColumnDateTime createdAt;

  _i17kiril.ScheduledNotifyInstanceTable get scheduledNotifyInstance {
    if (_scheduledNotifyInstance != null) return _scheduledNotifyInstance!;
    _scheduledNotifyInstance = _is.createRelationTable(
      relationFieldName: 'scheduledNotifyInstance',
      field: FamilyTask.t.scheduledNotifyInstanceId,
      foreignField: _i17kiril.ScheduledNotifyInstance.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i17kiril.ScheduledNotifyInstanceTable(
            tableRelation: foreignTableRelation,
          ),
    );
    return _scheduledNotifyInstance!;
  }

  _i7t9z3g1.FamilyGroupTable get familyGroup {
    if (_familyGroup != null) return _familyGroup!;
    _familyGroup = _is.createRelationTable(
      relationFieldName: 'familyGroup',
      field: FamilyTask.t.familyGroupId,
      foreignField: _i7t9z3g1.FamilyGroup.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i7t9z3g1.FamilyGroupTable(tableRelation: foreignTableRelation),
    );
    return _familyGroup!;
  }

  _i2j2xfrn.AppUserTable get assignedTo {
    if (_assignedTo != null) return _assignedTo!;
    _assignedTo = _is.createRelationTable(
      relationFieldName: 'assignedTo',
      field: FamilyTask.t.assignedToId,
      foreignField: _i2j2xfrn.AppUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2j2xfrn.AppUserTable(tableRelation: foreignTableRelation),
    );
    return _assignedTo!;
  }

  _i2j2xfrn.AppUserTable get createBy {
    if (_createBy != null) return _createBy!;
    _createBy = _is.createRelationTable(
      relationFieldName: 'createBy',
      field: FamilyTask.t.createById,
      foreignField: _i2j2xfrn.AppUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2j2xfrn.AppUserTable(tableRelation: foreignTableRelation),
    );
    return _createBy!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    scheduledNotifyInstanceId,
    name,
    description,
    items,
    familyGroupId,
    assignedToId,
    createById,
    dueDate,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'scheduledNotifyInstance') {
      return scheduledNotifyInstance;
    }
    if (relationField == 'familyGroup') {
      return familyGroup;
    }
    if (relationField == 'assignedTo') {
      return assignedTo;
    }
    if (relationField == 'createBy') {
      return createBy;
    }
    return null;
  }
}

class FamilyTaskInclude extends _is.IncludeObject {
  FamilyTaskInclude._({
    _i17kiril.ScheduledNotifyInstanceInclude? scheduledNotifyInstance,
    _i7t9z3g1.FamilyGroupInclude? familyGroup,
    _i2j2xfrn.AppUserInclude? assignedTo,
    _i2j2xfrn.AppUserInclude? createBy,
  }) {
    _scheduledNotifyInstance = scheduledNotifyInstance;
    _familyGroup = familyGroup;
    _assignedTo = assignedTo;
    _createBy = createBy;
  }

  _i17kiril.ScheduledNotifyInstanceInclude? _scheduledNotifyInstance;

  _i7t9z3g1.FamilyGroupInclude? _familyGroup;

  _i2j2xfrn.AppUserInclude? _assignedTo;

  _i2j2xfrn.AppUserInclude? _createBy;

  @override
  Map<String, _is.Include?> get includes => {
    'scheduledNotifyInstance': _scheduledNotifyInstance,
    'familyGroup': _familyGroup,
    'assignedTo': _assignedTo,
    'createBy': _createBy,
  };

  @override
  _is.Table<_is.UuidValue?> get table => FamilyTask.t;
}

class FamilyTaskIncludeList extends _is.IncludeList {
  FamilyTaskIncludeList._({
    _is.WhereExpressionBuilder<FamilyTaskTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(FamilyTask.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => FamilyTask.t;
}

class FamilyTaskRepository {
  const FamilyTaskRepository._();

  final attachRow = const FamilyTaskAttachRowRepository._();

  final detachRow = const FamilyTaskDetachRowRepository._();

  /// Returns a list of [FamilyTask]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<FamilyTask>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FamilyTaskTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FamilyTaskTable>? orderBy,
    _is.OrderByListBuilder<FamilyTaskTable>? orderByList,
    _is.Transaction? transaction,
    FamilyTaskInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<FamilyTask>(
      where: where?.call(FamilyTask.t),
      orderBy: orderBy?.call(FamilyTask.t),
      orderByList: orderByList?.call(FamilyTask.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [FamilyTask] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<FamilyTask?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FamilyTaskTable>? where,
    int? offset,
    _is.OrderByBuilder<FamilyTaskTable>? orderBy,
    _is.OrderByListBuilder<FamilyTaskTable>? orderByList,
    _is.Transaction? transaction,
    FamilyTaskInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<FamilyTask>(
      where: where?.call(FamilyTask.t),
      orderBy: orderBy?.call(FamilyTask.t),
      orderByList: orderByList?.call(FamilyTask.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [FamilyTask] by its [id] or null if no such row exists.
  Future<FamilyTask?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    FamilyTaskInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<FamilyTask>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [FamilyTask]s in the list and returns the inserted rows.
  ///
  /// The returned [FamilyTask]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FamilyTask>> insert(
    _is.DatabaseSession session,
    List<FamilyTask> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<FamilyTask>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [FamilyTask] and returns the inserted row.
  ///
  /// The returned [FamilyTask] will have its `id` field set.
  Future<FamilyTask> insertRow(
    _is.DatabaseSession session,
    FamilyTask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<FamilyTask>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [FamilyTask]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [FamilyTask]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FamilyTask>> upsert(
    _is.DatabaseSession session,
    List<FamilyTask> rows, {
    required _is.ColumnSelections<FamilyTaskTable> conflictColumns,
    _is.ColumnSelections<FamilyTaskTable>? updateColumns,
    _is.WhereExpressionBuilder<FamilyTaskTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<FamilyTask>(
      rows,
      conflictColumns: conflictColumns(FamilyTask.t),
      updateColumns: updateColumns?.call(FamilyTask.t),
      updateWhere: updateWhere?.call(FamilyTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [FamilyTask] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [FamilyTask] will have its `id` field set.
  Future<FamilyTask?> upsertRow(
    _is.DatabaseSession session,
    FamilyTask row, {
    required _is.ColumnSelections<FamilyTaskTable> conflictColumns,
    _is.ColumnSelections<FamilyTaskTable>? updateColumns,
    _is.WhereExpressionBuilder<FamilyTaskTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<FamilyTask>(
      row,
      conflictColumns: conflictColumns(FamilyTask.t),
      updateColumns: updateColumns?.call(FamilyTask.t),
      updateWhere: updateWhere?.call(FamilyTask.t),
      transaction: transaction,
    );
  }

  /// Updates all [FamilyTask]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FamilyTask>> update(
    _is.DatabaseSession session,
    List<FamilyTask> rows, {
    _is.ColumnSelections<FamilyTaskTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<FamilyTask>(
      rows,
      columns: columns?.call(FamilyTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [FamilyTask]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<FamilyTask> updateRow(
    _is.DatabaseSession session,
    FamilyTask row, {
    _is.ColumnSelections<FamilyTaskTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<FamilyTask>(
      row,
      columns: columns?.call(FamilyTask.t),
      transaction: transaction,
    );
  }

  /// Updates a single [FamilyTask] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<FamilyTask?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<FamilyTaskUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<FamilyTask>(
      id,
      columnValues: columnValues(FamilyTask.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [FamilyTask]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FamilyTask>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FamilyTaskUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<FamilyTaskTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FamilyTaskTable>? orderBy,
    _is.OrderByListBuilder<FamilyTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<FamilyTask>(
      columnValues: columnValues(FamilyTask.t.updateTable),
      where: where(FamilyTask.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FamilyTask.t),
      orderByList: orderByList?.call(FamilyTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [FamilyTask]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FamilyTask>> delete(
    _is.DatabaseSession session,
    List<FamilyTask> rows, {
    _is.OrderByBuilder<FamilyTaskTable>? orderBy,
    _is.OrderByListBuilder<FamilyTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<FamilyTask>(
      rows,
      orderBy: orderBy?.call(FamilyTask.t),
      orderByList: orderByList?.call(FamilyTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [FamilyTask].
  Future<FamilyTask> deleteRow(
    _is.DatabaseSession session,
    FamilyTask row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<FamilyTask>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FamilyTask>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FamilyTaskTable> where,
    _is.OrderByBuilder<FamilyTaskTable>? orderBy,
    _is.OrderByListBuilder<FamilyTaskTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<FamilyTask>(
      where: where(FamilyTask.t),
      orderBy: orderBy?.call(FamilyTask.t),
      orderByList: orderByList?.call(FamilyTask.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FamilyTaskTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<FamilyTask>(
      where: where?.call(FamilyTask.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [FamilyTask] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FamilyTaskTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<FamilyTask>(
      where: where(FamilyTask.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class FamilyTaskAttachRowRepository {
  const FamilyTaskAttachRowRepository._();

  /// Creates a relation between the given [FamilyTask] and [ScheduledNotifyInstance]
  /// by setting the [FamilyTask]'s foreign key `scheduledNotifyInstanceId` to refer to the [ScheduledNotifyInstance].
  Future<void> scheduledNotifyInstance(
    _is.DatabaseSession session,
    FamilyTask familyTask,
    _i17kiril.ScheduledNotifyInstance scheduledNotifyInstance, {
    _is.Transaction? transaction,
  }) async {
    if (familyTask.id == null) {
      throw ArgumentError.notNull('familyTask.id');
    }
    if (scheduledNotifyInstance.id == null) {
      throw ArgumentError.notNull('scheduledNotifyInstance.id');
    }

    var $familyTask = familyTask.copyWith(
      scheduledNotifyInstanceId: scheduledNotifyInstance.id,
    );
    await session.db.updateRow<FamilyTask>(
      $familyTask,
      columns: [FamilyTask.t.scheduledNotifyInstanceId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [FamilyTask] and [FamilyGroup]
  /// by setting the [FamilyTask]'s foreign key `familyGroupId` to refer to the [FamilyGroup].
  Future<void> familyGroup(
    _is.DatabaseSession session,
    FamilyTask familyTask,
    _i7t9z3g1.FamilyGroup familyGroup, {
    _is.Transaction? transaction,
  }) async {
    if (familyTask.id == null) {
      throw ArgumentError.notNull('familyTask.id');
    }
    if (familyGroup.id == null) {
      throw ArgumentError.notNull('familyGroup.id');
    }

    var $familyTask = familyTask.copyWith(familyGroupId: familyGroup.id);
    await session.db.updateRow<FamilyTask>(
      $familyTask,
      columns: [FamilyTask.t.familyGroupId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [FamilyTask] and [AppUser]
  /// by setting the [FamilyTask]'s foreign key `assignedToId` to refer to the [AppUser].
  Future<void> assignedTo(
    _is.DatabaseSession session,
    FamilyTask familyTask,
    _i2j2xfrn.AppUser assignedTo, {
    _is.Transaction? transaction,
  }) async {
    if (familyTask.id == null) {
      throw ArgumentError.notNull('familyTask.id');
    }
    if (assignedTo.id == null) {
      throw ArgumentError.notNull('assignedTo.id');
    }

    var $familyTask = familyTask.copyWith(assignedToId: assignedTo.id);
    await session.db.updateRow<FamilyTask>(
      $familyTask,
      columns: [FamilyTask.t.assignedToId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [FamilyTask] and [AppUser]
  /// by setting the [FamilyTask]'s foreign key `createById` to refer to the [AppUser].
  Future<void> createBy(
    _is.DatabaseSession session,
    FamilyTask familyTask,
    _i2j2xfrn.AppUser createBy, {
    _is.Transaction? transaction,
  }) async {
    if (familyTask.id == null) {
      throw ArgumentError.notNull('familyTask.id');
    }
    if (createBy.id == null) {
      throw ArgumentError.notNull('createBy.id');
    }

    var $familyTask = familyTask.copyWith(createById: createBy.id);
    await session.db.updateRow<FamilyTask>(
      $familyTask,
      columns: [FamilyTask.t.createById],
      transaction: transaction,
    );
  }
}

class FamilyTaskDetachRowRepository {
  const FamilyTaskDetachRowRepository._();

  /// Detaches the relation between this [FamilyTask] and the [ScheduledNotifyInstance] set in `scheduledNotifyInstance`
  /// by setting the [FamilyTask]'s foreign key `scheduledNotifyInstanceId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> scheduledNotifyInstance(
    _is.DatabaseSession session,
    FamilyTask familyTask, {
    _is.Transaction? transaction,
  }) async {
    if (familyTask.id == null) {
      throw ArgumentError.notNull('familyTask.id');
    }

    var $familyTask = familyTask.copyWith(scheduledNotifyInstanceId: null);
    await session.db.updateRow<FamilyTask>(
      $familyTask,
      columns: [FamilyTask.t.scheduledNotifyInstanceId],
      transaction: transaction,
    );
  }
}
