import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../shell_preferences.dart';
import '../../design_system/components/precision_widgets.dart';
import '../scheduling/date_utils.dart';
import 'productivity_repository.dart';

class ProductivitySummary extends ConsumerWidget {
  const ProductivitySummary({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(shellPreferencesProvider).requireValue;
    final today = ScheduleDates.encode(DateTime.now());

    final habitsEnabled = preferences.isEnabled('habits');
    final goalsEnabled = preferences.isEnabled('goals');
    final focusEnabled = preferences.isEnabled('focus');

    final habits = habitsEnabled ? ref.watch(habitsProvider) : null;

    final logs = habitsEnabled ? ref.watch(habitLogsProvider) : null;

    final goals = goalsEnabled ? ref.watch(goalsProvider) : null;

    final focus = focusEnabled ? ref.watch(focusSessionsProvider) : null;

    if (!habitsEnabled && !goalsEnabled && !focusEnabled) {
      return const SizedBox.shrink();
    }

    final activeHabits = habits?.asData?.value
        .where((h) => !h.archived)
        .toList();

    final habitIds = activeHabits?.map((h) => h.id).toSet();

    final completedHabits = logs?.asData?.value
        .where(
          (l) =>
              l.date == today &&
              l.status == 'completed' &&
              (habitIds?.contains(l.habitId) ?? false),
        )
        .map((l) => l.habitId)
        .toSet()
        .length;

    final activeGoals = goals?.asData?.value
        .where(
          (g) =>
              g.status == 'active' &&
              g.startDate.compareTo(today) <= 0 &&
              (g.endDate == null || g.endDate!.compareTo(today) >= 0),
        )
        .length;

    final focusSeconds = focus?.asData?.value
        .where(
          (s) =>
              s.status == 'completed' &&
              !s.mode.endsWith('break') &&
              ScheduleDates.encode(
                    DateTime.fromMillisecondsSinceEpoch(s.startedAtUtc),
                  ) ==
                  today,
        )
        .fold<int>(0, (total, s) => total + s.accumulatedSeconds);

    Widget tile(
      String title,
      String subtitle,
      IconData icon,
      Color color,
      String route,
    ) {
      return ListTile(
        leading: Icon(icon, color: color),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.go(route),
      );
    }

    return PrecisionSurface(
      child: Column(
        children: [
          if (habitsEnabled)
            tile(
              'Habits',
              habits?.hasError == true || logs?.hasError == true
                  ? 'Could not load'
                  : completedHabits == null
                  ? 'Loading...'
                  : '$completedHabits completed today',
              Icons.repeat,
              Colors.green,
              '/spaces/habits',
            ),
          if (goalsEnabled)
            tile(
              'Goals',
              goals?.hasError == true
                  ? 'Could not load'
                  : activeGoals == null
                  ? 'Loading...'
                  : '$activeGoals active goals',
              Icons.flag,
              Colors.orange,
              '/spaces/goals',
            ),
          if (focusEnabled)
            tile(
              'Focus',
              focus?.hasError == true
                  ? 'Could not load'
                  : focusSeconds == null
                  ? 'Loading...'
                  : '${focusSeconds ~/ 60} minutes today',
              Icons.timer_outlined,
              Colors.teal,
              '/spaces/focus',
            ),
        ],
      ),
    );
  }
}
