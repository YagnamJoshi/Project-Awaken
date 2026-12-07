import 'dart:convert';

import 'package:drift/drift.dart';

import '../database/awaken_database.dart';
import '../sync/change_event.dart';
import 'date_utils.dart';

class ScheduleProjection {
  static Future<void> apply(AwakenDatabase db, ChangeEvent event) async {
    if (event.moduleId == 'planner' && event.entityType == 'task') {
      await _task(db, event);
    }

    if (event.moduleId == 'calendar' && event.entityType == 'calendar') {
      await _calendar(db, event);
    }

    if (event.moduleId == 'calendar' && event.entityType == 'event') {
      await _event(db, event);
    }
  }

  static String _title(Object? value) {
    if (value is! String || value.trim().isEmpty || value.length > 200) {
      throw const FormatException('Invalid title');
    }

    return value.trim();
  }

  static String? _date(Object? value) {
    if (value == null) return null;

    final text = value as String;
    ScheduleDates.decode(text);

    return text;
  }

  static Future<void> _task(AwakenDatabase db, ChangeEvent event) async {
    final data = event.payload;

    final priority = data['priority'] as String;
    final status = data['status'] as String;
    final recurrence = data['recurrence'] as String;

    if (!ScheduleOptions.priorities.contains(priority) ||
        !ScheduleOptions.statuses.contains(status) ||
        !ScheduleOptions.recurrence.contains(recurrence)) {
      throw const FormatException('Invalid task options');
    }

    final estimated = data['estimatedMinutes'] as int;
    final actual = data['actualMinutes'] as int;

    if (estimated < 0 || actual < 0) {
      throw const FormatException('Invalid task duration');
    }

    final checklist = data['checklist'] as List;

    for (final item in checklist) {
      if (item is! Map || item['title'] is! String || item['done'] is! bool) {
        throw const FormatException('Invalid checklist');
      }
    }

    final tags = List<String>.from(data['tags'] as List);

    await db
        .into(db.plannerTasks)
        .insertOnConflictUpdate(
          PlannerTasksCompanion.insert(
            id: event.recordId,
            title: _title(data['title']),
            notes: Value(data['notes'] as String),
            category: Value(data['category'] as String),
            priority: Value(priority),
            status: Value(status),
            dueDate: Value(_date(data['dueDate'])),
            scheduledDate: Value(_date(data['scheduledDate'])),
            estimatedMinutes: Value(estimated),
            actualMinutes: Value(actual),
            checklistJson: Value(jsonEncode(checklist)),
            tagsJson: Value(jsonEncode(tags)),
            recurrence: Value(recurrence),
            createdAtUtc: data['createdAtUtc'] as int,
            updatedAtUtc: event.createdAtUtc,
            completedAtUtc: Value(data['completedAtUtc'] as int?),
            revisionId: event.eventId,
            deleted: Value(event.deleted),
          ),
        );
  }

  static Future<void> _calendar(AwakenDatabase db, ChangeEvent event) async {
    final data = event.payload;

    await db
        .into(db.personalCalendars)
        .insertOnConflictUpdate(
          PersonalCalendarsCompanion.insert(
            id: event.recordId,
            name: _title(data['name']),
            color: data['color'] as int,
            revisionId: event.eventId,
            deleted: Value(event.deleted),
          ),
        );
  }

  static Future<void> _event(AwakenDatabase db, ChangeEvent event) async {
    final data = event.payload;

    final start = data['startUtc'] as int;
    final end = data['endUtc'] as int;
    final allDay = data['allDay'] as bool;
    final recurrence = data['recurrence'] as String;

    final startDate = _date(data['startDate']);
    final endDate = _date(data['endDate']);

    if (end <= start || !ScheduleOptions.recurrence.contains(recurrence)) {
      throw const FormatException('Invalid event schedule');
    }

    if (allDay &&
        (startDate == null ||
            endDate == null ||
            endDate.compareTo(startDate) < 0)) {
      throw const FormatException('Invalid all-day event');
    }

    await db
        .into(db.calendarEvents)
        .insertOnConflictUpdate(
          CalendarEventsCompanion.insert(
            id: event.recordId,
            calendarId: data['calendarId'] as String,
            title: _title(data['title']),
            description: Value(data['description'] as String),
            location: Value(data['location'] as String),
            allDay: Value(allDay),
            startUtc: start,
            endUtc: end,
            startDate: Value(startDate),
            endDate: Value(endDate),
            recurrence: Value(recurrence),
            createdAtUtc: data['createdAtUtc'] as int,
            updatedAtUtc: event.createdAtUtc,
            revisionId: event.eventId,
            deleted: Value(event.deleted),
          ),
        );
  }
}
