import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/modules/module_registry.dart';
import '../core/preferences.dart';
import '../core/shell_preferences.dart';
import '../design_system/awaken_theme.dart';
import 'data_center/data_center_screen.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              'Settings',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
          const TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [
              Tab(text: 'Appearance'),
              Tab(text: 'Spaces'),
              Tab(text: 'General'),
            ],
          ),
          const Expanded(
            child: TabBarView(
              children: [
                AppearanceSettings(),
                ModuleSettings(),
                GeneralSettings(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsSection extends StatelessWidget {
  const SettingsSection({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 12, 4, 10),
          child: Text(title, style: Theme.of(context).textTheme.titleMedium),
        ),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(children: children),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

class AppearanceSettings extends ConsumerWidget {
  const AppearanceSettings({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(shellPreferencesProvider).requireValue;

    final theme = ref.watch(themeProvider);
    final controller = ref.read(shellPreferencesProvider.notifier);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SettingsSection(
          title: 'Theme',
          children: [
            theme.when(
              data: (mode) => Padding(
                padding: const EdgeInsets.all(12),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: ThemeMode.values.map((item) {
                    return ChoiceChip(
                      avatar: Icon(switch (item) {
                        ThemeMode.system => Icons.settings_brightness,
                        ThemeMode.light => Icons.light_mode_outlined,
                        ThemeMode.dark => Icons.dark_mode_outlined,
                      }),
                      label: Text(switch (item) {
                        ThemeMode.system => 'System',
                        ThemeMode.light => 'Light',
                        ThemeMode.dark => 'Dark',
                      }),
                      selected: mode == item,
                      onSelected: (_) {
                        ref.read(themeProvider.notifier).select(item);
                      },
                    );
                  }).toList(),
                ),
              ),
              loading: () => const Padding(
                padding: EdgeInsets.all(20),
                child: CircularProgressIndicator(),
              ),
              error: (_, _) => ListTile(
                title: const Text('Could not load theme'),
                trailing: TextButton(
                  onPressed: () => ref.invalidate(themeProvider),
                  child: const Text('Retry'),
                ),
              ),
            ),
          ],
        ),
        SettingsSection(
          title: 'Accent colour',
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Wrap(
                spacing: 14,
                runSpacing: 14,
                children: List.generate(
                  AwakenTokens.accents.length,
                  (index) => SizedBox(
                    width: 80,
                    child: Column(
                      children: [
                        Semantics(
                          selected: preferences.accent == index,
                          button: true,
                          label: AwakenTokens.accentNames[index],
                          child: Tooltip(
                            message: AwakenTokens.accentNames[index],
                            child: InkWell(
                              borderRadius: BorderRadius.circular(30),
                              onTap: () => controller.setAccent(index),
                              child: Container(
                                width: 54,
                                height: 54,
                                decoration: BoxDecoration(
                                  color: AwakenTokens.accents[index],
                                  shape: BoxShape.circle,
                                ),
                                child: preferences.accent == index
                                    ? const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                      )
                                    : null,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          AwakenTokens.accentNames[index],
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        SettingsSection(
          title: 'Display',
          children: [
            SwitchListTile(
              title: const Text('Compact mode'),
              subtitle: const Text('Reduce component spacing'),
              value: preferences.compact,
              onChanged: controller.setCompact,
            ),
            SwitchListTile(
              title: const Text('Reduced motion'),
              subtitle: const Text('Reduce application transitions'),
              value: preferences.reducedMotion,
              onChanged: controller.setReducedMotion,
            ),
            ListTile(
              title: const Text('Text size'),
              trailing: Text('${(preferences.textScale * 100).round()}%'),
            ),
            Slider(
              value: preferences.textScale,
              min: 0.9,
              max: 1.3,
              divisions: 4,
              label: '${(preferences.textScale * 100).round()}%',
              onChanged: controller.setTextScale,
            ),
          ],
        ),
      ],
    );
  }
}

class ModuleSettings extends ConsumerWidget {
  const ModuleSettings({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(shellPreferencesProvider).requireValue;

    final controller = ref.read(shellPreferencesProvider.notifier);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          '${preferences.enabledSpaces.length} of '
          '${ModuleRegistry.spaces.length} Spaces enabled',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        const Text(
          'Disabling a Space hides it from your launcher. '
          'It does not delete its records.',
        ),
        const SizedBox(height: 16),
        ...SpaceGroup.values.map(
          (group) => SettingsSection(
            title: group.label,
            children: ModuleRegistry.spaces
                .where((space) => space.group == group)
                .map(
                  (space) => ListTile(
                    leading: Icon(space.icon, color: space.color),
                    title: Text(space.name),
                    subtitle: Text(
                      space.available
                          ? 'Available'
                          : 'Planned Â· Stage ${space.stage}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Favourite ${space.name}',
                          onPressed: () => controller.toggleFavourite(space.id),
                          icon: Icon(
                            preferences.favourites.contains(space.id)
                                ? Icons.star_rounded
                                : Icons.star_outline,
                          ),
                        ),
                        Switch(
                          value: preferences.isEnabled(space.id),
                          onChanged: (_) => controller.toggleModule(space.id),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}

class GeneralSettings extends ConsumerWidget {
  const GeneralSettings({super.key});

  Future<void> editName(
    BuildContext context,
    WidgetRef ref,
    String currentName,
  ) async {
    final result = await showDialog<String>(
      context: context,
      builder: (_) => EditNameDialog(initialName: currentName),
    );

    if (result != null && context.mounted) {
      await ref.read(shellPreferencesProvider.notifier).setName(result);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(shellPreferencesProvider).requireValue;

    final controller = ref.read(shellPreferencesProvider.notifier);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SettingsSection(
          title: 'Your profile',
          children: [
            ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person_outline)),
              title: Text(
                preferences.name.isEmpty ? 'Your profile' : preferences.name,
              ),
              subtitle: const Text('Local profile'),
              trailing: IconButton(
                tooltip: 'Edit name',
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => editName(context, ref, preferences.name),
              ),
            ),
          ],
        ),
        SettingsSection(
          title: 'Homepage',
          children: [
            ListTile(
              title: const Text('Default homepage mode'),
              subtitle: DropdownButton<HomeMode>(
                isExpanded: true,
                value: preferences.homeMode,
                items: HomeMode.values.map((mode) {
                  return DropdownMenuItem(
                    value: mode,
                    child: Text(switch (mode) {
                      HomeMode.dashboard => 'Dashboard',
                      HomeMode.daily => 'Daily',
                      HomeMode.spaces => 'Spaces',
                    }),
                  );
                }).toList(),
                onChanged: (mode) {
                  if (mode != null) controller.setHomeMode(mode);
                },
              ),
            ),
            SwitchListTile(
              title: const Text('Dashboard overview'),
              subtitle: const Text('Show Space and favourite counts'),
              value: preferences.showOverview,
              onChanged: controller.setShowOverview,
            ),
          ],
        ),

        SettingsSection(
          title: 'Data and privacy',
          children: [
            ListTile(
              leading: const Icon(Icons.storage_rounded),
              title: const Text('Data Centre'),
              subtitle: const Text(
                'Local database, backups and device information',
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const DataCenterScreen(),
                  ),
                );
              },
            ),
          ],
        ),
        const SettingsSection(
          title: 'About AWAKEN',
          children: [
            ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('Version 0.7.2'),
              subtitle: Text('Open-source Life OS'),
            ),
            ListTile(
              leading: Icon(Icons.storage_outlined),
              title: Text('Local preferences'),
              subtitle: Text(
                'Core records and device synchronization '
                'are scheduled for Stage 3.',
              ),
            ),
            ListTile(
              leading: Icon(Icons.gavel_rounded),
              title: Text('Apache License 2.0'),
            ),
          ],
        ),
      ],
    );
  }
}

class EditNameDialog extends StatefulWidget {
  const EditNameDialog({super.key, required this.initialName});

  final String initialName;

  @override
  State<EditNameDialog> createState() => _EditNameDialogState();
}

class _EditNameDialogState extends State<EditNameDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit your name'),
      content: TextField(
        controller: _controller,
        maxLength: 60,
        autofocus: true,
        decoration: const InputDecoration(labelText: 'Name'),
        onSubmitted: (value) => Navigator.pop(context, value.trim()),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _controller.text.trim()),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
