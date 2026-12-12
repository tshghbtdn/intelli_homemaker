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
import 'app_user.dart' as _i2j2xfrn;
import 'family_group.dart' as _i7t9z3g1;
import 'food_item_instance.dart' as _intjia2q;
import 'scheduled_notify_instance.dart' as _i17kiril;

abstract class FamilyTask
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    _isc.UuidValue? id,
    _isc.UuidValue? scheduledNotifyInstanceId,
    _i17kiril.ScheduledNotifyInstance? scheduledNotifyInstance,
    String? name,
    String? description,
    required List<_intjia2q.FoodItemInstance> items,
    required _isc.UuidValue familyGroupId,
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
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      scheduledNotifyInstanceId:
          jsonSerialization['scheduledNotifyInstanceId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['scheduledNotifyInstanceId'],
            ),
      scheduledNotifyInstance:
          jsonSerialization['scheduledNotifyInstance'] == null
          ? null
          : _ihwr3b3k.Protocol().deserialize<_i17kiril.ScheduledNotifyInstance>(
              jsonSerialization['scheduledNotifyInstance'],
            ),
      name: jsonSerialization['name'] as String?,
      description: jsonSerialization['description'] as String?,
      items: _ihwr3b3k.Protocol().deserialize<List<_intjia2q.FoodItemInstance>>(
        jsonSerialization['items'],
      ),
      familyGroupId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['familyGroupId'],
      ),
      familyGroup: jsonSerialization['familyGroup'] == null
          ? null
          : _ihwr3b3k.Protocol().deserialize<_i7t9z3g1.FamilyGroup>(
              jsonSerialization['familyGroup'],
            ),
      assignedToId: jsonSerialization['assignedToId'] as int,
      assignedTo: jsonSerialization['assignedTo'] == null
          ? null
          : _ihwr3b3k.Protocol().deserialize<_i2j2xfrn.AppUser>(
              jsonSerialization['assignedTo'],
            ),
      createById: jsonSerialization['createById'] as int,
      createBy: jsonSerialization['createBy'] == null
          ? null
          : _ihwr3b3k.Protocol().deserialize<_i2j2xfrn.AppUser>(
              jsonSerialization['createBy'],
            ),
      dueDate: jsonSerialization['dueDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['dueDate']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      assignedToName: jsonSerialization['assignedToName'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue? scheduledNotifyInstanceId;

  _i17kiril.ScheduledNotifyInstance? scheduledNotifyInstance;

  String? name;

  String? description;

  List<_intjia2q.FoodItemInstance> items;

  _isc.UuidValue familyGroupId;

  _i7t9z3g1.FamilyGroup? familyGroup;

  int assignedToId;

  _i2j2xfrn.AppUser? assignedTo;

  int createById;

  _i2j2xfrn.AppUser? createBy;

  DateTime? dueDate;

  DateTime? createdAt;

  String? assignedToName;

  /// Returns a shallow copy of this [FamilyTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FamilyTask copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? scheduledNotifyInstanceId,
    _i17kiril.ScheduledNotifyInstance? scheduledNotifyInstance,
    String? name,
    String? description,
    List<_intjia2q.FoodItemInstance>? items,
    _isc.UuidValue? familyGroupId,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FamilyTaskImpl extends FamilyTask {
  _FamilyTaskImpl({
    _isc.UuidValue? id,
    _isc.UuidValue? scheduledNotifyInstanceId,
    _i17kiril.ScheduledNotifyInstance? scheduledNotifyInstance,
    String? name,
    String? description,
    required List<_intjia2q.FoodItemInstance> items,
    required _isc.UuidValue familyGroupId,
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
  @_isc.useResult
  @override
  FamilyTask copyWith({
    Object? id = _Undefined,
    Object? scheduledNotifyInstanceId = _Undefined,
    Object? scheduledNotifyInstance = _Undefined,
    Object? name = _Undefined,
    Object? description = _Undefined,
    List<_intjia2q.FoodItemInstance>? items,
    _isc.UuidValue? familyGroupId,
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
      id: id is _isc.UuidValue? ? id : this.id,
      scheduledNotifyInstanceId: scheduledNotifyInstanceId is _isc.UuidValue?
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
