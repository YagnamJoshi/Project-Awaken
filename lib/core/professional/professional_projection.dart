import 'package:drift/drift.dart';
import '../database/awaken_database.dart';
import '../sync/change_event.dart';
import 'professional_rules.dart';

abstract final class ProfessionalProjection {
  static Future<void> apply(AwakenDatabase db, ChangeEvent event) async {
    if (!professionalKinds.containsKey(event.moduleId) ||
        event.entityType != 'professional_entry') {
      return;
    }
    final d = event.payload;
    validateProfessional(event.moduleId, d);
    final created = d['createdAtUtc'];
    if (created is! int || created < 0) {
      throw const FormatException('Invalid creation timestamp');
    }
    await db
        .into(db.professionalEntries)
        .insertOnConflictUpdate(
          ProfessionalEntriesCompanion.insert(
            id: event.recordId,
            revisionId: event.eventId,
            createdAtUtc: created,
            updatedAtUtc: event.createdAtUtc,
            deleted: Value(event.deleted),
            module: event.moduleId,
            kind: d['kind'] as String,
            title: d['title'] as String,
            status: d['status'] as String,
            date: d['date'] as String,
            category: d['category'] as String,
            link: d['link'] as String,
            notes: d['notes'] as String,
            minutes: d['minutes'] as int,
          ),
        );
  }
}
