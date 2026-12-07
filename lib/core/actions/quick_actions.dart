import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/calendar/calendar_repository.dart';
import '../shell_preferences.dart';

class QuickAction {
  const QuickAction({
    required this.id,
    required this.moduleId,
    required this.label,
    required this.icon,
    required this.route,
  });

  final String id;
  final String moduleId;
  final String label;
  final IconData icon;
  final String route;
}

final registeredQuickActionsProvider = Provider<List<QuickAction>>((ref) {
  final preferences = ref.watch(shellPreferencesProvider).asData?.value;

  final calendars = preferences?.isEnabled('calendar') == true
      ? ref.watch(personalCalendarsProvider).asData?.value ?? []
      : [];

  return [
    const QuickAction(
      id: 'new_task',
      moduleId: 'planner',
      label: 'New task',
      icon: Icons.task_alt_rounded,
      route: '/quick/task',
    ),
    const QuickAction(
      id: 'new_habit',
      moduleId: 'habits',
      label: 'New habit',
      icon: Icons.repeat_rounded,
      route: '/quick/habit',
    ),
    const QuickAction(
      id: 'new_goal',
      moduleId: 'goals',
      label: 'New goal',
      icon: Icons.flag_rounded,
      route: '/quick/goal',
    ),
    const QuickAction(
      id: 'open_focus',
      moduleId: 'focus',
      label: 'Start a focus session',
      icon: Icons.timer_rounded,
      route: '/spaces/focus',
    ),
    if (calendars.isNotEmpty)
      const QuickAction(
        id: 'new_event',
        moduleId: 'calendar',
        label: 'New calendar event',
        icon: Icons.event_available,
        route: '/quick/event',
      ),
  ];
});

final availableQuickActionsProvider = Provider<List<QuickAction>>((ref) {
  final preferences = ref.watch(shellPreferencesProvider).asData?.value;

  if (preferences == null) return const [];

  return ref
      .watch(registeredQuickActionsProvider)
      .where((action) => preferences.isEnabled(action.moduleId))
      .toList();
});

Future<void> openQuickAdd(
  BuildContext context,
  List<QuickAction> actions,
) async {
  if (actions.isEmpty) return;

  final route = await showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      child: ListView(
        shrinkWrap: true,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              'Quick Add',
              style: Theme.of(sheetContext).textTheme.titleLarge,
            ),
          ),
          ...actions.map(
            (action) => ListTile(
              leading: Icon(action.icon),
              title: Text(action.label),
              onTap: () => Navigator.pop(sheetContext, action.route),
            ),
          ),
        ],
      ),
    ),
  );

  if (route != null && context.mounted) {
    context.push(route);
  }
}
