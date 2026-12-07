import 'package:drift/drift.dart';

@DataClassName('AcademicProfile')
class AcademicProfiles extends Table {
  TextColumn get id => text()();
  TextColumn get revisionId => text()();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  TextColumn get title => text()();
  TextColumn get program => text()();
  TextColumn get notes => text()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AcademicSemester')
class AcademicSemesters extends Table {
  TextColumn get id => text()();
  TextColumn get revisionId => text()();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  TextColumn get title => text()();
  TextColumn get profileId => text()();
  TextColumn get startDate => text()();
  TextColumn get endDate => text()();
  TextColumn get status => text()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AcademicSubject')
class AcademicSubjects extends Table {
  TextColumn get id => text()();
  TextColumn get revisionId => text()();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  TextColumn get title => text()();
  TextColumn get semesterId => text()();
  TextColumn get code => text()();
  RealColumn get credits => real()();
  RealColumn get target => real()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AcademicAttendanceRecord')
class AcademicAttendance extends Table {
  TextColumn get id => text()();
  TextColumn get revisionId => text()();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  TextColumn get subjectId => text()();
  TextColumn get date => text()();
  IntColumn get held => integer()();
  IntColumn get attended => integer()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AcademicAttendanceBaseline')
class AcademicAttendanceBaselines extends Table {
  TextColumn get id => text()();
  TextColumn get revisionId => text()();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  TextColumn get subjectId => text()();
  TextColumn get date => text()();
  IntColumn get held => integer()();
  IntColumn get attended => integer()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AcademicTimetableRecord')
class AcademicTimetable extends Table {
  TextColumn get id => text()();
  TextColumn get revisionId => text()();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  TextColumn get subjectId => text()();
  IntColumn get weekday => integer()();
  TextColumn get start => text()();
  TextColumn get end => text()();
  TextColumn get room => text()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AcademicAssignment')
class AcademicAssignments extends Table {
  TextColumn get id => text()();
  TextColumn get revisionId => text()();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  TextColumn get subjectId => text()();
  TextColumn get title => text()();
  TextColumn get date => text()();
  TextColumn get status => text()();
  TextColumn get notes => text()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AcademicExamination')
class AcademicExaminations extends Table {
  TextColumn get id => text()();
  TextColumn get revisionId => text()();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  TextColumn get subjectId => text()();
  TextColumn get title => text()();
  TextColumn get date => text()();
  TextColumn get start => text()();
  TextColumn get room => text()();
  TextColumn get notes => text()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AcademicSyllabusTopic')
class AcademicSyllabusTopics extends Table {
  TextColumn get id => text()();
  TextColumn get revisionId => text()();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  TextColumn get subjectId => text()();
  TextColumn get title => text()();
  TextColumn get status => text()();
  TextColumn get notes => text()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AcademicGrade')
class AcademicGrades extends Table {
  TextColumn get id => text()();
  TextColumn get revisionId => text()();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  TextColumn get subjectId => text()();
  TextColumn get title => text()();
  RealColumn get earned => real()();
  RealColumn get maximum => real()();
  RealColumn get gradePoint => real()();
  TextColumn get kind => text()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AcademicStudySession')
class AcademicStudySessions extends Table {
  TextColumn get id => text()();
  TextColumn get revisionId => text()();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  TextColumn get subjectId => text()();
  TextColumn get date => text()();
  IntColumn get minutes => integer()();
  TextColumn get notes => text()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AcademicResource')
class AcademicResources extends Table {
  TextColumn get id => text()();
  TextColumn get revisionId => text()();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  TextColumn get subjectId => text()();
  TextColumn get title => text()();
  TextColumn get link => text()();
  TextColumn get notes => text()();
  @override
  Set<Column> get primaryKey => {id};
}
