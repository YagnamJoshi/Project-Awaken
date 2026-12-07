import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuid/uuid.dart';

import 'package:project_awaken/core/backup/backup_service.dart';
import 'package:project_awaken/core/database/awaken_database.dart';
import 'package:project_awaken/core/security/encryption_service.dart';
import 'package:project_awaken/core/sync/change_journal.dart';

void main() {
  const password = 'awaken-test-password-2026';

  late EncryptionService encryption;

  setUp(() {
    encryption = EncryptionService();
  });

  test(
    'Encrypted data round trips correctly',
    () async {
      final original = utf8.encode('Private AWAKEN synthetic test data');

      final encrypted = await encryption.encrypt(original, password);

      final restored = await encryption.decrypt(encrypted, password);

      expect(restored, original);
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );

  test(
    'Incorrect passwords are rejected',
    () async {
      final encrypted = await encryption.encrypt(
        utf8.encode('Private test content'),
        password,
      );

      await expectLater(
        encryption.decrypt(encrypted, 'incorrect-password-123'),
        throwsA(isA<Exception>()),
      );
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );

  test(
    'Modified ciphertext fails authentication',
    () async {
      final encrypted = await encryption.encrypt(
        utf8.encode('Private test content'),
        password,
      );

      final envelope =
          jsonDecode(utf8.decode(encrypted)) as Map<String, dynamic>;

      final ciphertext = base64Decode(envelope['ciphertext'] as String);

      ciphertext[0] ^= 1;

      envelope['ciphertext'] = base64Encode(ciphertext);

      final modified = Uint8List.fromList(utf8.encode(jsonEncode(envelope)));

      await expectLater(
        encryption.decrypt(modified, password),
        throwsA(isA<Exception>()),
      );
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );

  test(
    'Journal backup restores without duplicates',
    () async {
      final source = AwakenDatabase.forTesting(NativeDatabase.memory());

      final destination = AwakenDatabase.forTesting(NativeDatabase.memory());

      addTearDown(source.close);
      addTearDown(destination.close);

      final sourceJournal = ChangeJournal(source);

      final destinationJournal = ChangeJournal(destination);

      final sourceBackup = BackupService(sourceJournal, encryption);

      final destinationBackup = BackupService(destinationJournal, encryption);

      final recordId = const Uuid().v4();

      await sourceJournal.commit(
        deviceId: const Uuid().v4(),
        moduleId: 'test_module',
        entityType: 'test_record',
        recordId: recordId,
        payload: {'name': 'Historical example'},
        expectedHeads: [],
      );

      final bytes = await sourceBackup.createBackup(password);

      final preview = await destinationBackup.inspectBackup(bytes, password);

      expect(preview.recordCount, 1);
      expect(preview.revisionCount, 1);

      expect(await destinationBackup.restore(preview), 1);

      expect(await destinationBackup.restore(preview), 0);

      final restored = await destinationJournal.currentRevisions(
        moduleId: 'test_module',
        entityType: 'test_record',
        recordId: recordId,
      );

      expect(restored.length, 1);

      expect(restored.single.payload['name'], 'Historical example');
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );
}
