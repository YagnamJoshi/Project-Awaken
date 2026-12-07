import 'package:flutter_test/flutter_test.dart';

import 'package:project_awaken/core/productivity/productivity_calculations.dart';

void main() {
  group('Productivity calculations', () {
    test('Daily habits respect their start date', () {
      expect(
        ProductivityCalculations.isScheduled(
          day: DateTime(2026, 12, 5),
          start: DateTime(2026, 12, 7),
          frequency: 'daily',
          weekdays: const [],
        ),
        isFalse,
      );
    });

    test('Custom weekday schedules', () {
      expect(
        ProductivityCalculations.isScheduled(
          day: DateTime(2026, 12, 7),
          start: DateTime(2026, 12, 1),
          frequency: 'custom',
          weekdays: const [1, 3, 5],
        ),
        isTrue,
      );
    });

    test('Progress is clamped for visual indicators', () {
      expect(ProductivityCalculations.progress(12, 10), 1);
    });

    test('Percentage handles zero target', () {
      expect(ProductivityCalculations.percentage(0, 0), 0);
    });

    test('Excused days do not break a streak', () {
      final result = ProductivityCalculations.streaks(
        ['1', '2', '3'],
        {'1': 'completed', '2': 'excused', '3': 'completed'},
      );

      expect(result.current, 2);
      expect(result.longest, 2);
    });

    test('Missed days break streaks', () {
      final result = ProductivityCalculations.streaks(
        ['1', '2', '3', '4'],
        {'1': 'completed', '2': 'completed', '3': 'missed', '4': 'completed'},
      );

      expect(result.current, 1);
      expect(result.longest, 2);
    });

    test('Consistency excludes excused days', () {
      expect(
        ProductivityCalculations.consistency(
          ['1', '2', '3'],
          {'1': 'completed', '2': 'excused', '3': 'missed'},
        ),
        50,
      );
    });

    test('Focus timer recovers elapsed time', () {
      expect(
        ProductivityCalculations.elapsedSeconds(
          accumulatedSeconds: 60,
          runningSinceUtc: 100000,
          nowUtc: 160000,
          status: 'running',
          plannedSeconds: 1500,
          mode: 'pomodoro',
        ),
        120,
      );
    });

    test('Paused timer does not accumulate time', () {
      expect(
        ProductivityCalculations.elapsedSeconds(
          accumulatedSeconds: 60,
          runningSinceUtc: null,
          nowUtc: 160000,
          status: 'paused',
          plannedSeconds: 1500,
          mode: 'pomodoro',
        ),
        60,
      );
    });

    test('Countdown never exceeds planned duration', () {
      expect(
        ProductivityCalculations.elapsedSeconds(
          accumulatedSeconds: 0,
          runningSinceUtc: 0,
          nowUtc: 9999999,
          status: 'running',
          plannedSeconds: 1500,
          mode: 'pomodoro',
        ),
        1500,
      );
    });

    test('Stopwatch is not capped', () {
      expect(
        ProductivityCalculations.elapsedSeconds(
          accumulatedSeconds: 0,
          runningSinceUtc: 0,
          nowUtc: 3600000,
          status: 'running',
          plannedSeconds: 0,
          mode: 'stopwatch',
        ),
        3600,
      );
    });

    test('Annual period preserves the correct year', () {
      final result = ProductivityCalculations.goalPeriod(
        'annual',
        DateTime(2027, 4, 15),
      );

      expect(result.start, DateTime(2027, 1, 1));
      expect(result.end, DateTime(2027, 12, 31));
    });

    test('Quarterly dates are calculated correctly', () {
      final result = ProductivityCalculations.goalPeriod(
        'quarterly',
        DateTime(2027, 5, 15),
      );

      expect(result.start, DateTime(2027, 4, 1));
      expect(result.end, DateTime(2027, 6, 30));
    });

    test('Leap-year monthly period', () {
      final result = ProductivityCalculations.goalPeriod(
        'monthly',
        DateTime(2028, 2, 10),
      );

      expect(result.end, DateTime(2028, 2, 29));
    });

    test('Lifetime goals have no automatic end date', () {
      final result = ProductivityCalculations.goalPeriod(
        'lifetime',
        DateTime(2027, 1, 1),
      );

      expect(result.end, isNull);
    });
  });
}
