import 'package:drift/drift.dart';

@DataClassName('PlannerTask')
class PlannerTasks extends Table {
  TextColumn get id => text()();

  TextColumn get title => text()();

  TextColumn get notes => text().withDefault(const Constant(''))();

  TextColumn get category => text().withDefault(const Constant('General'))();

  TextColumn get priority => text().withDefault(const Constant('normal'))();

  TextColumn get status => text().withDefault(const Constant('todo'))();

  TextColumn get dueDate => text().nullable()();

  TextColumn get scheduledDate => text().nullable()();

  IntColumn get estimatedMinutes => integer().withDefault(const Constant(0))();

  IntColumn get actualMinutes => integer().withDefault(const Constant(0))();

  TextColumn get checklistJson => text().withDefault(const Constant('[]'))();

  TextColumn get tagsJson => text().withDefault(const Constant('[]'))();

  TextColumn get recurrence => text().withDefault(const Constant('none'))();

  IntColumn get createdAtUtc => integer()();

  IntColumn get updatedAtUtc => integer()();

  IntColumn get completedAtUtc => integer().nullable()();

  TextColumn get revisionId => text()();

  BoolColumn get deleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PersonalCalendar')
class PersonalCalendars extends Table {
  TextColumn get id => text()();

  TextColumn get name => text()();

  IntColumn get color => integer()();

  TextColumn get revisionId => text()();

  BoolColumn get deleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CalendarEvent')
class CalendarEvents extends Table {
  TextColumn get id => text()();

  TextColumn get calendarId => text().references(PersonalCalendars, #id)();

  TextColumn get title => text()();

  TextColumn get description => text().withDefault(const Constant(''))();

  TextColumn get location => text().withDefault(const Constant(''))();

  BoolColumn get allDay => boolean().withDefault(const Constant(false))();

  IntColumn get startUtc => integer()();

  IntColumn get endUtc => integer()();

  // Date-only fields prevent all-day events from
  // moving to another day when the timezone changes.
  TextColumn get startDate => text().nullable()();

  TextColumn get endDate => text().nullable()();

  TextColumn get recurrence => text().withDefault(const Constant('none'))();

  IntColumn get createdAtUtc => integer()();

  IntColumn get updatedAtUtc => integer()();

  TextColumn get revisionId => text()();

  BoolColumn get deleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
