import 'package:drift/drift.dart';
import '../database/awaken_database.dart';
import '../sync/change_event.dart';
import 'academic_fields.dart';

abstract final class AcademicProjection {
  static Future<void> apply(AwakenDatabase db, ChangeEvent event) async {
    if (event.moduleId != 'academics') return;
    final d = event.payload;
    validateAcademic(event.entityType, d);
    final created = d['createdAtUtc'] as int;
    if (created < 0) {
      throw const FormatException('Invalid timestamp');
    }
    switch (event.entityType) {
      case 'profile':
        await db
            .into(db.academicProfiles)
            .insertOnConflictUpdate(
              AcademicProfilesCompanion.insert(
                id: event.recordId,
                revisionId: event.eventId,
                createdAtUtc: created,
                updatedAtUtc: event.createdAtUtc,
                deleted: Value(event.deleted),
                title: d['title'] as String,
                program: d['program'] as String,
                notes: d['notes'] as String,
              ),
            );
      case 'semester':
        await db
            .into(db.academicSemesters)
            .insertOnConflictUpdate(
              AcademicSemestersCompanion.insert(
                id: event.recordId,
                revisionId: event.eventId,
                createdAtUtc: created,
                updatedAtUtc: event.createdAtUtc,
                deleted: Value(event.deleted),
                title: d['title'] as String,
                profileId: d['profileId'] as String,
                startDate: d['startDate'] as String,
                endDate: d['endDate'] as String,
                status: d['status'] as String,
              ),
            );
      case 'subject':
        await db
            .into(db.academicSubjects)
            .insertOnConflictUpdate(
              AcademicSubjectsCompanion.insert(
                id: event.recordId,
                revisionId: event.eventId,
                createdAtUtc: created,
                updatedAtUtc: event.createdAtUtc,
                deleted: Value(event.deleted),
                title: d['title'] as String,
                semesterId: d['semesterId'] as String,
                code: d['code'] as String,
                credits: (d['credits'] as num).toDouble(),
                target: (d['target'] as num).toDouble(),
              ),
            );
      case 'attendance':
        await db
            .into(db.academicAttendance)
            .insertOnConflictUpdate(
              AcademicAttendanceCompanion.insert(
                id: event.recordId,
                revisionId: event.eventId,
                createdAtUtc: created,
                updatedAtUtc: event.createdAtUtc,
                deleted: Value(event.deleted),
                subjectId: d['subjectId'] as String,
                date: d['date'] as String,
                held: d['held'] as int,
                attended: d['attended'] as int,
              ),
            );
      case 'baseline':
        await db
            .into(db.academicAttendanceBaselines)
            .insertOnConflictUpdate(
              AcademicAttendanceBaselinesCompanion.insert(
                id: event.recordId,
                revisionId: event.eventId,
                createdAtUtc: created,
                updatedAtUtc: event.createdAtUtc,
                deleted: Value(event.deleted),
                subjectId: d['subjectId'] as String,
                date: d['date'] as String,
                held: d['held'] as int,
                attended: d['attended'] as int,
              ),
            );
      case 'timetable':
        await db
            .into(db.academicTimetable)
            .insertOnConflictUpdate(
              AcademicTimetableCompanion.insert(
                id: event.recordId,
                revisionId: event.eventId,
                createdAtUtc: created,
                updatedAtUtc: event.createdAtUtc,
                deleted: Value(event.deleted),
                subjectId: d['subjectId'] as String,
                weekday: d['weekday'] as int,
                start: d['start'] as String,
                end: d['end'] as String,
                room: d['room'] as String,
              ),
            );
      case 'assignment':
        await db
            .into(db.academicAssignments)
            .insertOnConflictUpdate(
              AcademicAssignmentsCompanion.insert(
                id: event.recordId,
                revisionId: event.eventId,
                createdAtUtc: created,
                updatedAtUtc: event.createdAtUtc,
                deleted: Value(event.deleted),
                subjectId: d['subjectId'] as String,
                title: d['title'] as String,
                date: d['date'] as String,
                status: d['status'] as String,
                notes: d['notes'] as String,
              ),
            );
      case 'exam':
        await db
            .into(db.academicExaminations)
            .insertOnConflictUpdate(
              AcademicExaminationsCompanion.insert(
                id: event.recordId,
                revisionId: event.eventId,
                createdAtUtc: created,
                updatedAtUtc: event.createdAtUtc,
                deleted: Value(event.deleted),
                subjectId: d['subjectId'] as String,
                title: d['title'] as String,
                date: d['date'] as String,
                start: d['start'] as String,
                room: d['room'] as String,
                notes: d['notes'] as String,
              ),
            );
      case 'topic':
        await db
            .into(db.academicSyllabusTopics)
            .insertOnConflictUpdate(
              AcademicSyllabusTopicsCompanion.insert(
                id: event.recordId,
                revisionId: event.eventId,
                createdAtUtc: created,
                updatedAtUtc: event.createdAtUtc,
                deleted: Value(event.deleted),
                subjectId: d['subjectId'] as String,
                title: d['title'] as String,
                status: d['status'] as String,
                notes: d['notes'] as String,
              ),
            );
      case 'grade':
        await db
            .into(db.academicGrades)
            .insertOnConflictUpdate(
              AcademicGradesCompanion.insert(
                id: event.recordId,
                revisionId: event.eventId,
                createdAtUtc: created,
                updatedAtUtc: event.createdAtUtc,
                deleted: Value(event.deleted),
                subjectId: d['subjectId'] as String,
                title: d['title'] as String,
                earned: (d['earned'] as num).toDouble(),
                maximum: (d['maximum'] as num).toDouble(),
                gradePoint: (d['gradePoint'] as num).toDouble(),
                kind: d['kind'] as String,
              ),
            );
      case 'study':
        await db
            .into(db.academicStudySessions)
            .insertOnConflictUpdate(
              AcademicStudySessionsCompanion.insert(
                id: event.recordId,
                revisionId: event.eventId,
                createdAtUtc: created,
                updatedAtUtc: event.createdAtUtc,
                deleted: Value(event.deleted),
                subjectId: d['subjectId'] as String,
                date: d['date'] as String,
                minutes: d['minutes'] as int,
                notes: d['notes'] as String,
              ),
            );
      case 'resource':
        await db
            .into(db.academicResources)
            .insertOnConflictUpdate(
              AcademicResourcesCompanion.insert(
                id: event.recordId,
                revisionId: event.eventId,
                createdAtUtc: created,
                updatedAtUtc: event.createdAtUtc,
                deleted: Value(event.deleted),
                subjectId: d['subjectId'] as String,
                title: d['title'] as String,
                link: d['link'] as String,
                notes: d['notes'] as String,
              ),
            );
      default:
        throw const FormatException('Unknown academic entity');
    }
  }
}
