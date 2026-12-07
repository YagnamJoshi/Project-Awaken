import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../core/preferences.dart';
import '../design_system/awaken_theme.dart';
import 'foundation_screen.dart';
import 'settings_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    routes: [
      ShellRoute(
        builder: (context, state, child) =>
            AwakenFrame(path: state.uri.path, child: child),
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const FoundationScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

class AwakenApp extends ConsumerWidget {
  const AwakenApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    return MaterialApp.router(
      title: 'Project: Awaken',
      debugShowCheckedModeBanner: false,
      theme: awakenTheme(Brightness.light),
      darkTheme: awakenTheme(Brightness.dark),
      themeMode: theme.asData?.value ?? ThemeMode.system,
      routerConfig: ref.watch(routerProvider),
    );
  }
}

class AwakenFrame extends StatelessWidget {
  const AwakenFrame({super.key, required this.path, required this.child});
  final String path;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final selected = path == '/settings' ? 1 : 0;
    void navigate(int index) => context.go(index == 0 ? '/' : '/settings');
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= AwakenTokens.desktopBreakpoint;
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'AWAKEN',
              style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2),
            ),
          ),
          body: SafeArea(
            child: wide
                ? Row(
                    children: [
                      NavigationRail(
                        extended: constraints.maxWidth >= 1100,
                        selectedIndex: selected,
                        onDestinationSelected: navigate,
                        destinations: const [
                          NavigationRailDestination(
                            icon: Icon(Icons.home_outlined),
                            selectedIcon: Icon(Icons.home),
                            label: Text('Home'),
                          ),
                          NavigationRailDestination(
                            icon: Icon(Icons.settings_outlined),
                            selectedIcon: Icon(Icons.settings),
                            label: Text('Settings'),
                          ),
                        ],
                      ),
                      const VerticalDivider(width: 1),
                      Expanded(child: child),
                    ],
                  )
                : child,
          ),
          bottomNavigationBar: wide
              ? null
              : NavigationBar(
                  selectedIndex: selected,
                  onDestinationSelected: navigate,
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home),
                      label: 'Home',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.settings_outlined),
                      selectedIcon: Icon(Icons.settings),
                      label: 'Settings',
                    ),
                  ],
                ),
        );
      },
    );
  }
}
