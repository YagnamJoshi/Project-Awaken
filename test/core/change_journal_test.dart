import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuid/uuid.dart';

import 'package:project_awaken/core/database/awaken_database.dart';
import 'package:project_awaken/core/sync/change_journal.dart';

void main() {
  late AwakenDatabase databaseA;
  late AwakenDatabase databaseB;

  late ChangeJournal journalA;
  late ChangeJournal journalB;

  late String deviceA;
  late String deviceB;
  late String recordId;

  setUp(() {
    databaseA = AwakenDatabase.forTesting(NativeDatabase.memory());

    databaseB = AwakenDatabase.forTesting(NativeDatabase.memory());

    journalA = ChangeJournal(databaseA);
    journalB = ChangeJournal(databaseB);

    deviceA = const Uuid().v4();
    deviceB = const Uuid().v4();
    recordId = const Uuid().v4();
  });

  tearDown(() async {
    await databaseA.close();
    await databaseB.close();
  });

  test('Database initializes with valid schema', () async {
    final diagnostics = await databaseA.diagnostics();

    expect(diagnostics['schemaVersion'], 1);
    expect(diagnostics['integrity'], 'ok');
    expect(diagnostics['journalEntries'], 0);
    expect(diagnostics['conflicts'], 0);
  });

  test('Local database settings persist', () async {
    await databaseA.writeSetting('example', 'value');

    expect(await databaseA.readSetting('example'), 'value');

    await databaseA.writeSetting('example', 'updated');

    expect(await databaseA.readSetting('example'), 'updated');
  });

  test('Local changes create revision history', () async {
    final first = await journalA.commit(
      deviceId: deviceA,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'Original'},
      expectedHeads: [],
    );

    final second = await journalA.commit(
      deviceId: deviceA,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'Edited'},
      expectedHeads: [first.eventId],
    );

    expect(second.parents, [first.eventId]);

    final current = await journalA.currentRevisions(
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
    );

    expect(current.length, 1);
    expect(current.single.payload['title'], 'Edited');

    expect((await journalA.snapshot()).length, 2);
  });

  test('Repeated imports do not create duplicates', () async {
    final event = await journalA.commit(
      deviceId: deviceA,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'Example'},
      expectedHeads: [],
    );

    expect(await journalB.applyRemote(event), true);
    expect(await journalB.applyRemote(event), false);

    expect((await journalB.snapshot()).length, 1);
  });

  test('Simultaneous edits preserve both revisions', () async {
    final original = await journalA.commit(
      deviceId: deviceA,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'Original'},
      expectedHeads: [],
    );

    await journalB.applyRemote(original);

    final editA = await journalA.commit(
      deviceId: deviceA,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'Windows edit'},
      expectedHeads: [original.eventId],
    );

    final editB = await journalB.commit(
      deviceId: deviceB,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'Android edit'},
      expectedHeads: [original.eventId],
    );

    await journalA.applyRemote(editB);
    await journalB.applyRemote(editA);

    final headsA = await journalA.heads(
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
    );

    final headsB = await journalB.heads(
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
    );

    expect(headsA.length, 2);
    expect(headsA.toSet(), headsB.toSet());

    final diagnostics = await databaseA.diagnostics();

    expect(diagnostics['conflicts'], 1);
  });

  test('Conflict resolution converges on both devices', () async {
    final original = await journalA.commit(
      deviceId: deviceA,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'Original'},
      expectedHeads: [],
    );

    await journalB.applyRemote(original);

    final left = await journalA.commit(
      deviceId: deviceA,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'Left'},
      expectedHeads: [original.eventId],
    );

    final right = await journalB.commit(
      deviceId: deviceB,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'Right'},
      expectedHeads: [original.eventId],
    );

    await journalA.applyRemote(right);
    await journalB.applyRemote(left);

    final resolution = await journalA.commit(
      deviceId: deviceA,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'Resolved'},
      expectedHeads: [left.eventId, right.eventId],
    );

    await journalB.applyRemote(resolution);

    final current = await journalB.currentRevisions(
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
    );

    expect(current.length, 1);
    expect(current.single.payload['title'], 'Resolved');

    expect((await databaseA.diagnostics())['conflicts'], 0);

    expect((await databaseB.diagnostics())['conflicts'], 0);
  });

  test('Deletion is preserved as a tombstone', () async {
    final original = await journalA.commit(
      deviceId: deviceA,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'Original'},
      expectedHeads: [],
    );

    final deletion = await journalA.commit(
      deviceId: deviceA,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {},
      expectedHeads: [original.eventId],
      deleted: true,
    );

    await journalB.importChanges([original, deletion]);

    final current = await journalB.currentRevisions(
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
    );

    expect(current.length, 1);
    expect(current.single.deleted, true);
    expect((await journalB.snapshot()).length, 2);
  });

  test('Stale local edits are rejected', () async {
    await journalA.commit(
      deviceId: deviceA,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'Saved'},
      expectedHeads: [],
    );

    await expectLater(
      journalA.commit(
        deviceId: deviceA,
        moduleId: 'test_module',
        entityType: 'test_record',
        recordId: recordId,
        payload: {'title': 'Stale edit'},
        expectedHeads: [],
      ),
      throwsStateError,
    );
  });

  test('Missing parent revisions are rejected', () async {
    final original = await journalA.commit(
      deviceId: deviceA,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'Original'},
      expectedHeads: [],
    );

    final edited = await journalA.commit(
      deviceId: deviceA,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'Edited'},
      expectedHeads: [original.eventId],
    );

    await expectLater(journalB.applyRemote(edited), throwsStateError);

    expect((await journalB.snapshot()).length, 0);
  });

  test('Failed imports roll back earlier changes', () async {
    final first = await journalA.commit(
      deviceId: deviceA,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'First'},
      expectedHeads: [],
    );

    final second = await journalA.commit(
      deviceId: deviceA,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'Second'},
      expectedHeads: [first.eventId],
    );

    final third = await journalA.commit(
      deviceId: deviceA,
      moduleId: 'test_module',
      entityType: 'test_record',
      recordId: recordId,
      payload: {'title': 'Third'},
      expectedHeads: [second.eventId],
    );

    // The second revision is deliberately omitted.
    await expectLater(journalB.importChanges([first, third]), throwsStateError);

    expect((await journalB.snapshot()).length, 0);
  });
}
