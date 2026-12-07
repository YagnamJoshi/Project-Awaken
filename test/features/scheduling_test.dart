import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuid/uuid.dart';

import 'package:project_awaken/core/database/awaken_database.dart';
import 'package:project_awaken/core/scheduling/date_utils.dart';
import 'package:project_awaken/core/security/device_identity.dart';
import 'package:project_awaken/core/sync/change_journal.dart';

import 'package:project_awaken/features/planner/planner_repository.dart';
import 'package:project_awaken/features/calendar/calendar_repository.dart';

class TestIdentityService extends DeviceIdentityService {
  final identity = DeviceIdentity(id: const Uuid().v4(), platform: 'test');

  @override
  Future<DeviceIdentity> getIdentity() async {
    return identity;
  }
}

void main() {
  late AwakenDatabase database;
  late ChangeJournal journal;
  late PlannerRepository planner;
  late CalendarRepository calendar;

  setUp(() {
    database = AwakenDatabase.forTesting(NativeDatabase.memory());

    journal = ChangeJournal(database);

    final identity = TestIdentityService();

    planner = PlannerRepository(database, journal, identity);

    calendar = CalendarRepository(database, journal, identity);
  });

  tearDown(() async {
    await database.close();
  });

  test('Task is persisted and journaled', () async {
    await planner.save(
      const TaskDraft(
        title: 'Study operating systems',
        priority: 'high',
        category: 'Academics',
        estimatedMinutes: 60,
        dueDate: '2026-12-15',
      ),
    );

    final tasks = await planner.watchTasks().first;

    expect(tasks.length, 1);

    expect(tasks.single.title, 'Study operating systems');

    final revisions = await journal.snapshot();

    expect(revisions.length, 1);
    expect(revisions.single.moduleId, 'planner');
    expect(revisions.single.recordId, tasks.single.id);
  });

  test('Task editing creates a second revision', () async {
    await planner.save(const TaskDraft(title: 'Original'));

    final original = (await planner.watchTasks().first).single;

    await planner.save(const TaskDraft(title: 'Updated'), existing: original);

    final updated = (await planner.watchTasks().first).single;

    expect(updated.id, original.id);
    expect(updated.title, 'Updated');
    expect((await journal.snapshot()).length, 2);
  });

  test('Completing a task updates its status', () async {
    await planner.save(const TaskDraft(title: 'Complete assignment'));

    final task = (await planner.watchTasks().first).single;

    await planner.changeStatus(task, 'done');

    final updated = (await planner.watchTasks().first).single;

    expect(updated.status, 'done');
    expect(updated.completedAtUtc, isNotNull);
  });

  test('Recurring task creates its next occurrence', () async {
    await planner.save(
      const TaskDraft(
        title: 'Weekly review',
        dueDate: '2026-12-07',
        recurrence: 'weekly',
      ),
    );

    final task = (await planner.watchTasks().first).single;

    await planner.changeStatus(task, 'done');

    final tasks = await planner.watchTasks().first;

    expect(tasks.length, 2);

    final next = tasks.singleWhere((item) => item.status == 'todo');

    expect(next.dueDate, '2026-12-14');

    final original = tasks.singleWhere((item) => item.status == 'done');

    expect(original.id, task.id);

    await expectLater(planner.changeStatus(original, 'todo'), throwsStateError);
  });

  test('Deleting task preserves journal tombstone', () async {
    await planner.save(const TaskDraft(title: 'Temporary task'));

    final task = (await planner.watchTasks().first).single;

    await planner.remove(task);

    expect(await planner.watchTasks().first, isEmpty);

    final revisions = await journal.snapshot();

    expect(revisions.last.deleted, true);
  });

  test('Task journal restores a specialized table', () async {
    await planner.save(const TaskDraft(title: 'Recoverable task'));

    final target = AwakenDatabase.forTesting(NativeDatabase.memory());

    addTearDown(target.close);

    final targetJournal = ChangeJournal(target);

    final changes = await journal.snapshot();

    expect(await targetJournal.importChanges(changes), 1);

    final tasks = await target.select(target.plannerTasks).get();

    expect(tasks.length, 1);
    expect(tasks.single.title, 'Recoverable task');

    expect(await targetJournal.importChanges(changes), 0);
  });

  test('Calendar and event persist correctly', () async {
    final calendarId = await calendar.saveCalendar(
      name: 'College',
      color: 0xFF2563EB,
    );

    await calendar.saveEvent(
      EventDraft(
        calendarId: calendarId,
        title: 'Examination',
        start: DateTime(2026, 12, 15, 9),
        end: DateTime(2026, 12, 15, 12),
      ),
    );

    final events = await calendar.watchEvents().first;

    expect(events.length, 1);
    expect(events.single.title, 'Examination');

    expect((await journal.snapshot()).length, 2);
  });

  test('Weekly calendar recurrence is expanded', () async {
    final calendarId = await calendar.saveCalendar(
      name: 'Personal',
      color: 0xFF16A34A,
    );

    await calendar.saveEvent(
      EventDraft(
        calendarId: calendarId,
        title: 'Weekly planning',
        start: DateTime(2026, 12, 7, 9),
        end: DateTime(2026, 12, 7, 10),
        recurrence: 'weekly',
      ),
    );

    final events = await calendar.watchEvents().first;

    final occurrences = CalendarOccurrences.inRange(
      events,
      DateTime(2026, 12, 7),
      DateTime(2026, 12, 28),
    );

    expect(occurrences.map((item) => ScheduleDates.encode(item.start)), [
      '2026-12-07',
      '2026-12-14',
      '2026-12-21',
    ]);
  });

  test('All-day events preserve date-only values', () async {
    final calendarId = await calendar.saveCalendar(
      name: 'Personal',
      color: 0xFF9333EA,
    );

    await calendar.saveEvent(
      EventDraft(
        calendarId: calendarId,
        title: 'Holiday',
        start: DateTime(2026, 12, 25),
        end: DateTime(2026, 12, 25),
        allDay: true,
      ),
    );

    final events = await calendar.watchEvents().first;

    expect(events.single.startDate, '2026-12-25');
    expect(events.single.endDate, '2026-12-25');

    final occurrences = CalendarOccurrences.inRange(
      events,
      DateTime(2026, 12, 25),
      DateTime(2026, 12, 26),
    );

    expect(occurrences.length, 1);
  });

  test('Invalid event interval is rejected', () async {
    final calendarId = await calendar.saveCalendar(
      name: 'Personal',
      color: 0xFF2563EB,
    );

    await expectLater(
      calendar.saveEvent(
        EventDraft(
          calendarId: calendarId,
          title: 'Invalid event',
          start: DateTime(2026, 12, 7, 12),
          end: DateTime(2026, 12, 7, 9),
        ),
      ),
      throwsArgumentError,
    );

    expect(await calendar.watchEvents().first, isEmpty);
  });

  test('Monthly recurrence handles February', () {
    final next = ScheduleDates.nextOccurrence(DateTime(2027, 1, 31), 'monthly');

    expect(ScheduleDates.encode(next!), '2027-02-28');
  });

  test('Weekday recurrence skips weekends', () {
    final next = ScheduleDates.nextOccurrence(
      DateTime(2026, 12, 4),
      'weekdays',
    );

    expect(ScheduleDates.encode(next!), '2026-12-07');
  });

  test('Calendar journal restores related records', () async {
    final calendarId = await calendar.saveCalendar(
      name: 'College',
      color: 0xFF2563EB,
    );

    await calendar.saveEvent(
      EventDraft(
        calendarId: calendarId,
        title: 'Recovered examination',
        start: DateTime(2026, 12, 17, 9),
        end: DateTime(2026, 12, 17, 12),
      ),
    );

    final target = AwakenDatabase.forTesting(NativeDatabase.memory());

    addTearDown(target.close);

    final targetJournal = ChangeJournal(target);

    await targetJournal.importChanges(await journal.snapshot());

    final calendars = await target.select(target.personalCalendars).get();

    final events = await target.select(target.calendarEvents).get();

    expect(calendars.length, 1);
    expect(events.length, 1);
    expect(events.single.calendarId, calendars.single.id);
  });
}
