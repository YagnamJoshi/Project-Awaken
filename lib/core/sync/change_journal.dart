import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../scheduling/schedule_projection.dart';
import '../productivity/productivity_projection.dart';
import '../academics/academic_projection.dart';
import '../professional/professional_projection.dart';
import '../database/awaken_database.dart';
import 'change_event.dart';

class ChangeJournal {
  ChangeJournal(this.database);

  final AwakenDatabase database;

  Future<ChangeEvent?> findEvent(String eventId) async {
    final row = await (database.select(
      database.changeEntries,
    )..where((table) => table.eventId.equals(eventId))).getSingleOrNull();

    return row == null ? null : ChangeEvent.fromRow(row);
  }

  Future<List<String>> heads({
    required String moduleId,
    required String entityType,
    required String recordId,
  }) async {
    final query = database.select(database.recordHeads)
      ..where(
        (table) =>
            table.moduleId.equals(moduleId) &
            table.entityType.equals(entityType) &
            table.recordId.equals(recordId),
      )
      ..orderBy([(table) => OrderingTerm.asc(table.eventId)]);

    final rows = await query.get();

    return rows.map((row) => row.eventId).toList();
  }

  Future<ChangeEvent> commit({
    required String deviceId,
    required String moduleId,
    required String entityType,
    required String recordId,
    required Map<String, dynamic> payload,
    required List<String> expectedHeads,
    bool deleted = false,
  }) {
    return database.transaction(() async {
      final currentHeads = await heads(
        moduleId: moduleId,
        entityType: entityType,
        recordId: recordId,
      );

      final expected = expectedHeads.toSet();

      if (expected.length != expectedHeads.length ||
          currentHeads.length != expected.length ||
          !currentHeads.every(expected.contains)) {
        throw StateError(
          'Record changed since it was opened. '
          'Reload its current revisions before saving.',
        );
      }

      final event = ChangeEvent(
        eventId: const Uuid().v4(),
        deviceId: deviceId,
        moduleId: moduleId,
        entityType: entityType,
        recordId: recordId,
        parents: currentHeads,
        payloadJson: jsonEncode(payload),
        deleted: deleted,
        payloadVersion: 1,
        createdAtUtc: DateTime.now().toUtc().millisecondsSinceEpoch,
      );

      await _apply(event);

      return event;
    });
  }

  Future<bool> applyRemote(ChangeEvent event) {
    return database.transaction(() => _apply(event));
  }

  Future<bool> _apply(ChangeEvent event) async {
    event.validate();

    final existing = await findEvent(event.eventId);

    if (existing != null) {
      if (jsonEncode(existing.toJson()) != jsonEncode(event.toJson())) {
        throw StateError('Event identifier collision');
      }

      return false;
    }

    for (final parentId in event.parents) {
      final parent = await findEvent(parentId);

      if (parent == null) {
        throw StateError('Missing parent revision');
      }

      if (!parent.belongsTo(event)) {
        throw StateError('Parent revision belongs to a different record');
      }
    }

    await database
        .into(database.changeEntries)
        .insert(
          ChangeEntriesCompanion.insert(
            eventId: event.eventId,
            deviceId: event.deviceId,
            moduleId: event.moduleId,
            entityType: event.entityType,
            recordId: event.recordId,
            parentsJson: event.parentsJson,
            payloadJson: event.payloadJson,
            deleted: Value(event.deleted),
            payloadVersion: Value(event.payloadVersion),
            createdAtUtc: event.createdAtUtc,
          ),
        );

    if (event.parents.isNotEmpty) {
      await (database.delete(database.recordHeads)..where(
            (table) =>
                table.moduleId.equals(event.moduleId) &
                table.entityType.equals(event.entityType) &
                table.recordId.equals(event.recordId) &
                table.eventId.isIn(event.parents),
          ))
          .go();
    }

    await database
        .into(database.recordHeads)
        .insert(
          RecordHeadsCompanion.insert(
            moduleId: event.moduleId,
            entityType: event.entityType,
            recordId: event.recordId,
            eventId: event.eventId,
          ),
        );

    final latestHeads = await heads(
      moduleId: event.moduleId,
      entityType: event.entityType,
      recordId: event.recordId,
    );

    // Only project an unambiguous revision.
    // Conflicting versions remain in the journal.
    if (latestHeads.length == 1) {
      final latest = await findEvent(latestHeads.single);

      if (latest == null) {
        throw StateError('Missing current revision');
      }

      await ScheduleProjection.apply(database, latest);
      await ProductivityProjection.apply(database, latest);
      await AcademicProjection.apply(database, latest);
      await ProfessionalProjection.apply(database, latest);
    }

    return true;
  }

  Future<List<ChangeEvent>> exportChanges({
    int afterSequence = 0,
    int limit = 500,
  }) async {
    if (afterSequence < 0 || limit < 1 || limit > 5000) {
      throw ArgumentError('Invalid journal export range');
    }

    final query = database.select(database.changeEntries)
      ..where((table) => table.sequence.isBiggerThanValue(afterSequence))
      ..orderBy([(table) => OrderingTerm.asc(table.sequence)])
      ..limit(limit);

    final rows = await query.get();

    return rows.map(ChangeEvent.fromRow).toList();
  }

  Future<List<ChangeEvent>> snapshot() {
    return database.transaction(() async {
      final query = database.select(database.changeEntries)
        ..orderBy([(table) => OrderingTerm.asc(table.sequence)])
        ..limit(20001);

      final rows = await query.get();

      if (rows.length > 20000) {
        throw StateError('Journal exceeds the current snapshot limit');
      }

      return rows.map(ChangeEvent.fromRow).toList();
    });
  }

  Future<int> importChanges(List<ChangeEvent> events) {
    if (events.length > 20000) {
      throw const FormatException('Import batch is too large');
    }

    return database.transaction(() async {
      var applied = 0;

      // Events must be in parent-before-child order.
      // Any invalid event rolls back the entire batch.
      for (final event in events) {
        if (await _apply(event)) {
          applied++;
        }
      }

      return applied;
    });
  }

  Future<List<ChangeEvent>> currentRevisions({
    required String moduleId,
    required String entityType,
    required String recordId,
  }) async {
    return database.transaction(() async {
      final ids = await heads(
        moduleId: moduleId,
        entityType: entityType,
        recordId: recordId,
      );

      final result = <ChangeEvent>[];

      for (final id in ids) {
        final event = await findEvent(id);

        if (event == null) {
          throw StateError('Journal integrity violation');
        }

        result.add(event);
      }

      return result;
    });
  }
}
