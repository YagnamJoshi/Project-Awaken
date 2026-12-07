import 'dart:math' as math;

abstract final class AcademicCalculations {
  static double? attendance(int attended, int held) =>
      held == 0 ? null : 100 * attended / held;
  static int? classesNeeded(int attended, int held, double target) {
    if (target <= 0 || target > 100 || attended < 0 || held < attended) {
      throw ArgumentError('Invalid attendance');
    }
    if (held == 0) {
      return 1;
    }
    if (attended * 100 >= target * held) {
      return 0;
    }
    if (target == 100) {
      return null;
    }
    return math.max(
      0,
      ((target * held - 100 * attended) / (100 - target)).ceil(),
    );
  }

  static double? weightedGrade(
    Iterable<({double credits, double points})> values,
  ) {
    var credits = 0.0, points = 0.0;
    for (final v in values) {
      credits += v.credits;
      points += v.credits * v.points;
    }
    return credits == 0 ? null : points / credits;
  }
}
