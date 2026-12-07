import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuid/uuid.dart';
import 'package:project_awaken/core/database/awaken_database.dart';
import 'package:project_awaken/core/sync/change_journal.dart';

void main() {
  test('Academic profile replay and tombstone', () async {
    final db = AwakenDatabase.forTesting(NativeDatabase.memory());
    final target = AwakenDatabase.forTesting(NativeDatabase.memory());
    try {
      final journal = ChangeJournal(db);
      final id = const Uuid().v4();
      final device = const Uuid().v4();
      final payload = {
        'title': 'Test college',
        'program': 'Engineering',
        'notes': '',
        'createdAtUtc': 1,
      };
      final first = await journal.commit(
        deviceId: device,
        moduleId: 'academics',
        entityType: 'profile',
        recordId: id,
        expectedHeads: [],
        payload: payload,
      );
      expect(
        (await db.select(db.academicProfiles).get()).single.title,
        'Test college',
      );
      await journal.commit(
        deviceId: device,
        moduleId: 'academics',
        entityType: 'profile',
        recordId: id,
        expectedHeads: [first.eventId],
        payload: payload,
        deleted: true,
      );
      final receiver = ChangeJournal(target);
      final events = await journal.snapshot();
      expect(await receiver.importChanges(events), 2);
      expect(await receiver.importChanges(events), 0);
      expect(
        (await target.select(target.academicProfiles).get()).single.deleted,
        isTrue,
      );
    } finally {
      await db.close();
      await target.close();
    }
  });
}
