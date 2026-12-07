import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/shell_preferences.dart';
import '../../features/calendar/calendar_repository.dart';
import '../../features/calendar/event_editor.dart';
import '../../features/planner/task_editor.dart';
import '../../features/habits/habits_screen.dart';
import '../../features/goals/goals_screen.dart';

class QuickEntryScreen extends ConsumerStatefulWidget {
  const QuickEntryScreen({super.key, required this.type});

  final String type;

  @override
  ConsumerState<QuickEntryScreen> createState() => _QuickEntryScreenState();
}

class _QuickEntryScreenState extends ConsumerState<QuickEntryScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) => _open());
  }

  Future<void> _open() async {
    if (!mounted) return;

    final preferences = ref.read(shellPreferencesProvider).asData?.value;

    try {
      if (widget.type == 'habit' && preferences?.isEnabled('habits') == true) {
        await openHabitEditor(context);
      } else if (widget.type == 'goal' &&
          preferences?.isEnabled('goals') == true) {
        await openGoalEditor(context);
      } else if (widget.type == 'task' &&
          preferences?.isEnabled('planner') == true) {
        await openTaskEditor(context);
      } else if (widget.type == 'event' &&
          preferences?.isEnabled('calendar') == true) {
        final calendars = await ref.read(personalCalendarsProvider.future);

        if (!mounted) return;

        if (calendars.isNotEmpty) {
          await openEventEditor(
            context,
            day: DateTime.now(),
            calendars: calendars,
          );
        }
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open Quick Add')),
        );
      }
    }

    if (!mounted) return;

    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
