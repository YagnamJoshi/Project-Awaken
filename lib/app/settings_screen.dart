import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/preferences.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text('Settings', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 20),
        Text('Appearance', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        theme.when(
          data: (mode) => Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Theme'),
                  const SizedBox(height: 8),
                  DropdownButton<ThemeMode>(
                    isExpanded: true,
                    value: mode,
                    items: ThemeMode.values
                        .map(
                          (item) => DropdownMenuItem(
                            value: item,
                            child: Text(switch (item) {
                              ThemeMode.system => 'System',
                              ThemeMode.light => 'Light',
                              ThemeMode.dark => 'Dark',
                            }),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        ref.read(themeProvider.notifier).select(value);
                      }
                    },
                  ),
                  const Text('Saved on this device.'),
                ],
              ),
            ),
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stack) => Card(
            child: ListTile(
              title: const Text('Could not load or save preferences'),
              trailing: TextButton(
                onPressed: () => ref.invalidate(themeProvider),
                child: const Text('Retry'),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
