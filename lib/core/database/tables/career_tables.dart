import 'package:drift/drift.dart';

@DataClassName('ProfessionalEntry')
class ProfessionalEntries extends Table {
  TextColumn get id => text()();
  TextColumn get revisionId => text()();
  IntColumn get createdAtUtc => integer()();
  IntColumn get updatedAtUtc => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  TextColumn get module => text()();
  TextColumn get kind => text()();
  TextColumn get title => text()();
  TextColumn get status => text()();
  TextColumn get date => text()();
  TextColumn get category => text()();
  TextColumn get link => text()();
  TextColumn get notes => text()();
  IntColumn get minutes => integer()();
  @override
  Set<Column> get primaryKey => {id};
}
