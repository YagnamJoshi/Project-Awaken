import 'dart:math' as math;

import '../scheduling/date_utils.dart';

abstract final class ProductivityCalculations {
  static bool isScheduled({
    required DateTime day,
    required DateTime start,
    required String frequency,
    required List<int> weekdays,
  }) {
    final date = ScheduleDates.dayOnly(day);
    final first = ScheduleDates.dayOnly(start);

    if (date.isBefore(first)) return false;

    return switch (frequency) {
      'daily' => true,
      'weekly' => true,
      'custom' => weekdays.contains(date.weekday),
      _ => false,
    };
  }

  static double percentage(num actual, num target) {
    if (target <= 0) return 0;
    return actual / target * 100;
  }

  static double progress(num actual, num target) {
    return (percentage(actual, target) / 100).clamp(0.0, 1.0).toDouble();
  }

  static bool completed({
    required double amount,
    required double target,
    required String status,
  }) {
    if (status == 'excused' || status == 'skipped' || status == 'missed') {
      return false;
    }

    return amount >= target;
  }

  static ({int current, int longest}) streaks(
    List<String> scheduledDays,
    Map<String, String> statuses,
  ) {
    var current = 0;
    var longest = 0;

    for (final day in scheduledDays) {
      final status = statuses[day];

      if (status == 'excused') continue;

      if (status == 'completed') {
        current++;
        longest = math.max(longest, current);
      } else {
        current = 0;
      }
    }

    return (current: current, longest: longest);
  }

  static double consistency(
    List<String> scheduledDays,
    Map<String, String> statuses,
  ) {
    var eligible = 0;
    var completed = 0;

    for (final day in scheduledDays) {
      if (statuses[day] == 'excused') continue;

      eligible++;

      if (statuses[day] == 'completed') {
        completed++;
      }
    }

    return percentage(completed, eligible);
  }

  static int elapsedSeconds({
    required int accumulatedSeconds,
    required int? runningSinceUtc,
    required int nowUtc,
    required String status,
    required int plannedSeconds,
    required String mode,
  }) {
    var elapsed = accumulatedSeconds;

    if (status == 'running' && runningSinceUtc != null) {
      elapsed += math.max(0, (nowUtc - runningSinceUtc) ~/ 1000);
    }

    if (mode != 'stopwatch') {
      elapsed = math.min(elapsed, plannedSeconds);
    }

    return math.max(0, elapsed);
  }

  static ({DateTime start, DateTime? end}) goalPeriod(
    String period,
    DateTime date,
  ) {
    final day = ScheduleDates.dayOnly(date);

    return switch (period) {
      'daily' => (start: day, end: day),
      'weekly' => (
        start: ScheduleDates.weekStart(day),
        end: ScheduleDates.addDays(ScheduleDates.weekStart(day), 6),
      ),
      'monthly' => (
        start: DateTime(day.year, day.month),
        end: DateTime(day.year, day.month + 1, 0),
      ),
      'quarterly' => (
        start: DateTime(day.year, ((day.month - 1) ~/ 3) * 3 + 1),
        end: DateTime(day.year, ((day.month - 1) ~/ 3) * 3 + 4, 0),
      ),
      'annual' => (
        start: DateTime(day.year, 1, 1),
        end: DateTime(day.year, 12, 31),
      ),
      'lifetime' => (start: day, end: null),
      _ => (start: day, end: null),
    };
  }
}
