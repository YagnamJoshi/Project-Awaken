import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuid/uuid.dart';
import 'package:project_awaken/core/database/awaken_database.dart';
import 'package:project_awaken/core/sync/change_journal.dart';
import 'package:project_awaken/core/professional/professional_rules.dart';

Map<String, dynamic> payload() => {
  'kind': 'DSA problem',
  'title': 'Two Sum',
  'status': 'Completed',
  'date': '2026-12-07',
  'category': 'Arrays',
  'link': '',
  'notes': '',
  'minutes': 20,
  'createdAtUtc': 1,
};
void main() {
  test(
    'Valid professional record',
    () => validateProfessional('career', payload()),
  );
  test(
    'Reject invalid dates',
    () => expect(
      () =>
          validateProfessional('career', {...payload(), 'date': '2026-02-30'}),
      throwsFormatException,
    ),
  );
  test(
    'Reject negative effort',
    () => expect(
      () => validateProfessional('career', {...payload(), 'minutes': -1}),
      throwsFormatException,
    ),
  );
  test(
    'Reject record in wrong module',
    () => expect(
      () => validateProfessional('research', payload()),
      throwsFormatException,
    ),
  );
  test(
    'Reject unsafe link',
    () => expect(
      () => validateProfessional('career', {
        ...payload(),
        'link': 'file:///test',
      }),
      throwsFormatException,
    ),
  );
  test('Journal projects and replays professional revisions', () async {
    final db = AwakenDatabase.forTesting(NativeDatabase.memory());
    final other = AwakenDatabase.forTesting(NativeDatabase.memory());
    try {
      final journal = ChangeJournal(db);
      final id = const Uuid().v4();
      final device = const Uuid().v4();
      final first = await journal.commit(
        deviceId: device,
        moduleId: 'career',
        entityType: 'professional_entry',
        recordId: id,
        expectedHeads: [],
        payload: payload(),
      );
      expect(
        (await db.select(db.professionalEntries).get()).single.title,
        'Two Sum',
      );
      await journal.commit(
        deviceId: device,
        moduleId: 'career',
        entityType: 'professional_entry',
        recordId: id,
        expectedHeads: [first.eventId],
        payload: {...payload(), 'minutes': 30},
      );
      final receiver = ChangeJournal(other);
      final changes = await journal.snapshot();
      expect(await receiver.importChanges(changes), 2);
      expect(await receiver.importChanges(changes), 0);
      expect(
        (await other.select(other.professionalEntries).get()).single.minutes,
        30,
      );
    } finally {
      await db.close();
      await other.close();
    }
  });
}
