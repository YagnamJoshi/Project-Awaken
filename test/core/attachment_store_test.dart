import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:project_awaken/core/attachments/attachment_store.dart';
import 'package:project_awaken/core/database/awaken_database.dart';

void main() {
  late AwakenDatabase database;
  late Directory directory;
  late AttachmentStore store;

  setUp(() async {
    database = AwakenDatabase.forTesting(NativeDatabase.memory());

    directory = await Directory.systemTemp.createTemp(
      'awaken-attachment-test-',
    );

    store = AttachmentStore(database, root: directory);
  });

  tearDown(() async {
    await database.close();

    if (await directory.exists()) {
      await directory.delete(recursive: true);
    }
  });

  test('Attachments are stored and verified', () async {
    final bytes = Uint8List.fromList([1, 2, 3, 4, 5]);

    final hash = await store.storeBytes(bytes);

    expect(hash.length, 64);
    expect(await store.contains(hash), true);
    expect(await store.readVerified(hash), bytes);
  });

  test('Identical attachments are deduplicated', () async {
    final bytes = Uint8List.fromList([10, 20, 30]);

    final first = await store.storeBytes(bytes);
    final second = await store.storeBytes(bytes);

    expect(first, second);

    final records = await database.select(database.attachmentEntries).get();

    expect(records.length, 1);
  });

  test('Corrupted attachments fail integrity checks', () async {
    final hash = await store.storeBytes(Uint8List.fromList([1, 2, 3]));

    final file = await store.fileForHash(hash);

    await file.writeAsBytes([9, 8, 7]);

    await expectLater(store.readVerified(hash), throwsStateError);
  });

  test('Invalid file hashes are rejected', () async {
    await expectLater(
      store.fileForHash('../../invalid'),
      throwsFormatException,
    );
  });
}
