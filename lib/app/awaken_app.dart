import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/preferences.dart';
import '../core/shell_preferences.dart';
import '../design_system/awaken_theme.dart';

import 'dashboard/home_screen.dart';
import 'dashboard/spaces_screen.dart';
import 'navigation/awaken_shell.dart';
import 'onboarding/onboarding_screen.dart';
import 'settings_screen.dart';

import 'navigation/quick_entry_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  Page<void> buildPage(
    BuildContext context,
    GoRouterState state,
    Widget child,
  ) {
    final preferences = ref.read(shellPreferencesProvider).asData?.value;

    final reducedMotion =
        preferences?.reducedMotion == true ||
        (MediaQuery.maybeOf(context)?.disableAnimations ?? false);

    if (reducedMotion) {
      return NoTransitionPage<void>(key: state.pageKey, child: child);
    }

    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 180),
      reverseTransitionDuration: const Duration(milliseconds: 150),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: child,
        );
      },
    );
  }

  final router = GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return AwakenShell(path: state.uri.path, child: child);
        },
        routes: [
          GoRoute(
            path: '/',
            pageBuilder: (context, state) =>
                buildPage(context, state, const HomeScreen()),
          ),
          GoRoute(
            path: '/spaces',
            pageBuilder: (context, state) =>
                buildPage(context, state, const SpacesScreen()),
          ),
          GoRoute(
            path: '/spaces/:id',
            pageBuilder: (context, state) => buildPage(
              context,
              state,
              SpaceDetailScreen(spaceId: state.pathParameters['id']!),
            ),
          ),
          GoRoute(
            path: '/settings',
            pageBuilder: (context, state) =>
                buildPage(context, state, const SettingsScreen()),
          ),

          GoRoute(
            path: '/quick/:type',
            pageBuilder: (context, state) => buildPage(
              context,
              state,
              QuickEntryScreen(type: state.pathParameters['type']!),
            ),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: FilledButton(
          onPressed: () => context.go('/'),
          child: const Text('Return to Home'),
        ),
      ),
    ),
  );

  ref.onDispose(router.dispose);

  return router;
});

class AwakenApp extends ConsumerWidget {
  const AwakenApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final preferences = ref.watch(shellPreferencesProvider);

    final settings = preferences.asData?.value;

    final accent = settings?.accent ?? 0;
    final compact = settings?.compact ?? false;
    final reducedMotion = settings?.reducedMotion ?? false;

    return MaterialApp.router(
      title: 'Project: Awaken',
      debugShowCheckedModeBanner: false,

      theme: awakenTheme(Brightness.light, accent: accent, compact: compact),

      darkTheme: awakenTheme(Brightness.dark, accent: accent, compact: compact),

      themeMode: themeMode.asData?.value ?? ThemeMode.system,

      themeAnimationDuration: reducedMotion
          ? Duration.zero
          : const Duration(milliseconds: 200),

      routerConfig: ref.watch(routerProvider),

      builder: (context, child) {
        final media = MediaQuery.of(context);

        return MediaQuery(
          data: media.copyWith(
            textScaler: TextScaler.linear(
              media.textScaler.scale(1) * (settings?.textScale ?? 1),
            ),
            disableAnimations: media.disableAnimations || reducedMotion,
          ),
          child: preferences.when(
            loading: () => const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
            error: (error, stack) => Scaffold(
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.error_outline_rounded, size: 48),
                      const SizedBox(height: 16),
                      const Text(
                        'Could not load or save your preferences.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: () {
                          ref.invalidate(shellPreferencesProvider);
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            data: (value) {
              if (!value.onboarded) {
                return Navigator(
                  key: const ValueKey('onboarding'),
                  onGenerateRoute: (_) => MaterialPageRoute<void>(
                    builder: (_) => const OnboardingScreen(),
                  ),
                );
              }

              return child ?? const SizedBox.shrink();
            },
          ),
        );
      },
    );
  }
}
