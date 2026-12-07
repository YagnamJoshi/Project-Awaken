import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/actions/quick_actions.dart';
import '../../core/shell_preferences.dart';
import '../../design_system/awaken_theme.dart';
import '../../design_system/components/precision_widgets.dart';
import 'global_search.dart';

class AwakenShell extends ConsumerWidget {
  const AwakenShell({super.key, required this.path, required this.child});

  final String path;
  final Widget child;

  int get selectedIndex {
    if (path.startsWith('/spaces')) return 1;
    if (path.startsWith('/settings')) return 2;
    return 0;
  }

  void navigate(BuildContext context, int index) {
    context.go(switch (index) {
      1 => '/spaces',
      2 => '/settings',
      _ => '/',
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(shellPreferencesProvider).requireValue;

    final actions = ref.watch(availableQuickActionsProvider);

    final controller = ref.read(shellPreferencesProvider.notifier);

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.keyK, control: true): () =>
            openGlobalSearch(context, preferences),

        const SingleActivator(LogicalKeyboardKey.digit1, alt: true): () =>
            navigate(context, 0),

        const SingleActivator(LogicalKeyboardKey.digit2, alt: true): () =>
            navigate(context, 1),

        const SingleActivator(LogicalKeyboardKey.digit3, alt: true): () =>
            navigate(context, 2),
      },
      child: Focus(
        autofocus: true,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= AwakenTokens.desktopBreakpoint;

            final expanded =
                preferences.sidebarExpanded && constraints.maxWidth >= 1100;

            return Scaffold(
              appBar: AppBar(
                leading: constraints.maxWidth >= 1100
                    ? IconButton(
                        tooltip: 'Toggle sidebar',
                        icon: const Icon(Icons.menu_rounded),
                        onPressed: controller.toggleSidebar,
                      )
                    : null,
                title: const Text(
                  'AWAKEN',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                  ),
                ),
                actions: [
                  if (wide)
                    TextButton.icon(
                      onPressed: () => openGlobalSearch(context, preferences),
                      icon: const Icon(Icons.search_rounded),
                      label: const Text('Search · Ctrl+K'),
                    )
                  else
                    IconButton(
                      tooltip: 'Search AWAKEN',
                      onPressed: () => openGlobalSearch(context, preferences),
                      icon: const Icon(Icons.search_rounded),
                    ),
                  if (actions.isNotEmpty)
                    IconButton(
                      tooltip: 'Quick Add',
                      icon: const Icon(Icons.add_circle_outline),
                      onPressed: () => openQuickAdd(context, actions),
                    ),
                  const SizedBox(width: 8),
                ],
              ),
              body: SafeArea(
                child: wide
                    ? Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: PrecisionSurface(
                              child: NavigationRail(
                                extended: expanded,
                                selectedIndex: selectedIndex,
                                onDestinationSelected: (index) =>
                                    navigate(context, index),
                                destinations: const [
                                  NavigationRailDestination(
                                    icon: Icon(Icons.home_outlined),
                                    selectedIcon: Icon(Icons.home_rounded),
                                    label: Text('Home'),
                                  ),
                                  NavigationRailDestination(
                                    icon: Icon(Icons.grid_view_outlined),
                                    selectedIcon: Icon(Icons.grid_view_rounded),
                                    label: Text('Spaces'),
                                  ),
                                  NavigationRailDestination(
                                    icon: Icon(Icons.settings_outlined),
                                    selectedIcon: Icon(Icons.settings_rounded),
                                    label: Text('Settings'),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const VerticalDivider(width: 1),
                          Expanded(child: child),
                        ],
                      )
                    : child,
              ),
              bottomNavigationBar: wide
                  ? null
                  : SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: NavigationBar(
                            selectedIndex: selectedIndex,
                            onDestinationSelected: (index) =>
                                navigate(context, index),
                            destinations: const [
                              NavigationDestination(
                                icon: Icon(Icons.home_outlined),
                                selectedIcon: Icon(Icons.home_rounded),
                                label: 'Home',
                              ),
                              NavigationDestination(
                                icon: Icon(Icons.grid_view_outlined),
                                selectedIcon: Icon(Icons.grid_view_rounded),
                                label: 'Spaces',
                              ),
                              NavigationDestination(
                                icon: Icon(Icons.settings_outlined),
                                selectedIcon: Icon(Icons.settings_rounded),
                                label: 'Settings',
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
            );
          },
        ),
      ),
    );
  }
}
