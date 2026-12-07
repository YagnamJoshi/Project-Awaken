import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PreferencesStore {
  PreferencesStore(this.backend);
  final SharedPreferencesAsync backend;
  Future<ThemeMode> load() async {
    final value = await backend.getString('awaken.theme');
    return ThemeMode.values.firstWhere(
      (mode) => mode.name == value,
      orElse: () => ThemeMode.system,
    );
  }

  Future<void> save(ThemeMode mode) =>
      backend.setString('awaken.theme', mode.name);
}

final preferencesProvider = Provider<PreferencesStore>(
  (ref) => throw StateError('Preferences not initialized'),
);
final themeProvider = AsyncNotifierProvider<ThemeController, ThemeMode>(
  ThemeController.new,
);

class ThemeController extends AsyncNotifier<ThemeMode> {
  @override
  Future<ThemeMode> build() => ref.watch(preferencesProvider).load();
  Future<void> select(ThemeMode mode) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(preferencesProvider).save(mode);
      return mode;
    });
  }
}
