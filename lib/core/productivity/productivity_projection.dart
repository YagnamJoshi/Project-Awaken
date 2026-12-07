import 'package:drift/drift.dart';

import '../database/awaken_database.dart';
import '../sync/change_event.dart';
import '../scheduling/date_utils.dart';

abstract final class ProductivityProjection {
  static String text(
    Map<String, dynamic> data,
    String key, {
    bool required = false,
  }) {
    final value = data[key] as String? ?? '';

    if (required && value.trim().isEmpty) {
      throw FormatException('Missing $key');
    }

    return value.trim();
  }

  static double number(Map<String, dynamic> data, String key) {
    final value = (data[key] as num).toDouble();

    if (!value.isFinite || value < 0) {
      throw FormatException('Invalid $key');
    }

    return value;
  }

  static String date(Map<String, dynamic> data, String key) {
    final value = data[key] as String;
    ScheduleDates.decode(value);
    return value;
  }

  static String? optionalDate(Map<String, dynamic> data, String key) {
    if (data[key] == null) return null;
    return date(data, key);
  }

  static Future<void> apply(AwakenDatabase db, ChangeEvent event) async {
    final d = event.payload;
    final created = d['createdAtUtc'];

    if (!['habits', 'goals', 'focus'].contains(event.moduleId)) {
      return;
    }

    if (created is! int || created < 0) {
      throw const FormatException('Invalid creation timestamp');
    }

    final id = event.recordId;
    final revision = event.eventId;
    final updated = event.createdAtUtc;
    final deleted = Value(event.deleted);

    switch ('${event.moduleId}/${event.entityType}') {
      case 'habits/habit':
        final target = number(d, 'target');

        if (target <= 0) {
          throw const FormatException('Habit target must be positive');
        }

        await db
            .into(db.habitDefinitions)
            .insertOnConflictUpdate(
              HabitDefinitionsCompanion.insert(
                id: id,
                revisionId: revision,
                createdAtUtc: created,
                updatedAtUtc: updated,
                deleted: deleted,
                title: text(d, 'title', required: true),
                category: text(d, 'category'),
                trackingType: text(d, 'trackingType'),
                unit: text(d, 'unit'),
                target: target,
                frequency: text(d, 'frequency'),
                weekdaysJson: text(d, 'weekdaysJson'),
                weeklyTarget: d['weeklyTarget'] as int,
                startDate: date(d, 'startDate'),
                routine: text(d, 'routine'),
                color: d['color'] as int,
                goalId: Value(d['goalId'] as String?),
                archived: d['archived'] as bool,
              ),
            );

      case 'habits/log':
        await db
            .into(db.habitLogs)
            .insertOnConflictUpdate(
              HabitLogsCompanion.insert(
                id: id,
                revisionId: revision,
                createdAtUtc: created,
                updatedAtUtc: updated,
                deleted: deleted,
                habitId: text(d, 'habitId', required: true),
                date: date(d, 'date'),
                amount: number(d, 'amount'),
                status: text(d, 'status'),
                notes: text(d, 'notes'),
              ),
            );

      case 'goals/goal':
        final target = number(d, 'target');

        if (target <= 0) {
          throw const FormatException('Goal target must be positive');
        }

        final start = date(d, 'startDate');
        final end = optionalDate(d, 'endDate');

        if (end != null && end.compareTo(start) < 0) {
          throw const FormatException('Invalid goal date range');
        }

        await db
            .into(db.goalDefinitions)
            .insertOnConflictUpdate(
              GoalDefinitionsCompanion.insert(
                id: id,
                revisionId: revision,
                createdAtUtc: created,
                updatedAtUtc: updated,
                deleted: deleted,
                title: text(d, 'title', required: true),
                description: text(d, 'description'),
                category: text(d, 'category'),
                period: text(d, 'period'),
                trackingType: text(d, 'trackingType'),
                unit: text(d, 'unit'),
                target: target,
                startDate: start,
                endDate: Value(end),
                status: text(d, 'status'),
                linkedTaskId: Value(d['linkedTaskId'] as String?),
                previousGoalId: Value(d['previousGoalId'] as String?),
              ),
            );

      case 'goals/milestone':
        await db
            .into(db.goalMilestones)
            .insertOnConflictUpdate(
              GoalMilestonesCompanion.insert(
                id: id,
                revisionId: revision,
                createdAtUtc: created,
                updatedAtUtc: updated,
                deleted: deleted,
                goalId: text(d, 'goalId', required: true),
                title: text(d, 'title', required: true),
                dueDate: Value(optionalDate(d, 'dueDate')),
                completed: d['completed'] as bool,
              ),
            );

      case 'goals/progress':
        await db
            .into(db.goalProgressEntries)
            .insertOnConflictUpdate(
              GoalProgressEntriesCompanion.insert(
                id: id,
                revisionId: revision,
                createdAtUtc: created,
                updatedAtUtc: updated,
                deleted: deleted,
                goalId: text(d, 'goalId', required: true),
                date: date(d, 'date'),
                amount: number(d, 'amount'),
                entryType: text(d, 'entryType'),
                notes: text(d, 'notes'),
              ),
            );

      case 'focus/session':
        await db
            .into(db.focusSessions)
            .insertOnConflictUpdate(
              FocusSessionsCompanion.insert(
                id: id,
                revisionId: revision,
                createdAtUtc: created,
                updatedAtUtc: updated,
                deleted: deleted,
                title: text(d, 'title', required: true),
                category: text(d, 'category'),
                mode: text(d, 'mode'),
                status: text(d, 'status'),
                plannedSeconds: d['plannedSeconds'] as int,
                accumulatedSeconds: d['accumulatedSeconds'] as int,
                startedAtUtc: d['startedAtUtc'] as int,
                runningSinceUtc: Value(d['runningSinceUtc'] as int?),
                endedAtUtc: Value(d['endedAtUtc'] as int?),
                taskId: Value(d['taskId'] as String?),
                distractionsJson: text(d, 'distractionsJson'),
              ),
            );

      case 'focus/target':
        await db
            .into(db.focusTargets)
            .insertOnConflictUpdate(
              FocusTargetsCompanion.insert(
                id: id,
                revisionId: revision,
                createdAtUtc: created,
                updatedAtUtc: updated,
                deleted: deleted,
                period: text(d, 'period'),
                targetMinutes: d['targetMinutes'] as int,
              ),
            );

      default:
        throw const FormatException('Unsupported productivity record');
    }
  }
}
