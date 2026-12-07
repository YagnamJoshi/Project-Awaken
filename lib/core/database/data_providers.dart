import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../attachments/attachment_store.dart';
import '../backup/backup_service.dart';
import '../security/device_identity.dart';
import '../security/encryption_service.dart';
import '../sync/change_journal.dart';
import 'awaken_database.dart';

final databaseProvider = Provider<AwakenDatabase>((ref) {
  final database = AwakenDatabase();

  ref.onDispose(() {
    unawaited(database.close());
  });

  return database;
});

final deviceIdentityServiceProvider = Provider<DeviceIdentityService>((ref) {
  return DeviceIdentityService();
});

final deviceIdentityProvider = FutureProvider<DeviceIdentity>((ref) {
  return ref.watch(deviceIdentityServiceProvider).getIdentity();
});

final journalProvider = Provider<ChangeJournal>((ref) {
  return ChangeJournal(ref.watch(databaseProvider));
});

final attachmentStoreProvider = Provider<AttachmentStore>((ref) {
  return AttachmentStore(ref.watch(databaseProvider));
});

final encryptionProvider = Provider<EncryptionService>((ref) {
  return EncryptionService();
});

final backupServiceProvider = Provider<BackupService>((ref) {
  return BackupService(
    ref.watch(journalProvider),
    ref.watch(encryptionProvider),
  );
});

final databaseDiagnosticsProvider = FutureProvider<Map<String, Object?>>((ref) {
  return ref.watch(databaseProvider).diagnostics();
});
