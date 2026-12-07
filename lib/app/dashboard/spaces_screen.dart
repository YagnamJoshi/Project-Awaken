import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/modules/module_registry.dart';
import '../../core/shell_preferences.dart';
import '../../design_system/components/space_card.dart';
import '../../features/planner/planner_screen.dart';
import '../../features/calendar/calendar_screen.dart';
import '../../features/habits/habits_screen.dart';
import '../../features/goals/goals_screen.dart';
import '../../features/focus/focus_screen.dart';
import '../../features/academics/academics_screen.dart';
import '../../features/professional/professional_screen.dart';

class SpacesScreen extends ConsumerStatefulWidget {
  const SpacesScreen({super.key});

  @override
  ConsumerState<SpacesScreen> createState() => _SpacesScreenState();
}

class _SpacesScreenState extends ConsumerState<SpacesScreen> {
  String _query = '';
  SpaceGroup? _group;
  bool _favouritesOnly = false;

  @override
  Widget build(BuildContext context) {
    final preferences = ref.watch(shellPreferencesProvider).requireValue;

    final controller = ref.read(shellPreferencesProvider.notifier);

    final spaces = ModuleRegistry.search(_query).where((space) {
      return preferences.isEnabled(space.id) &&
          (_group == null || space.group == _group) &&
          (!_favouritesOnly || preferences.favourites.contains(space.id));
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: Text(
            'Your Spaces',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            onChanged: (value) => setState(() => _query = value),
            decoration: const InputDecoration(
              hintText: 'Find a Space',
              prefixIcon: Icon(Icons.search_rounded),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 48,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: const Text('Favourites'),
                  avatar: const Icon(Icons.star_outline, size: 18),
                  selected: _favouritesOnly,
                  onSelected: (value) {
                    setState(() => _favouritesOnly = value);
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: const Text('All'),
                  selected: _group == null,
                  onSelected: (_) => setState(() => _group = null),
                ),
              ),
              ...SpaceGroup.values.map(
                (group) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(group.label),
                    selected: _group == group,
                    onSelected: (_) {
                      setState(() => _group = group);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text('${spaces.length} Spaces'),
        ),
        Expanded(
          child: spaces.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.search_off_rounded, size: 48),
                      const SizedBox(height: 12),
                      const Text('No matching Spaces'),
                      TextButton(
                        onPressed: () => context.go('/settings'),
                        child: const Text('Manage Spaces'),
                      ),
                    ],
                  ),
                )
              : ResponsiveSpaceGrid(
                  children: spaces.map((space) {
                    return SpaceCard(
                      space: space,
                      favourite: preferences.favourites.contains(space.id),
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

class SpaceDetailScreen extends ConsumerWidget {
  const SpaceDetailScreen({super.key, required this.spaceId});

  final String spaceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final space = ModuleRegistry.find(spaceId);

    if (space == null) {
      return Center(
        child: FilledButton(
          onPressed: () => context.go('/spaces'),
          child: const Text('Return to Spaces'),
        ),
      );
    }

    final preferences = ref.watch(shellPreferencesProvider).requireValue;

    final controller = ref.read(shellPreferencesProvider.notifier);
    if (!preferences.isEnabled(spaceId)) {
      return Center(
        child: FilledButton(
          onPressed: () => controller.toggleModule(spaceId),
          child: Text('Enable ${space.name}'),
        ),
      );
    }

    if (spaceId == 'habits') {
      return const HabitsScreen();
    }

    if (spaceId == 'goals') {
      return const GoalsScreen();
    }

    if (spaceId == 'focus') {
      return const FocusScreen();
    }

    if (spaceId == 'academics') {
      return const AcademicsScreen();
    }
    if (const ['career', 'projects', 'research'].contains(spaceId)) {
      return ProfessionalScreen(module: spaceId);
    }
    if (spaceId == 'planner') {
      return const PlannerScreen();
    }

    if (spaceId == 'calendar') {
      return const CalendarScreen();
    }
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => context.go('/spaces'),
            icon: const Icon(Icons.arrow_back),
            label: const Text('All Spaces'),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(space.icon, color: space.color, size: 48),
                const SizedBox(height: 20),
                Text(space.name, style: theme.textTheme.headlineMedium),
                const SizedBox(height: 8),
                Text(space.description),
                const SizedBox(height: 20),
                Text(
                  'Scheduled for Stage ${space.stage}',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                const Text(
                  'This Space is registered in the application shell. '
                  'Its dedicated features and data storage have not '
                  'been implemented yet.',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        SwitchListTile(
          title: const Text('Show this Space'),
          subtitle: const Text('Include it in your launcher'),
          value: preferences.isEnabled(space.id),
          onChanged: (_) => controller.toggleModule(space.id),
        ),
        SwitchListTile(
          title: const Text('Favourite Space'),
          value: preferences.favourites.contains(space.id),
          onChanged: (_) => controller.toggleFavourite(space.id),
        ),
      ],
    );
  }
}
