import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuid/uuid.dart';

import 'package:project_awaken/core/database/awaken_database.dart';
import 'package:project_awaken/core/sync/change_journal.dart';

void main() {
  late AwakenDatabase database;
  late ChangeJournal journal;

  const uuid = Uuid();

  setUp(() {
    database = AwakenDatabase.forTesting(NativeDatabase.memory());

    journal = ChangeJournal(database);
  });

  tearDown(() async {
    await database.close();
  });

  Map<String, dynamic> habitPayload() {
    return {
      'title': 'Read books',
      'category': 'Personal',
      'trackingType': 'numeric',
      'unit': 'pages',
      'target': 20.0,
      'frequency': 'daily',
      'weekdaysJson': '[1,2,3,4,5,6,7]',
      'weeklyTarget': 3,
      'startDate': '2026-12-07',
      'routine': 'evening',
      'color': 0xFF10B981,
      'goalId': null,
      'archived': false,
      'createdAtUtc': 1000,
    };
  }

  test('Schema version is 3', () {
    expect(database.schemaVersion, 4);
  });

  test('Journal projects a habit into its table', () async {
    await journal.commit(
      deviceId: uuid.v4(),
      moduleId: 'habits',
      entityType: 'habit',
      recordId: uuid.v4(),
      expectedHeads: [],
      payload: habitPayload(),
    );

    final rows = await database.select(database.habitDefinitions).get();

    expect(rows.length, 1);
    expect(rows.single.title, 'Read books');
    expect(rows.single.target, 20);
  });

  test('Habit revision preserves record identity', () async {
    final id = uuid.v4();
    final device = uuid.v4();

    final first = await journal.commit(
      deviceId: device,
      moduleId: 'habits',
      entityType: 'habit',
      recordId: id,
      expectedHeads: [],
      payload: habitPayload(),
    );

    await journal.commit(
      deviceId: device,
      moduleId: 'habits',
      entityType: 'habit',
      recordId: id,
      expectedHeads: [first.eventId],
      payload: {...habitPayload(), 'archived': true},
    );

    final rows = await database.select(database.habitDefinitions).get();

    expect(rows.length, 1);
    expect(rows.single.id, id);
    expect(rows.single.archived, isTrue);
  });

  test('Journal reconstructs habits on another database', () async {
    await journal.commit(
      deviceId: uuid.v4(),
      moduleId: 'habits',
      entityType: 'habit',
      recordId: uuid.v4(),
      expectedHeads: [],
      payload: habitPayload(),
    );

    final target = AwakenDatabase.forTesting(NativeDatabase.memory());

    try {
      final receiver = ChangeJournal(target);
      final events = await journal.snapshot();

      await receiver.importChanges(events);

      final rows = await target.select(target.habitDefinitions).get();

      expect(rows.length, 1);
      expect(rows.single.title, 'Read books');

      expect(await receiver.importChanges(events), 0);
    } finally {
      await target.close();
    }
  });

  test('Invalid habit rolls back journal insertion', () async {
    await expectLater(
      journal.commit(
        deviceId: uuid.v4(),
        moduleId: 'habits',
        entityType: 'habit',
        recordId: uuid.v4(),
        expectedHeads: [],
        payload: {...habitPayload(), 'target': -1},
      ),
      throwsA(isA<FormatException>()),
    );

    expect(await journal.snapshot(), isEmpty);
  });
}
