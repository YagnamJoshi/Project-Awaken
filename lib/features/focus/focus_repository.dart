import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/awaken_database.dart';
import '../../core/productivity/productivity_repository.dart';
import '../../core/productivity/productivity_calculations.dart';

class FocusRepository {
  FocusRepository(this.repository);

  final ProductivityRepository repository;

  int get now => DateTime.now().millisecondsSinceEpoch;

  static int elapsed(FocusSession session, {int? at}) {
    return ProductivityCalculations.elapsedSeconds(
      accumulatedSeconds: session.accumulatedSeconds,
      runningSinceUtc: session.runningSinceUtc,
      nowUtc: at ?? DateTime.now().millisecondsSinceEpoch,
      status: session.status,
      plannedSeconds: session.plannedSeconds,
      mode: session.mode,
    );
  }

  Future<void> start({
    required String mode,
    required int minutes,
    String title = 'Focus session',
    String category = 'General',
    String? taskId,
  }) async {
    if (mode != 'stopwatch' && minutes <= 0) {
      throw ArgumentError('Duration must be positive');
    }

    final timestamp = now;
    final db = repository.database;

    await db.transaction(() async {
      final active = await db.select(db.focusSessions).get();

      if (active.any(
        (s) => !s.deleted && ['running', 'paused'].contains(s.status),
      )) {
        throw StateError('Finish the current session first');
      }

      await repository.save(
        module: 'focus',
        entity: 'session',
        data: {
          'title': title,
          'category': category,
          'mode': mode,
          'status': 'running',
          'plannedSeconds': minutes * 60,
          'accumulatedSeconds': 0,
          'startedAtUtc': timestamp,
          'runningSinceUtc': timestamp,
          'endedAtUtc': null,
          'taskId': taskId,
          'distractionsJson': '[]',
        },
      );
    });
  }

  Future<void> update(FocusSession session, Map<String, dynamic> changes) {
    return repository.update(
      module: 'focus',
      entity: 'session',
      id: session.id,
      revisionId: session.revisionId,
      changes: changes,
    );
  }

  Future<void> pause(FocusSession session) {
    if (session.status != 'running') {
      throw StateError('Session is not running');
    }

    return update(session, {
      'status': 'paused',
      'accumulatedSeconds': elapsed(session),
      'runningSinceUtc': null,
    });
  }

  Future<void> resume(FocusSession session) {
    if (session.status != 'paused') {
      throw StateError('Session is not paused');
    }

    return update(session, {'status': 'running', 'runningSinceUtc': now});
  }

  Future<void> finish(FocusSession session, {bool cancelled = false}) {
    if (!['running', 'paused'].contains(session.status)) {
      throw StateError('Session has already ended');
    }

    final timestamp = now;
    final seconds = elapsed(session, at: timestamp);

    final naturalEnd =
        session.runningSinceUtc != null &&
            session.mode != 'stopwatch' &&
            seconds >= session.plannedSeconds
        ? session.runningSinceUtc! +
              (session.plannedSeconds - session.accumulatedSeconds) * 1000
        : timestamp;

    return update(session, {
      'status': cancelled ? 'cancelled' : 'completed',
      'accumulatedSeconds': seconds,
      'runningSinceUtc': null,
      'endedAtUtc': naturalEnd,
    });
  }

  Future<void> distraction(FocusSession session, String text) async {
    final entries = jsonDecode(session.distractionsJson) as List;

    entries.add({'text': text, 'atUtc': now});

    await update(session, {'distractionsJson': jsonEncode(entries)});
  }

  Future<void> setTarget({
    required String period,
    required int minutes,
    FocusTarget? existing,
  }) async {
    if (minutes <= 0) {
      throw ArgumentError('Target must be positive');
    }

    await repository.save(
      module: 'focus',
      entity: 'target',
      id: existing?.id,
      revisionId: existing?.revisionId,
      data: {
        'period': period,
        'targetMinutes': minutes,
        'createdAtUtc': existing?.createdAtUtc ?? now,
      },
    );
  }
}

final focusRepositoryProvider = Provider<FocusRepository>((ref) {
  return FocusRepository(ref.watch(productivityRepositoryProvider));
});
