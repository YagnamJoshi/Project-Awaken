import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../core/database/awaken_database.dart';
import '../../core/database/data_providers.dart';
import '../../core/scheduling/date_utils.dart';
import '../../core/security/device_identity.dart';
import '../../core/sync/change_journal.dart';

class EventDraft {
  const EventDraft({
    required this.calendarId,
    required this.title,
    required this.start,
    required this.end,
    this.description = '',
    this.location = '',
    this.allDay = false,
    this.recurrence = 'none',
  });

  final String calendarId;
  final String title;
  final DateTime start;
  final DateTime end;
  final String description;
  final String location;
  final bool allDay;
  final String recurrence;

  factory EventDraft.fromEvent(CalendarEvent event) {
    return EventDraft(
      calendarId: event.calendarId,
      title: event.title,
      description: event.description,
      location: event.location,
      allDay: event.allDay,
      start: event.allDay
          ? ScheduleDates.decode(event.startDate!)
          : DateTime.fromMillisecondsSinceEpoch(
              event.startUtc,
              isUtc: true,
            ).toLocal(),
      end: event.allDay
          ? ScheduleDates.decode(event.endDate!)
          : DateTime.fromMillisecondsSinceEpoch(
              event.endUtc,
              isUtc: true,
            ).toLocal(),
      recurrence: event.recurrence,
    );
  }

  Map<String, dynamic> payload(int createdAtUtc) {
    final startValue = allDay ? ScheduleDates.dayOnly(start) : start;

    final endValue = allDay
        ? ScheduleDates.addDays(ScheduleDates.dayOnly(end), 1)
        : end;

    if (!endValue.isAfter(startValue)) {
      throw ArgumentError('The event must end after it starts');
    }

    return {
      'calendarId': calendarId,
      'title': title.trim(),
      'description': description,
      'location': location,
      'allDay': allDay,
      'startUtc': startValue.toUtc().millisecondsSinceEpoch,
      'endUtc': endValue.toUtc().millisecondsSinceEpoch,
      'startDate': allDay ? ScheduleDates.encode(start) : null,
      'endDate': allDay ? ScheduleDates.encode(end) : null,
      'recurrence': recurrence,
      'createdAtUtc': createdAtUtc,
    };
  }
}

class CalendarRepository {
  CalendarRepository(this.database, this.journal, this.identityService);

  final AwakenDatabase database;
  final ChangeJournal journal;
  final DeviceIdentityService identityService;

  Stream<List<PersonalCalendar>> watchCalendars() {
    final query = database.select(database.personalCalendars)
      ..where((t) => t.deleted.equals(false))
      ..orderBy([(t) => OrderingTerm.asc(t.name)]);

    return query.watch();
  }

  Stream<List<CalendarEvent>> watchEvents() {
    final query = database.select(database.calendarEvents)
      ..where((t) => t.deleted.equals(false))
      ..orderBy([(t) => OrderingTerm.asc(t.startUtc)]);

    return query.watch();
  }

  Future<String> saveCalendar({
    required String name,
    required int color,
    PersonalCalendar? existing,
  }) async {
    final device = await identityService.getIdentity();

    final id = existing?.id ?? const Uuid().v4();

    await journal.commit(
      deviceId: device.id,
      moduleId: 'calendar',
      entityType: 'calendar',
      recordId: id,
      expectedHeads: existing == null ? [] : [existing.revisionId],
      payload: {'name': name, 'color': color},
    );

    return id;
  }

  Future<void> saveEvent(EventDraft draft, {CalendarEvent? existing}) async {
    final device = await identityService.getIdentity();

    await database.transaction(() async {
      final calendar =
          await (database.select(database.personalCalendars)..where(
                (t) => t.id.equals(draft.calendarId) & t.deleted.equals(false),
              ))
              .getSingleOrNull();

      if (calendar == null) {
        throw StateError('Calendar does not exist');
      }

      await journal.commit(
        deviceId: device.id,
        moduleId: 'calendar',
        entityType: 'event',
        recordId: existing?.id ?? const Uuid().v4(),
        expectedHeads: existing == null ? [] : [existing.revisionId],
        payload: draft.payload(
          existing?.createdAtUtc ??
              DateTime.now().toUtc().millisecondsSinceEpoch,
        ),
      );
    });
  }

  Future<void> removeEvent(CalendarEvent event) async {
    final device = await identityService.getIdentity();

    await journal.commit(
      deviceId: device.id,
      moduleId: 'calendar',
      entityType: 'event',
      recordId: event.id,
      expectedHeads: [event.revisionId],
      deleted: true,
      payload: EventDraft.fromEvent(event).payload(event.createdAtUtc),
    );
  }
}

class EventOccurrence {
  const EventOccurrence({
    required this.event,
    required this.start,
    required this.end,
  });

  final CalendarEvent event;
  final DateTime start;
  final DateTime end;
}

abstract final class CalendarOccurrences {
  static List<EventOccurrence> inRange(
    List<CalendarEvent> events,
    DateTime rangeStart,
    DateTime rangeEnd,
  ) {
    final result = <EventOccurrence>[];

    for (final event in events) {
      final draft = EventDraft.fromEvent(event);

      var start = draft.start;

      final duration = draft.end.difference(draft.start);

      final daySpan =
          DateTime.utc(draft.end.year, draft.end.month, draft.end.day)
              .difference(
                DateTime.utc(
                  draft.start.year,
                  draft.start.month,
                  draft.start.day,
                ),
              )
              .inDays;

      var iterations = 0;

      while (start.isBefore(rangeEnd)) {
        if (++iterations > 120000) {
          throw StateError('Event recurrence exceeds supported range');
        }

        final end = event.allDay
            ? ScheduleDates.addDays(start, daySpan + 1)
            : start.add(duration);

        if (end.isAfter(rangeStart)) {
          result.add(EventOccurrence(event: event, start: start, end: end));
        }

        final next = ScheduleDates.nextOccurrence(start, event.recurrence);

        if (next == null) break;

        start = next;
      }
    }

    result.sort((a, b) => a.start.compareTo(b.start));

    return result;
  }
}

final calendarRepositoryProvider = Provider<CalendarRepository>((ref) {
  return CalendarRepository(
    ref.watch(databaseProvider),
    ref.watch(journalProvider),
    ref.watch(deviceIdentityServiceProvider),
  );
});

final personalCalendarsProvider = StreamProvider<List<PersonalCalendar>>((ref) {
  return ref.watch(calendarRepositoryProvider).watchCalendars();
});

final calendarEventsProvider = StreamProvider<List<CalendarEvent>>((ref) {
  return ref.watch(calendarRepositoryProvider).watchEvents();
});
