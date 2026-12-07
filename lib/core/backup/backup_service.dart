import 'dart:convert';
import 'dart:typed_data';

import '../security/encryption_service.dart';
import '../sync/change_event.dart';
import '../sync/change_journal.dart';

class BackupPreview {
  BackupPreview({required this.createdAtUtc, required List<ChangeEvent> events})
    : events = List.unmodifiable(events);

  final DateTime createdAtUtc;
  final List<ChangeEvent> events;

  int get recordCount {
    return events
        .map((event) => (event.moduleId, event.entityType, event.recordId))
        .toSet()
        .length;
  }

  int get revisionCount => events.length;
}

class BackupService {
  BackupService(this.journal, this.encryption);

  final ChangeJournal journal;
  final EncryptionService encryption;

  static const backupVersion = 1;

  Future<Uint8List> createBackup(String password) async {
    final events = await journal.snapshot();

    final content = {
      'format': 'awaken-journal-backup',
      'version': backupVersion,
      'schemaVersion': journal.database.schemaVersion,
      'createdAtUtc': DateTime.now().toUtc().millisecondsSinceEpoch,
      'events': events.map((event) => event.toJson()).toList(),
    };

    return encryption.encrypt(utf8.encode(jsonEncode(content)), password);
  }

  Future<BackupPreview> inspectBackup(Uint8List bytes, String password) async {
    final plaintext = await encryption.decrypt(bytes, password);

    final content = jsonDecode(utf8.decode(plaintext)) as Map<String, dynamic>;

    if (content['format'] != 'awaken-journal-backup' ||
        content['version'] != backupVersion ||
        (content['schemaVersion'] is! int ||
            (content['schemaVersion'] as int) < 1 ||
            (content['schemaVersion'] as int) >
                journal.database.schemaVersion)) {
      throw const FormatException('Incompatible backup or database schema');
    }

    final rawEvents = content['events'] as List;

    if (rawEvents.length > 20000) {
      throw const FormatException('Too many backup revisions');
    }

    final events = rawEvents
        .map((item) => ChangeEvent.fromJson(item as Map<String, dynamic>))
        .toList();

    return BackupPreview(
      createdAtUtc: DateTime.fromMillisecondsSinceEpoch(
        content['createdAtUtc'] as int,
        isUtc: true,
      ),
      events: events,
    );
  }

  Future<int> restore(BackupPreview preview) {
    return journal.importChanges(preview.events);
  }
}
