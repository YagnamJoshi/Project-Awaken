import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:project_awaken/core/modules/module_registry.dart';
import 'package:project_awaken/core/shell_preferences.dart';

class MemoryShell extends ShellController {
  @override
  Future<ShellPreferences> build() async {
    return ShellPreferences();
  }

  @override
  Future<void> persist(ShellPreferences preferences) async {}
}

void main() {
  test('All module identifiers are unique', () {
    final ids = ModuleRegistry.spaces.map((space) => space.id).toSet();

    expect(ids.length, ModuleRegistry.spaces.length);
    expect(ids.length, 27);
  });

  test('Module search is case insensitive', () {
    final results = ModuleRegistry.search('FINANCE');

    expect(results.any((space) => space.id == 'finance'), true);
  });

  test('Preferences survive JSON serialization', () {
    final original = ShellPreferences(
      onboarded: true,
      name: 'Alex',
      homeMode: HomeMode.daily,
      accent: 3,
      compact: true,
      reducedMotion: true,
      textScale: 1.2,
      disabled: {'gaming'},
      favourites: {'finance', 'books'},
    );

    final restored = ShellPreferences.fromJson(
      jsonDecode(jsonEncode(original.toJson())) as Map<String, dynamic>,
    );

    expect(restored.toJson(), original.toJson());
  });

  test('Disabled modules do not appear in favourites', () {
    final preferences = ShellPreferences(
      disabled: {'finance'},
      favourites: {'finance', 'books'},
    );

    expect(preferences.favouriteSpaces.map((space) => space.id), ['books']);
  });

  test('Controller can enable and disable modules', () async {
    final container = ProviderContainer(
      overrides: [shellPreferencesProvider.overrideWith(MemoryShell.new)],
    );

    addTearDown(container.dispose);

    await container.read(shellPreferencesProvider.future);

    final controller = container.read(shellPreferencesProvider.notifier);

    await controller.toggleModule('gaming');

    expect(
      container.read(shellPreferencesProvider).requireValue.isEnabled('gaming'),
      false,
    );

    await controller.toggleModule('gaming');

    expect(
      container.read(shellPreferencesProvider).requireValue.isEnabled('gaming'),
      true,
    );
  });

  test('Controller retains latest preference changes', () async {
    final container = ProviderContainer(
      overrides: [shellPreferencesProvider.overrideWith(MemoryShell.new)],
    );

    addTearDown(container.dispose);

    await container.read(shellPreferencesProvider.future);

    final controller = container.read(shellPreferencesProvider.notifier);

    await Future.wait([
      controller.setAccent(2),
      controller.setName('Alex'),
      controller.setCompact(true),
    ]);

    final preferences = container.read(shellPreferencesProvider).requireValue;

    expect(preferences.accent, 2);
    expect(preferences.name, 'Alex');
    expect(preferences.compact, true);
  });
}
