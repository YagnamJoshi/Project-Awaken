import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/shell_preferences.dart';
import '../../design_system/components/space_card.dart';
import 'spaces_screen.dart';

import '../../core/database/awaken_database.dart';
import '../../core/scheduling/date_utils.dart';
import '../../features/planner/planner_repository.dart';
import '../../features/planner/task_editor.dart';
import '../../features/calendar/calendar_repository.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(shellPreferencesProvider).requireValue;

    final controller = ref.read(shellPreferencesProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 6),
          child: Wrap(
            spacing: 8,
            runSpacing: 4,
            children: HomeMode.values.map((mode) {
              return ChoiceChip(
                label: Text(switch (mode) {
                  HomeMode.dashboard => 'Dashboard',
                  HomeMode.daily => 'Daily',
                  HomeMode.spaces => 'Spaces',
                }),
                selected: preferences.homeMode == mode,
                onSelected: (_) => controller.setHomeMode(mode),
              );
            }).toList(),
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: switch (preferences.homeMode) {
            HomeMode.dashboard => const DashboardView(),
            HomeMode.daily => const DailyView(),
            HomeMode.spaces => const SpacesScreen(),
          },
        ),
      ],
    );
  }
}

class DashboardView extends ConsumerWidget {
  const DashboardView({super.key});

  String greeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(shellPreferencesProvider).requireValue;

    final controller = ref.read(shellPreferencesProvider.notifier);

    final theme = Theme.of(context);
    final name = preferences.name.isEmpty ? '' : ', ${preferences.name}';

    final favourites = preferences.favouriteSpaces;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  MaterialLocalizations.of(
                    context,
                  ).formatFullDate(DateTime.now()),
                  style: TextStyle(color: theme.colorScheme.onPrimaryContainer),
                ),
                const SizedBox(height: 8),
                Text(
                  '${greeting()}$name.',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Make room for what matters.',
                  style: TextStyle(color: theme.colorScheme.onPrimaryContainer),
                ),
                if (preferences.showOverview) ...[
                  const SizedBox(height: 12),
                  Text(
                    '${preferences.enabledSpaces.length} enabled Spaces'
                    ' · ${favourites.length} favourites',
                    style: TextStyle(
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Your favourites',
                  style: theme.textTheme.titleLarge,
                ),
              ),
              IconButton(
                tooltip: 'Browse Spaces',
                onPressed: () => context.go('/spaces'),
                icon: const Icon(Icons.arrow_forward_rounded),
              ),
            ],
          ),
        ),
        Expanded(
          child: favourites.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star_outline, size: 48),
                      const SizedBox(height: 12),
                      const Text('No favourite Spaces yet'),
                      TextButton(
                        onPressed: () => context.go('/spaces'),
                        child: const Text('Explore Spaces'),
                      ),
                    ],
                  ),
                )
              : ResponsiveSpaceGrid(
                  children: favourites.map((space) {
                    return SpaceCard(
                      space: space,
                      favourite: true,
                      onOpen: () => context.go('/spaces/${space.id}'),
                      onFavourite: () => controller.toggleFavourite(space.id),
                    );
                  }).toList(),
                ),
        ),
      ],
    );
  }
}

class DailyView extends ConsumerWidget {
  const DailyView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    final preferences = ref.watch(shellPreferencesProvider).requireValue;

    final today = ScheduleDates.dayOnly(DateTime.now());

    final date = ScheduleDates.encode(today);

    final plannerEnabled = preferences.isEnabled('planner');

    final calendarEnabled = preferences.isEnabled('calendar');

    final taskState = plannerEnabled ? ref.watch(plannerTasksProvider) : null;

    final eventState = calendarEnabled
        ? ref.watch(calendarEventsProvider)
        : null;

    final tasks = (taskState?.asData?.value ?? const <PlannerTask>[]).where((
      task,
    ) {
      return task.status != 'done' &&
          task.status != 'archived' &&
          (task.scheduledDate == date ||
              (task.dueDate != null && task.dueDate!.compareTo(date) <= 0));
    }).toList();

    final events = CalendarOccurrences.inRange(
      eventState?.asData?.value ?? const <CalendarEvent>[],
      today,
      ScheduleDates.addDays(today, 1),
    );

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Today', style: theme.textTheme.headlineMedium),
        const SizedBox(height: 6),
        Text(MaterialLocalizations.of(context).formatFullDate(today)),
        const SizedBox(height: 16),
        if (!plannerEnabled && !calendarEnabled)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text('Enable Planner or Calendar to see your agenda.'),
            ),
          ),
        if (plannerEnabled) ...[
          Row(
            children: [
              Expanded(
                child: Text(
                  'Tasks · ${tasks.length}',
                  style: theme.textTheme.titleLarge,
                ),
              ),
              IconButton(
                tooltip: 'New task',
                icon: const Icon(Icons.add),
                onPressed: () => openTaskEditor(context),
              ),
              IconButton(
                tooltip: 'Open Planner',
                icon: const Icon(Icons.arrow_forward),
                onPressed: () => context.go('/spaces/planner'),
              ),
            ],
          ),
          if (taskState?.isLoading == true)
            const LinearProgressIndicator()
          else if (taskState?.hasError == true)
            TextButton(
              onPressed: () {
                ref.invalidate(plannerTasksProvider);
              },
              child: const Text('Retry tasks'),
            )
          else if (tasks.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text('No pending tasks for today'),
              ),
            ),
          for (final task in tasks)
            Card(
              child: ListTile(
                leading: const Icon(Icons.radio_button_unchecked),
                title: Text(task.title),
                subtitle: Text(task.category),
                onTap: () => openTaskEditor(context, task: task),
              ),
            ),
        ],
        const SizedBox(height: 20),
        if (calendarEnabled) ...[
          Row(
            children: [
              Expanded(
                child: Text(
                  'Agenda · ${events.length}',
                  style: theme.textTheme.titleLarge,
                ),
              ),
              IconButton(
                tooltip: 'Open Calendar',
                icon: const Icon(Icons.arrow_forward),
                onPressed: () => context.go('/spaces/calendar'),
              ),
            ],
          ),
          if (eventState?.isLoading == true)
            const LinearProgressIndicator()
          else if (eventState?.hasError == true)
            TextButton(
              onPressed: () {
                ref.invalidate(calendarEventsProvider);
              },
              child: const Text('Retry events'),
            )
          else if (events.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text('No events today'),
              ),
            ),
          for (final occurrence in events)
            Card(
              child: ListTile(
                leading: const Icon(Icons.calendar_month),
                title: Text(occurrence.event.title),
                subtitle: Text(
                  occurrence.event.allDay
                      ? 'All day'
                      : TimeOfDay.fromDateTime(
                          occurrence.start,
                        ).format(context),
                ),
                onTap: () => context.go('/spaces/calendar'),
              ),
            ),
        ],
      ],
    );
  }
}
