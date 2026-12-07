import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/shell_preferences.dart';
import '../../design_system/components/space_card.dart';
import 'spaces_screen.dart';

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

class DailyView extends StatelessWidget {
  const DailyView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Today', style: theme.textTheme.headlineMedium),
        const SizedBox(height: 6),
        Text(MaterialLocalizations.of(context).formatFullDate(DateTime.now())),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Icon(
                  Icons.today_rounded,
                  color: theme.colorScheme.primary,
                  size: 48,
                ),
                const SizedBox(height: 16),
                Text(
                  'Your daily workspace',
                  style: theme.textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Your agenda, tasks and habits will appear here '
                  'when their modules become available.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        FilledButton.tonalIcon(
          onPressed: () => context.go('/spaces'),
          icon: const Icon(Icons.grid_view_rounded),
          label: const Text('Browse your Spaces'),
        ),
      ],
    );
  }
}
