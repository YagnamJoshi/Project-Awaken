import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../core/database/awaken_database.dart';
import '../../core/database/data_providers.dart';
import '../../core/security/device_identity.dart';
import '../../core/sync/change_journal.dart';
import '../../core/professional/professional_rules.dart';

class ProfessionalRepository {
  ProfessionalRepository(this.db, this.journal, this.identity);
  final AwakenDatabase db;
  final ChangeJournal journal;
  final DeviceIdentityService identity;

  Stream<List<ProfessionalEntry>> watch(String module) {
    return (db.select(
      db.professionalEntries,
    )..where((t) => t.module.equals(module) & t.deleted.equals(false))).watch();
  }

  Future<void> save(
    String module,
    Map<String, dynamic> data, {
    ProfessionalEntry? existing,
    bool deleted = false,
  }) async {
    validateProfessional(module, data);
    if (existing != null && existing.module != module) {
      throw StateError('Record belongs to a different Space');
    }
    final device = await identity.getIdentity();
    await journal.commit(
      deviceId: device.id,
      moduleId: module,
      entityType: 'professional_entry',
      recordId: existing?.id ?? const Uuid().v4(),
      expectedHeads: existing == null ? [] : [existing.revisionId],
      payload: {
        ...data,
        'createdAtUtc':
            existing?.createdAtUtc ?? DateTime.now().millisecondsSinceEpoch,
      },
      deleted: deleted,
    );
  }
}

final professionalRepositoryProvider = Provider<ProfessionalRepository>(
  (ref) => ProfessionalRepository(
    ref.watch(databaseProvider),
    ref.watch(journalProvider),
    ref.watch(deviceIdentityServiceProvider),
  ),
);
final professionalEntriesProvider =
    StreamProvider.family<List<ProfessionalEntry>, String>(
      (ref, module) => ref.watch(professionalRepositoryProvider).watch(module),
    );
