import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/core_tables.dart';

part 'awaken_database.g.dart';

@DriftDatabase(
  tables: [
    LocalSettings,
    ChangeEntries,
    RecordHeads,
    TrustedDevices,
    AttachmentEntries,
    SyncRuns,
  ],
)
class AwakenDatabase extends _$AwakenDatabase {
  AwakenDatabase() : super(_openConnection());

  AwakenDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();

      await customStatement(
        'CREATE INDEX IF NOT EXISTS '
        'idx_changes_record ON change_entries '
        '(module_id, entity_type, record_id)',
      );

      await customStatement(
        'CREATE INDEX IF NOT EXISTS '
        'idx_changes_device ON change_entries '
        '(device_id, sequence)',
      );
    },
    onUpgrade: (m, from, to) async {
      throw StateError('No migration implemented from $from to $to');
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      await customStatement('PRAGMA busy_timeout = 5000');
    },
  );

  Future<String?> readSetting(String key) async {
    final row = await (select(
      localSettings,
    )..where((table) => table.key.equals(key))).getSingleOrNull();

    return row?.value;
  }

  Future<void> writeSetting(String key, String value) async {
    await into(localSettings).insertOnConflictUpdate(
      LocalSettingsCompanion.insert(key: key, value: value),
    );
  }

  Future<Map<String, Object?>> diagnostics() async {
    final integrity = await customSelect('PRAGMA quick_check').get();

    final count = await customSelect(
      'SELECT COUNT(*) AS total FROM change_entries',
    ).getSingle();

    final conflicts = await customSelect('''
      SELECT COUNT(*) AS total FROM (
        SELECT module_id, entity_type, record_id
        FROM record_heads
        GROUP BY module_id, entity_type, record_id
        HAVING COUNT(*) > 1
      )
      ''').getSingle();

    return {
      'schemaVersion': schemaVersion,
      'integrity': integrity
          .map((row) => row.data.values.first.toString())
          .join(', '),
      'journalEntries': count.read<int>('total'),
      'conflicts': conflicts.read<int>('total'),
    };
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final supportDirectory = await getApplicationSupportDirectory();

    final directory = Directory(p.join(supportDirectory.path, 'awaken_data'));

    await directory.create(recursive: true);

    final file = File(p.join(directory.path, 'awaken.sqlite'));

    return NativeDatabase.createInBackground(file);
  });
}
