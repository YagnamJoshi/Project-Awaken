import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../core/database/awaken_database.dart';
import '../../core/database/data_providers.dart';
import '../../core/scheduling/date_utils.dart';
import '../../core/security/device_identity.dart';
import '../../core/sync/change_journal.dart';

class TaskChecklistItem {
  const TaskChecklistItem({required this.title, this.done = false});

  final String title;
  final bool done;

  Map<String, dynamic> toJson() => {'title': title, 'done': done};

  factory TaskChecklistItem.fromJson(Map<String, dynamic> json) {
    return TaskChecklistItem(
      title: json['title'] as String,
      done: json['done'] as bool,
    );
  }
}

class TaskDraft {
  const TaskDraft({
    required this.title,
    this.notes = '',
    this.category = 'General',
    this.priority = 'normal',
    this.dueDate,
    this.scheduledDate,
    this.estimatedMinutes = 0,
    this.actualMinutes = 0,
    this.tags = const [],
    this.checklist = const [],
    this.recurrence = 'none',
  });

  final String title;
  final String notes;
  final String category;
  final String priority;
  final String? dueDate;
  final String? scheduledDate;
  final int estimatedMinutes;
  final int actualMinutes;
  final List<String> tags;
  final List<TaskChecklistItem> checklist;
  final String recurrence;

  factory TaskDraft.fromTask(PlannerTask task) {
    return TaskDraft(
      title: task.title,
      notes: task.notes,
      category: task.category,
      priority: task.priority,
      dueDate: task.dueDate,
      scheduledDate: task.scheduledDate,
      estimatedMinutes: task.estimatedMinutes,
      actualMinutes: task.actualMinutes,
      tags: List<String>.from(jsonDecode(task.tagsJson) as List),
      checklist: (jsonDecode(task.checklistJson) as List)
          .map(
            (item) => TaskChecklistItem.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      recurrence: task.recurrence,
    );
  }

  Map<String, dynamic> payload({
    required int createdAtUtc,
    required String status,
    int? completedAtUtc,
  }) {
    return {
      'title': title.trim(),
      'notes': notes,
      'category': category.trim().isEmpty ? 'General' : category.trim(),
      'priority': priority,
      'status': status,
      'dueDate': dueDate,
      'scheduledDate': scheduledDate,
      'estimatedMinutes': estimatedMinutes,
      'actualMinutes': actualMinutes,
      'tags': tags,
      'checklist': checklist.map((item) => item.toJson()).toList(),
      'recurrence': recurrence,
      'createdAtUtc': createdAtUtc,
      'completedAtUtc': completedAtUtc,
    };
  }
}

class PlannerRepository {
  PlannerRepository(this.database, this.journal, this.identityService);

  final AwakenDatabase database;
  final ChangeJournal journal;
  final DeviceIdentityService identityService;

  Stream<List<PlannerTask>> watchTasks() {
    final query = database.select(database.plannerTasks)
      ..where((t) => t.deleted.equals(false))
      ..orderBy([(t) => OrderingTerm.desc(t.createdAtUtc)]);

    return query.watch();
  }

  Future<void> save(TaskDraft draft, {PlannerTask? existing}) async {
    if (draft.title.trim().isEmpty) {
      throw ArgumentError('A task title is required');
    }

    if (draft.recurrence != 'none' &&
        draft.dueDate == null &&
        draft.scheduledDate == null) {
      throw ArgumentError('Recurring tasks require a due or scheduled date');
    }

    final device = await identityService.getIdentity();

    await journal.commit(
      deviceId: device.id,
      moduleId: 'planner',
      entityType: 'task',
      recordId: existing?.id ?? const Uuid().v4(),
      expectedHeads: existing == null ? [] : [existing.revisionId],
      payload: draft.payload(
        createdAtUtc:
            existing?.createdAtUtc ??
            DateTime.now().toUtc().millisecondsSinceEpoch,
        status: existing?.status ?? 'todo',
        completedAtUtc: existing?.completedAtUtc,
      ),
    );
  }

  Future<void> changeStatus(PlannerTask task, String status) async {
    if (!ScheduleOptions.statuses.contains(status)) {
      throw ArgumentError('Invalid task status');
    }

    if (task.status == status) return;

    if (task.recurrence != 'none' &&
        task.completedAtUtc != null &&
        status != 'archived') {
      throw StateError('A completed recurring occurrence cannot be reopened');
    }

    final device = await identityService.getIdentity();

    await database.transaction(() async {
      final draft = TaskDraft.fromTask(task);

      final completed = status == 'done'
          ? DateTime.now().toUtc().millisecondsSinceEpoch
          : status == 'archived'
          ? task.completedAtUtc
          : null;

      await journal.commit(
        deviceId: device.id,
        moduleId: 'planner',
        entityType: 'task',
        recordId: task.id,
        expectedHeads: [task.revisionId],
        payload: draft.payload(
          createdAtUtc: task.createdAtUtc,
          status: status,
          completedAtUtc: completed,
        ),
      );

      if (status == 'done' && task.recurrence != 'none') {
        final anchor = task.dueDate ?? task.scheduledDate;

        if (anchor == null) {
          throw StateError('Recurring task has no schedule');
        }

        final previous = ScheduleDates.decode(anchor);

        final next = ScheduleDates.nextOccurrence(previous, task.recurrence)!;

        final delta = DateTime.utc(next.year, next.month, next.day)
            .difference(
              DateTime.utc(previous.year, previous.month, previous.day),
            )
            .inDays;

        String? shift(String? value) {
          if (value == null) return null;

          return ScheduleDates.encode(
            ScheduleDates.addDays(ScheduleDates.decode(value), delta),
          );
        }

        final successor = TaskDraft(
          title: draft.title,
          notes: draft.notes,
          category: draft.category,
          priority: draft.priority,
          dueDate: shift(draft.dueDate),
          scheduledDate: shift(draft.scheduledDate),
          estimatedMinutes: draft.estimatedMinutes,
          tags: draft.tags,
          checklist: draft.checklist
              .map((item) => TaskChecklistItem(title: item.title))
              .toList(),
          recurrence: draft.recurrence,
        );

        await save(successor);
      }
    });
  }

  Future<void> remove(PlannerTask task) async {
    final device = await identityService.getIdentity();

    await journal.commit(
      deviceId: device.id,
      moduleId: 'planner',
      entityType: 'task',
      recordId: task.id,
      expectedHeads: [task.revisionId],
      deleted: true,
      payload: TaskDraft.fromTask(task).payload(
        createdAtUtc: task.createdAtUtc,
        status: task.status,
        completedAtUtc: task.completedAtUtc,
      ),
    );
  }

  Future<void> duplicate(PlannerTask task) {
    final draft = TaskDraft.fromTask(task);

    return save(
      TaskDraft(
        title: '${draft.title} (copy)',
        notes: draft.notes,
        category: draft.category,
        priority: draft.priority,
        dueDate: draft.dueDate,
        scheduledDate: draft.scheduledDate,
        estimatedMinutes: draft.estimatedMinutes,
        tags: draft.tags,
        recurrence: draft.recurrence,
        checklist: draft.checklist
            .map((item) => TaskChecklistItem(title: item.title))
            .toList(),
      ),
    );
  }
}

final plannerRepositoryProvider = Provider<PlannerRepository>((ref) {
  return PlannerRepository(
    ref.watch(databaseProvider),
    ref.watch(journalProvider),
    ref.watch(deviceIdentityServiceProvider),
  );
});

final plannerTasksProvider = StreamProvider<List<PlannerTask>>((ref) {
  return ref.watch(plannerRepositoryProvider).watchTasks();
});
