import 'package:drift/drift.dart';

mixin ProductivityRecord on Table {
  TextColumn get id => text()();
  TextColumn get revisionId => text()();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();

  BoolColumn get deleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('HabitDefinition')
class HabitDefinitions extends Table with ProductivityRecord {
  TextColumn get title => text()();
  TextColumn get category => text()();
  TextColumn get trackingType => text()();
  TextColumn get unit => text()();
  RealColumn get target => real()();
  TextColumn get frequency => text()();
  TextColumn get weekdaysJson => text()();
  IntColumn get weeklyTarget => integer()();
  TextColumn get startDate => text()();
  TextColumn get routine => text()();
  IntColumn get color => integer()();
  TextColumn get goalId => text().nullable()();
  BoolColumn get archived => boolean()();
}

@DataClassName('HabitLog')
class HabitLogs extends Table with ProductivityRecord {
  TextColumn get habitId => text()();
  TextColumn get date => text()();
  RealColumn get amount => real()();
  TextColumn get status => text()();
  TextColumn get notes => text()();
}

@DataClassName('GoalDefinition')
class GoalDefinitions extends Table with ProductivityRecord {
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get category => text()();
  TextColumn get period => text()();
  TextColumn get trackingType => text()();
  TextColumn get unit => text()();
  RealColumn get target => real()();
  TextColumn get startDate => text()();
  TextColumn get endDate => text().nullable()();
  TextColumn get status => text()();
  TextColumn get linkedTaskId => text().nullable()();
  TextColumn get previousGoalId => text().nullable()();
}

@DataClassName('GoalMilestone')
class GoalMilestones extends Table with ProductivityRecord {
  TextColumn get goalId => text()();
  TextColumn get title => text()();
  TextColumn get dueDate => text().nullable()();
  BoolColumn get completed => boolean()();
}

@DataClassName('GoalProgressEntry')
class GoalProgressEntries extends Table with ProductivityRecord {
  TextColumn get goalId => text()();
  TextColumn get date => text()();
  RealColumn get amount => real()();
  TextColumn get entryType => text()();
  TextColumn get notes => text()();
}

@DataClassName('FocusSession')
class FocusSessions extends Table with ProductivityRecord {
  TextColumn get title => text()();
  TextColumn get category => text()();
  TextColumn get mode => text()();
  TextColumn get status => text()();

  IntColumn get plannedSeconds => integer()();
  IntColumn get accumulatedSeconds => integer()();

  IntColumn get startedAtUtc => integer()();
  IntColumn get runningSinceUtc => integer().nullable()();
  IntColumn get endedAtUtc => integer().nullable()();

  TextColumn get taskId => text().nullable()();
  TextColumn get distractionsJson => text()();
}

@DataClassName('FocusTarget')
class FocusTargets extends Table with ProductivityRecord {
  TextColumn get period => text()();
  IntColumn get targetMinutes => integer()();
}
