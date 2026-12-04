import 'package:intelli_homemaker_client/intelli_homemaker_client.dart'
    as protocol;

import '../../../client.dart' as app_client;
import '../domain/task_assignee.dart';
import '../domain/task_draft.dart';
import '../domain/task_item.dart';
import 'task_repository.dart';

/// Repository công việc gia đình và danh sách mua sắm kết nối Serverpod Endpoint ([FamilyTaskEndpoint]).
class ServerpodTaskRepository implements TaskRepository {
  ServerpodTaskRepository({
    this.client,
    this.activeFamilyGroupIdProvider,
  });

  final protocol.Client? client;
  final protocol.UuidValue? Function()? activeFamilyGroupIdProvider;

  protocol.Client get _client => client ?? app_client.client;

  static const String _donePrefix = '[DONE]';
  static const String _personalTag = '[PERSONAL]';

  /// Thêm hoặc gỡ thẻ trạng thái ([_donePrefix], [_personalTag]) mà không phụ thuộc dấu cách thừa sau khi server trim.
  static String applyDescriptionTag(
    String description,
    String tag,
    bool present,
  ) {
    final cleaned = description
        .replaceAll(tag, '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (!present) return cleaned;
    return cleaned.isEmpty ? tag : '$tag $cleaned';
  }

  @override
  Future<List<TaskItem>> getTasks(TaskScope scope) async {
    final familyId = activeFamilyGroupIdProvider?.call();
    if (familyId == null) return const [];

    const pageSize = 100;
    final tasks = <protocol.FamilyTask>[];
    var offset = 0;
    while (true) {
      final batch = await _client.familyTask.listByFamily(
        familyId,
        limit: pageSize,
        offset: offset,
      );
      tasks.addAll(batch);
      if (batch.length < pageSize) break;
      offset += batch.length;
    }
    final mapped = tasks.map(_mapTask).toList();

    if (scope == TaskScope.personal) {
      return mapped.where((t) => t.scope == TaskScope.personal).toList();
    }
    return mapped.where((t) => t.scope == TaskScope.family).toList();
  }

  @override
  Future<List<TaskAssignee>> getAssignees() async {
    final familyId = activeFamilyGroupIdProvider?.call();
    if (familyId == null) return const [];

    final members = await _client.familyGroup.listMembers(familyId);
    return members.map((m) {
      final id = m.appUserId.toString();
      final name = _resolveMemberName(
        displayName: m.displayName,
        userName: m.userName,
        appUserId: m.appUserId,
      );
      return TaskAssignee(
        id: id,
        name: name,
        avatarText: _initials(name),
      );
    }).toList();
  }

  @override
  Future<TaskItem> addTask(TaskDraft draft) async {
    final familyId = activeFamilyGroupIdProvider?.call();
    if (familyId == null) {
      throw StateError('Chưa chọn nhóm gia đình.');
    }

    final normalized = draft.normalized();
    final members = await _client.familyGroup.listMembers(familyId);
    if (members.isEmpty) {
      throw StateError('Nhóm gia đình chưa có thành viên.');
    }

    int resolvedAssigneeId;
    if (normalized.assignee?.id != null) {
      final parsed = int.tryParse(normalized.assignee!.id);
      if (parsed != null && members.any((m) => m.appUserId == parsed)) {
        resolvedAssigneeId = parsed;
      } else {
        resolvedAssigneeId = members.first.appUserId;
      }
    } else {
      resolvedAssigneeId = members.first.appUserId;
    }

    var description = '';
    if (normalized.scope == TaskScope.personal) {
      description = _personalTag;
    }

    final task = protocol.FamilyTask(
      familyGroupId: familyId,
      name: normalized.title,
      description: description,
      items: const [],
      assignedToId: resolvedAssigneeId,
      createById: resolvedAssigneeId,
      dueDate: normalized.dueDate,
      scheduledNotifyInstanceId: protocol.Uuid().v4obj(),
    );

    final created = await _client.familyTask.create(task);
    return _mapTask(created);
  }

  @override
  Future<TaskItem> updateTask(TaskItem task) async {
    final familyId = activeFamilyGroupIdProvider?.call();
    if (familyId == null) {
      throw StateError('Chưa chọn nhóm gia đình.');
    }

    final members = await _client.familyGroup.listMembers(familyId);
    int resolvedAssigneeId;
    if (task.assignee?.id != null) {
      final parsed = int.tryParse(task.assignee!.id);
      if (parsed != null && members.any((m) => m.appUserId == parsed)) {
        resolvedAssigneeId = parsed;
      } else {
        resolvedAssigneeId = members.isNotEmpty ? members.first.appUserId : 1;
      }
    } else {
      resolvedAssigneeId = members.isNotEmpty ? members.first.appUserId : 1;
    }

    final isDone = task.isDone;
    final isPersonal = task.scope == TaskScope.personal;

    final existing = await _client.familyTask.getById(
      protocol.UuidValue.fromString(task.id),
    );

    var description = existing.description ?? '';
    description = applyDescriptionTag(description, _personalTag, isPersonal);
    description = applyDescriptionTag(description, _donePrefix, isDone);

    final updated = protocol.FamilyTask(
      id: protocol.UuidValue.fromString(task.id),
      familyGroupId: familyId,
      name: task.title,
      description: description,
      items: existing.items,
      assignedToId: resolvedAssigneeId,
      createById: existing.createById,
      dueDate: task.dueDate,
      scheduledNotifyInstanceId: existing.scheduledNotifyInstanceId,
    );

    final result = await _client.familyTask.update(updated);
    return _mapTask(result);
  }

  @override
  Future<void> deleteTask(String taskId) async {
    await _client.familyTask.delete(protocol.UuidValue.fromString(taskId));
  }

  @override
  Future<TaskItem> setTaskDone(String taskId, bool isDone) async {
    final task = await _client.familyTask.getById(
      protocol.UuidValue.fromString(taskId),
    );

    final description = applyDescriptionTag(
      task.description ?? '',
      _donePrefix,
      isDone,
    );

    final updated = task.copyWith(description: description);
    final result = await _client.familyTask.update(updated);
    return _mapTask(result);
  }

  /// Ánh xạ bản ghi Serverpod [protocol.FamilyTask] sang domain [TaskItem].
  TaskItem mapProtocolTask(protocol.FamilyTask task) => _mapTask(task);

  TaskItem _mapTask(protocol.FamilyTask task) {
    final description = task.description ?? '';
    final isDone = description.contains(_donePrefix);
    final isPersonal = description.contains(_personalTag);
    final title = task.name ?? 'Công việc';

    TaskAssignee? assignee;
    if (task.assignedToId > 0) {
      final name = _resolveMemberName(
        displayName: task.assignedToName,
        appUserId: task.assignedToId,
      );
      assignee = TaskAssignee(
        id: task.assignedToId.toString(),
        name: name,
        avatarText: _initials(name),
      );
    }

    return TaskItem(
      id: task.id!.uuid,
      title: title,
      scope: isPersonal ? TaskScope.personal : TaskScope.family,
      isDone: isDone,
      dueDate: task.dueDate,
      assignee: assignee,
    );
  }

  String _resolveMemberName({
    String? displayName,
    String? userName,
    required int appUserId,
  }) {
    final trimmed = displayName?.trim();
    if (trimmed != null && trimmed.isNotEmpty) return trimmed;
    final trimmedUser = userName?.trim();
    if (trimmedUser != null && trimmedUser.isNotEmpty) return trimmedUser;
    return 'Thành viên #$appUserId';
  }

  String _initials(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'TV';
    if (parts.length == 1) {
      final single = parts.first;
      return (single.length >= 2 ? single.substring(0, 2) : single)
          .toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}
