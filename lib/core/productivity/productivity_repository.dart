import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../database/awaken_database.dart';
import '../database/data_providers.dart';
import '../security/device_identity.dart';
import '../sync/change_journal.dart';

class ProductivityRepository {
  ProductivityRepository(this.database, this.journal, this.identityService);

  final AwakenDatabase database;
  final ChangeJournal journal;
  final DeviceIdentityService identityService;

  Future<String> save({
    required String module,
    required String entity,
    required Map<String, dynamic> data,
    String? id,
    String? revisionId,
    bool deleted = false,
  }) async {
    final identity = await identityService.getIdentity();
    final recordId = id ?? const Uuid().v4();

    await journal.commit(
      deviceId: identity.id,
      moduleId: module,
      entityType: entity,
      recordId: recordId,
      expectedHeads: revisionId == null ? [] : [revisionId],
      payload: {
        ...data,
        'createdAtUtc':
            data['createdAtUtc'] ?? DateTime.now().millisecondsSinceEpoch,
      },
      deleted: deleted,
    );

    return recordId;
  }

  Future<void> update({
    required String module,
    required String entity,
    required String id,
    required String revisionId,
    required Map<String, dynamic> changes,
  }) async {
    final existing = await journal.findEvent(revisionId);

    if (existing == null ||
        existing.moduleId != module ||
        existing.entityType != entity ||
        existing.recordId != id ||
        existing.deleted) {
      throw StateError('Record revision is unavailable');
    }

    await save(
      module: module,
      entity: entity,
      id: id,
      revisionId: revisionId,
      data: {...existing.payload, ...changes},
    );
  }
}

final productivityRepositoryProvider = Provider<ProductivityRepository>((ref) {
  return ProductivityRepository(
    ref.watch(databaseProvider),
    ref.watch(journalProvider),
    ref.watch(deviceIdentityServiceProvider),
  );
});

final habitsProvider = StreamProvider<List<HabitDefinition>>((ref) {
  final db = ref.watch(databaseProvider);

  return (db.select(
    db.habitDefinitions,
  )..where((t) => t.deleted.equals(false))).watch();
});

final habitLogsProvider = StreamProvider<List<HabitLog>>((ref) {
  final db = ref.watch(databaseProvider);

  return (db.select(
    db.habitLogs,
  )..where((t) => t.deleted.equals(false))).watch();
});

final goalsProvider = StreamProvider<List<GoalDefinition>>((ref) {
  final db = ref.watch(databaseProvider);

  return (db.select(
    db.goalDefinitions,
  )..where((t) => t.deleted.equals(false))).watch();
});

final goalMilestonesProvider = StreamProvider<List<GoalMilestone>>((ref) {
  final db = ref.watch(databaseProvider);

  return (db.select(
    db.goalMilestones,
  )..where((t) => t.deleted.equals(false))).watch();
});

final goalProgressProvider = StreamProvider<List<GoalProgressEntry>>((ref) {
  final db = ref.watch(databaseProvider);

  return (db.select(
    db.goalProgressEntries,
  )..where((t) => t.deleted.equals(false))).watch();
});

final focusSessionsProvider = StreamProvider<List<FocusSession>>((ref) {
  final db = ref.watch(databaseProvider);

  return (db.select(
    db.focusSessions,
  )..where((t) => t.deleted.equals(false))).watch();
});

final focusTargetsProvider = StreamProvider<List<FocusTarget>>((ref) {
  final db = ref.watch(databaseProvider);

  return (db.select(
    db.focusTargets,
  )..where((t) => t.deleted.equals(false))).watch();
});
