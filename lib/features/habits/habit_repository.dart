import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../core/database/awaken_database.dart';
import '../../core/productivity/productivity_repository.dart';
import '../../core/productivity/productivity_calculations.dart';
import '../../core/scheduling/date_utils.dart';

class HabitRepository {
  HabitRepository(this.repository);

  final ProductivityRepository repository;

  Future<void> createHabit({
    required String title,
    String category = 'General',
    String type = 'boolean',
    String unit = 'times',
    double target = 1,
    String frequency = 'daily',
    List<int> weekdays = const [1, 2, 3, 4, 5, 6, 7],
    int weeklyTarget = 3,
    String routine = 'anytime',
    DateTime? start,
    String? goalId,
    int color = 0xFF10B981,
  }) async {
    if (title.trim().isEmpty || target <= 0) {
      throw ArgumentError('Invalid habit');
    }

    await repository.save(
      module: 'habits',
      entity: 'habit',
      data: {
        'title': title,
        'category': category,
        'trackingType': type,
        'unit': unit,
        'target': target,
        'frequency': frequency,
        'weekdaysJson': jsonEncode(weekdays),
        'weeklyTarget': weeklyTarget,
        'startDate': ScheduleDates.encode(start ?? DateTime.now()),
        'routine': routine,
        'color': color,
        'goalId': goalId,
        'archived': false,
      },
    );
  }

  Future<void> log({
    required HabitDefinition habit,
    required DateTime date,
    required double amount,
    required List<HabitLog> logs,
    String status = 'logged',
    String notes = '',
  }) async {
    final day = ScheduleDates.encode(date);

    if (day.compareTo(habit.startDate) < 0 ||
        day.compareTo(ScheduleDates.encode(DateTime.now())) > 0) {
      throw ArgumentError('Log date is outside the supported range');
    }

    if (!amount.isFinite || amount < 0) {
      throw ArgumentError('Invalid amount');
    }

    final id = const Uuid().v5(
      Namespace.url.value,
      'awaken/habits/${habit.id}/$day',
    );

    HabitLog? existing;

    for (final log in logs) {
      if (log.habitId == habit.id && log.date == day) {
        existing = log;
        break;
      }
    }

    final actualStatus = status == 'logged'
        ? amount >= habit.target
              ? 'completed'
              : 'partial'
        : status;

    await repository.save(
      module: 'habits',
      entity: 'log',
      id: existing?.id ?? id,
      revisionId: existing?.revisionId,
      data: {
        'habitId': habit.id,
        'date': day,
        'amount': amount,
        'status': actualStatus,
        'notes': notes,
        'createdAtUtc':
            existing?.createdAtUtc ?? DateTime.now().millisecondsSinceEpoch,
      },
    );
  }

  Future<void> archive(HabitDefinition habit) {
    return repository.update(
      module: 'habits',
      entity: 'habit',
      id: habit.id,
      revisionId: habit.revisionId,
      changes: {'archived': !habit.archived},
    );
  }
}

final habitRepositoryProvider = Provider<HabitRepository>((ref) {
  return HabitRepository(ref.watch(productivityRepositoryProvider));
});

abstract final class HabitStatistics {
  static List<String> scheduledDays(HabitDefinition habit, DateTime until) {
    final result = <String>[];
    final start = ScheduleDates.decode(habit.startDate);

    final weekdays = List<int>.from(jsonDecode(habit.weekdaysJson) as List);

    var day = start;

    while (!day.isAfter(ScheduleDates.dayOnly(until))) {
      if (ProductivityCalculations.isScheduled(
        day: day,
        start: start,
        frequency: habit.frequency,
        weekdays: weekdays,
      )) {
        result.add(ScheduleDates.encode(day));
      }

      day = ScheduleDates.addDays(day, 1);
    }

    return result;
  }

  static Map<String, String> statuses(
    HabitDefinition habit,
    List<HabitLog> logs,
  ) {
    return {
      for (final log in logs.where((l) => l.habitId == habit.id))
        log.date: log.status,
    };
  }
}
