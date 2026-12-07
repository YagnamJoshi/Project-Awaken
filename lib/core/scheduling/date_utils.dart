abstract final class ScheduleDates {
  static String encode(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }

  static DateTime decode(String value) {
    final date = DateTime.parse(value);

    if (encode(date) != value) {
      throw const FormatException('Invalid calendar date');
    }

    return date;
  }

  static DateTime dayOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  static DateTime addDays(DateTime date, int days) {
    return DateTime(
      date.year,
      date.month,
      date.day + days,
      date.hour,
      date.minute,
      date.second,
    );
  }

  static DateTime nextMonth(DateTime date) {
    final lastDay = DateTime(date.year, date.month + 2, 0).day;

    final targetDay = date.day > lastDay ? lastDay : date.day;

    return DateTime(
      date.year,
      date.month + 1,
      targetDay,
      date.hour,
      date.minute,
    );
  }

  static DateTime nextYear(DateTime date) {
    final lastDay = DateTime(date.year + 1, date.month + 1, 0).day;

    return DateTime(
      date.year + 1,
      date.month,
      date.day > lastDay ? lastDay : date.day,
      date.hour,
      date.minute,
    );
  }

  static DateTime? nextOccurrence(DateTime date, String recurrence) {
    return switch (recurrence) {
      'daily' => addDays(date, 1),
      'weekdays' => _nextWeekday(date),
      'weekly' => addDays(date, 7),
      'monthly' => nextMonth(date),
      'yearly' => nextYear(date),
      'none' => null,
      _ => throw ArgumentError('Invalid recurrence'),
    };
  }

  static DateTime _nextWeekday(DateTime date) {
    var next = addDays(date, 1);

    while (next.weekday == DateTime.saturday ||
        next.weekday == DateTime.sunday) {
      next = addDays(next, 1);
    }

    return next;
  }

  static DateTime weekStart(DateTime date) {
    return dayOnly(addDays(date, 1 - date.weekday));
  }

  static DateTime monthStart(DateTime date) {
    return DateTime(date.year, date.month);
  }

  static bool sameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}

abstract final class ScheduleOptions {
  static const priorities = ['low', 'normal', 'high', 'urgent'];

  static const statuses = ['todo', 'in_progress', 'done', 'archived'];

  static const recurrence = [
    'none',
    'daily',
    'weekdays',
    'weekly',
    'monthly',
    'yearly',
  ];

  static String label(String value) {
    return switch (value) {
      'todo' => 'To do',
      'in_progress' => 'In progress',
      'done' => 'Completed',
      'archived' => 'Archived',
      'none' => 'Does not repeat',
      'weekdays' => 'Weekdays',
      _ => value[0].toUpperCase() + value.substring(1),
    };
  }
}
