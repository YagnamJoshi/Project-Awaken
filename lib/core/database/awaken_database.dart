import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/core_tables.dart';
import 'tables/scheduling_tables.dart';
import 'tables/productivity_tables.dart';
import 'tables/academic_tables.dart';
import 'tables/career_tables.dart';

part 'awaken_database.g.dart';

@DriftDatabase(
  tables: [
    LocalSettings,
    ChangeEntries,
    RecordHeads,
    TrustedDevices,
    AttachmentEntries,
    SyncRuns,
    PlannerTasks,
    PersonalCalendars,
    CalendarEvents,
    HabitDefinitions,
    HabitLogs,
    GoalDefinitions,
    GoalMilestones,
    GoalProgressEntries,
    FocusSessions,
    FocusTargets,
    AcademicProfiles,
    AcademicSemesters,
    AcademicSubjects,
    AcademicAttendance,
    AcademicAttendanceBaselines,
    AcademicTimetable,
    AcademicAssignments,
    AcademicExaminations,
    AcademicSyllabusTopics,
    AcademicGrades,
    AcademicStudySessions,
    AcademicResources,
    ProfessionalEntries,
  ],
)
class AwakenDatabase extends _$AwakenDatabase {
  AwakenDatabase() : super(_openConnection());

  AwakenDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _createIndexes();
    },
    onUpgrade: (m, from, to) async {
      if (from < 1 || from > to || to > 5) {
        throw StateError('Unsupported migration: $from to $to');
      }

      await transaction(() async {
        if (from < 2) {
          await m.createTable(plannerTasks);
          await m.createTable(personalCalendars);
          await m.createTable(calendarEvents);
        }

        if (from < 3) {
          await m.createTable(habitDefinitions);
          await m.createTable(habitLogs);
          await m.createTable(goalDefinitions);
          await m.createTable(goalMilestones);
          await m.createTable(goalProgressEntries);
          await m.createTable(focusSessions);
          await m.createTable(focusTargets);
        }

        if (from < 4) {
          await m.createTable(academicProfiles);
          await m.createTable(academicSemesters);
          await m.createTable(academicSubjects);
          await m.createTable(academicAttendance);
          await m.createTable(academicAttendanceBaselines);
          await m.createTable(academicTimetable);
          await m.createTable(academicAssignments);
          await m.createTable(academicExaminations);
          await m.createTable(academicSyllabusTopics);
          await m.createTable(academicGrades);
          await m.createTable(academicStudySessions);
          await m.createTable(academicResources);
        }
        if (from < 5) {
          await m.createTable(professionalEntries);
        }
        await _createIndexes();
      });
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      await customStatement('PRAGMA busy_timeout = 5000');
    },
  );

  Future<void> _createIndexes() async {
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

    await customStatement(
      'CREATE INDEX IF NOT EXISTS '
      'idx_tasks_due ON planner_tasks (due_date)',
    );

    await customStatement(
      'CREATE INDEX IF NOT EXISTS '
      'idx_tasks_status ON planner_tasks (status, deleted)',
    );

    await customStatement(
      'CREATE INDEX IF NOT EXISTS '
      'idx_events_start ON calendar_events (start_utc)',
    );
  }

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
