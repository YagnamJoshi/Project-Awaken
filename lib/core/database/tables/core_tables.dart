import 'package:drift/drift.dart';

@DataClassName('LocalSetting')
class LocalSettings extends Table {
  TextColumn get key => text()();

  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

@DataClassName('ChangeEntry')
class ChangeEntries extends Table {
  IntColumn get sequence => integer().autoIncrement()();

  TextColumn get eventId => text().unique()();

  TextColumn get deviceId => text()();

  TextColumn get moduleId => text()();

  TextColumn get entityType => text()();

  TextColumn get recordId => text()();

  TextColumn get parentsJson => text()();

  TextColumn get payloadJson => text()();

  BoolColumn get deleted => boolean().withDefault(const Constant(false))();

  IntColumn get payloadVersion => integer().withDefault(const Constant(1))();

  IntColumn get createdAtUtc => integer()();
}

@DataClassName('RecordHead')
class RecordHeads extends Table {
  TextColumn get moduleId => text()();

  TextColumn get entityType => text()();

  TextColumn get recordId => text()();

  TextColumn get eventId => text().references(ChangeEntries, #eventId)();

  @override
  Set<Column> get primaryKey => {moduleId, entityType, recordId, eventId};
}

@DataClassName('TrustedDevice')
class TrustedDevices extends Table {
  TextColumn get deviceId => text()();

  TextColumn get name => text()();

  TextColumn get platform => text()();

  IntColumn get pairedAtUtc => integer()();

  IntColumn get lastSeenUtc => integer().nullable()();

  BoolColumn get revoked => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {deviceId};
}

@DataClassName('AttachmentEntry')
class AttachmentEntries extends Table {
  TextColumn get hash => text()();

  IntColumn get byteLength => integer()();

  IntColumn get createdAtUtc => integer()();

  @override
  Set<Column> get primaryKey => {hash};
}

@DataClassName('SyncRun')
class SyncRuns extends Table {
  TextColumn get id => text()();

  TextColumn get peerId => text()();

  TextColumn get status => text()();

  IntColumn get startedAtUtc => integer()();

  IntColumn get finishedAtUtc => integer().nullable()();

  IntColumn get sentCount => integer().withDefault(const Constant(0))();

  IntColumn get receivedCount => integer().withDefault(const Constant(0))();

  TextColumn get errorCode => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
