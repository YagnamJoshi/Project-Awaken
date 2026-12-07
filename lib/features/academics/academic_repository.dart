import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../core/database/awaken_database.dart';
import '../../core/database/data_providers.dart';
import '../../core/security/device_identity.dart';
import '../../core/sync/change_journal.dart';
import '../../core/academics/academic_fields.dart';

class AcademicRecord {
  const AcademicRecord(
    this.kind,
    this.id,
    this.revision,
    this.created,
    this.data,
  );
  final String kind, id, revision;
  final int created;
  final Map<String, dynamic> data;
  String get title =>
      data['title'] as String? ?? data['date'] as String? ?? kind;
}

class AcademicRepository {
  AcademicRepository(this.db, this.journal, this.identity);
  final AwakenDatabase db;
  final ChangeJournal journal;
  final DeviceIdentityService identity;
  Future<void> save(
    String kind,
    Map<String, dynamic> data, {
    AcademicRecord? existing,
    bool deleted = false,
  }) async {
    validateAcademic(kind, data);
    final device = await identity.getIdentity();
    await db.transaction(() async {
      for (final field in academicFields[kind]!.where((f) => f.type == 'r')) {
        final parents = await journal.currentRevisions(
          moduleId: 'academics',
          entityType: field.initial as String,
          recordId: data[field.key] as String,
        );
        if (!deleted && (parents.length != 1 || parents.single.deleted)) {
          throw StateError('Referenced record unavailable');
        }
      }
      await journal.commit(
        deviceId: device.id,
        moduleId: 'academics',
        entityType: kind,
        recordId: existing?.id ?? const Uuid().v4(),
        expectedHeads: existing == null ? [] : [existing.revision],
        payload: {
          ...data,
          'createdAtUtc':
              existing?.created ?? DateTime.now().millisecondsSinceEpoch,
        },
        deleted: deleted,
      );
    });
  }

  Stream<List<AcademicRecord>> watch(String kind) {
    switch (kind) {
      case 'profile':
        return (db.select(
          db.academicProfiles,
        )..where((t) => t.deleted.equals(false))).watch().map(
          (rows) => rows
              .map(
                (r) => AcademicRecord(
                  kind,
                  r.id,
                  r.revisionId,
                  r.createdAtUtc,
                  {'title': r.title, 'program': r.program, 'notes': r.notes},
                ),
              )
              .toList(),
        );
      case 'semester':
        return (db.select(
          db.academicSemesters,
        )..where((t) => t.deleted.equals(false))).watch().map(
          (rows) => rows
              .map(
                (r) =>
                    AcademicRecord(kind, r.id, r.revisionId, r.createdAtUtc, {
                      'title': r.title,
                      'profileId': r.profileId,
                      'startDate': r.startDate,
                      'endDate': r.endDate,
                      'status': r.status,
                    }),
              )
              .toList(),
        );
      case 'subject':
        return (db.select(
          db.academicSubjects,
        )..where((t) => t.deleted.equals(false))).watch().map(
          (rows) => rows
              .map(
                (r) =>
                    AcademicRecord(kind, r.id, r.revisionId, r.createdAtUtc, {
                      'title': r.title,
                      'semesterId': r.semesterId,
                      'code': r.code,
                      'credits': r.credits,
                      'target': r.target,
                    }),
              )
              .toList(),
        );
      case 'attendance':
        return (db.select(
          db.academicAttendance,
        )..where((t) => t.deleted.equals(false))).watch().map(
          (rows) => rows
              .map(
                (r) =>
                    AcademicRecord(kind, r.id, r.revisionId, r.createdAtUtc, {
                      'subjectId': r.subjectId,
                      'date': r.date,
                      'held': r.held,
                      'attended': r.attended,
                    }),
              )
              .toList(),
        );
      case 'baseline':
        return (db.select(
          db.academicAttendanceBaselines,
        )..where((t) => t.deleted.equals(false))).watch().map(
          (rows) => rows
              .map(
                (r) =>
                    AcademicRecord(kind, r.id, r.revisionId, r.createdAtUtc, {
                      'subjectId': r.subjectId,
                      'date': r.date,
                      'held': r.held,
                      'attended': r.attended,
                    }),
              )
              .toList(),
        );
      case 'timetable':
        return (db.select(
          db.academicTimetable,
        )..where((t) => t.deleted.equals(false))).watch().map(
          (rows) => rows
              .map(
                (r) =>
                    AcademicRecord(kind, r.id, r.revisionId, r.createdAtUtc, {
                      'subjectId': r.subjectId,
                      'weekday': r.weekday,
                      'start': r.start,
                      'end': r.end,
                      'room': r.room,
                    }),
              )
              .toList(),
        );
      case 'assignment':
        return (db.select(
          db.academicAssignments,
        )..where((t) => t.deleted.equals(false))).watch().map(
          (rows) => rows
              .map(
                (r) =>
                    AcademicRecord(kind, r.id, r.revisionId, r.createdAtUtc, {
                      'subjectId': r.subjectId,
                      'title': r.title,
                      'date': r.date,
                      'status': r.status,
                      'notes': r.notes,
                    }),
              )
              .toList(),
        );
      case 'exam':
        return (db.select(
          db.academicExaminations,
        )..where((t) => t.deleted.equals(false))).watch().map(
          (rows) => rows
              .map(
                (r) =>
                    AcademicRecord(kind, r.id, r.revisionId, r.createdAtUtc, {
                      'subjectId': r.subjectId,
                      'title': r.title,
                      'date': r.date,
                      'start': r.start,
                      'room': r.room,
                      'notes': r.notes,
                    }),
              )
              .toList(),
        );
      case 'topic':
        return (db.select(
          db.academicSyllabusTopics,
        )..where((t) => t.deleted.equals(false))).watch().map(
          (rows) => rows
              .map(
                (r) =>
                    AcademicRecord(kind, r.id, r.revisionId, r.createdAtUtc, {
                      'subjectId': r.subjectId,
                      'title': r.title,
                      'status': r.status,
                      'notes': r.notes,
                    }),
              )
              .toList(),
        );
      case 'grade':
        return (db.select(
          db.academicGrades,
        )..where((t) => t.deleted.equals(false))).watch().map(
          (rows) => rows
              .map(
                (r) =>
                    AcademicRecord(kind, r.id, r.revisionId, r.createdAtUtc, {
                      'subjectId': r.subjectId,
                      'title': r.title,
                      'earned': r.earned,
                      'maximum': r.maximum,
                      'gradePoint': r.gradePoint,
                      'kind': r.kind,
                    }),
              )
              .toList(),
        );
      case 'study':
        return (db.select(
          db.academicStudySessions,
        )..where((t) => t.deleted.equals(false))).watch().map(
          (rows) => rows
              .map(
                (r) =>
                    AcademicRecord(kind, r.id, r.revisionId, r.createdAtUtc, {
                      'subjectId': r.subjectId,
                      'date': r.date,
                      'minutes': r.minutes,
                      'notes': r.notes,
                    }),
              )
              .toList(),
        );
      case 'resource':
        return (db.select(
          db.academicResources,
        )..where((t) => t.deleted.equals(false))).watch().map(
          (rows) => rows
              .map(
                (r) =>
                    AcademicRecord(kind, r.id, r.revisionId, r.createdAtUtc, {
                      'subjectId': r.subjectId,
                      'title': r.title,
                      'link': r.link,
                      'notes': r.notes,
                    }),
              )
              .toList(),
        );
      default:
        throw ArgumentError('Unknown kind');
    }
  }
}

final academicRepositoryProvider = Provider<AcademicRepository>(
  (ref) => AcademicRepository(
    ref.watch(databaseProvider),
    ref.watch(journalProvider),
    ref.watch(deviceIdentityServiceProvider),
  ),
);
final academicRecordsProvider =
    StreamProvider.family<List<AcademicRecord>, String>(
      (ref, kind) => ref.watch(academicRepositoryProvider).watch(kind),
    );
