import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'modules/module_registry.dart';
import 'preferences.dart';

enum HomeMode { dashboard, daily, spaces }

class ShellPreferences {
  ShellPreferences({
    this.onboarded = false,
    this.name = '',
    this.homeMode = HomeMode.dashboard,
    this.accent = 0,
    this.compact = false,
    this.reducedMotion = false,
    this.textScale = 1.0,
    this.sidebarExpanded = true,
    this.showOverview = true,
    Set<String>? disabled,
    Set<String>? favourites,
  }) : disabled = Set.unmodifiable(disabled ?? {}),
       favourites = Set.unmodifiable(
         favourites ?? {'planner', 'habits', 'goals'},
       );

  final bool onboarded;
  final String name;
  final HomeMode homeMode;
  final int accent;
  final bool compact;
  final bool reducedMotion;
  final double textScale;
  final bool sidebarExpanded;
  final bool showOverview;
  final Set<String> disabled;
  final Set<String> favourites;

  bool isEnabled(String id) => !disabled.contains(id);

  List<SpaceDefinition> get enabledSpaces =>
      ModuleRegistry.spaces.where((space) => isEnabled(space.id)).toList();

  List<SpaceDefinition> get favouriteSpaces =>
      enabledSpaces.where((space) => favourites.contains(space.id)).toList();

  ShellPreferences copyWith({
    bool? onboarded,
    String? name,
    HomeMode? homeMode,
    int? accent,
    bool? compact,
    bool? reducedMotion,
    double? textScale,
    bool? sidebarExpanded,
    bool? showOverview,
    Set<String>? disabled,
    Set<String>? favourites,
  }) {
    return ShellPreferences(
      onboarded: onboarded ?? this.onboarded,
      name: name ?? this.name,
      homeMode: homeMode ?? this.homeMode,
      accent: accent ?? this.accent,
      compact: compact ?? this.compact,
      reducedMotion: reducedMotion ?? this.reducedMotion,
      textScale: textScale ?? this.textScale,
      sidebarExpanded: sidebarExpanded ?? this.sidebarExpanded,
      showOverview: showOverview ?? this.showOverview,
      disabled: disabled ?? this.disabled,
      favourites: favourites ?? this.favourites,
    );
  }

  Map<String, dynamic> toJson() => {
    'version': 1,
    'onboarded': onboarded,
    'name': name,
    'homeMode': homeMode.name,
    'accent': accent,
    'compact': compact,
    'reducedMotion': reducedMotion,
    'textScale': textScale,
    'sidebarExpanded': sidebarExpanded,
    'showOverview': showOverview,
    'disabled': disabled.toList(),
    'favourites': favourites.toList(),
  };

  factory ShellPreferences.fromJson(Map<String, dynamic> json) {
    return ShellPreferences(
      onboarded: json['onboarded'] == true,
      name: json['name'] as String? ?? '',
      homeMode: HomeMode.values.firstWhere(
        (mode) => mode.name == json['homeMode'],
        orElse: () => HomeMode.dashboard,
      ),
      accent: (json['accent'] as int? ?? 0).clamp(0, 5).toInt(),
      compact: json['compact'] == true,
      reducedMotion: json['reducedMotion'] == true,
      textScale: (json['textScale'] as num? ?? 1.0)
          .toDouble()
          .clamp(0.9, 1.3)
          .toDouble(),
      sidebarExpanded: json['sidebarExpanded'] != false,
      showOverview: json['showOverview'] != false,
      disabled: (json['disabled'] as List?)?.whereType<String>().toSet(),
      favourites: (json['favourites'] as List?)?.whereType<String>().toSet(),
    );
  }
}

final shellPreferencesProvider =
    AsyncNotifierProvider<ShellController, ShellPreferences>(
      ShellController.new,
    );

class ShellController extends AsyncNotifier<ShellPreferences> {
  static const storageKey = 'awaken.shell.v1';

  Future<void> _pendingWrite = Future.value();
  int _revision = 0;

  @override
  Future<ShellPreferences> build() async {
    final backend = ref.watch(preferencesProvider).backend;
    final raw = await backend.getString(storageKey);

    if (raw == null) return ShellPreferences();

    return ShellPreferences.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> persist(ShellPreferences preferences) {
    return ref
        .read(preferencesProvider)
        .backend
        .setString(storageKey, jsonEncode(preferences.toJson()));
  }

  Future<void> updatePreferences(
    ShellPreferences Function(ShellPreferences) transform,
  ) async {
    final current = state.asData?.value;
    if (current == null) return;

    final next = transform(current);
    final revision = ++_revision;

    // Update the interface immediately.
    state = AsyncData(next);

    // Serialize disk writes so rapid changes cannot arrive out of order.
    final write = _pendingWrite.then((_) => persist(next));

    _pendingWrite = write.then<void>(
      (_) {},
      onError: (Object error, StackTrace stack) {},
    );

    try {
      await write;
    } catch (error, stack) {
      if (revision == _revision) {
        state = AsyncError(error, stack);
      }
    }
  }

  Future<void> completeOnboarding(String name) {
    return updatePreferences(
      (p) => p.copyWith(onboarded: true, name: name.trim()),
    );
  }

  Future<void> toggleModule(String id) {
    if (ModuleRegistry.find(id) == null) return Future.value();

    return updatePreferences((p) {
      final disabled = {...p.disabled};

      if (!disabled.remove(id)) {
        disabled.add(id);
      }

      return p.copyWith(disabled: disabled);
    });
  }

  Future<void> toggleFavourite(String id) {
    if (ModuleRegistry.find(id) == null) return Future.value();

    return updatePreferences((p) {
      final favourites = {...p.favourites};

      if (!favourites.remove(id)) {
        favourites.add(id);
      }

      return p.copyWith(favourites: favourites);
    });
  }

  Future<void> setHomeMode(HomeMode mode) =>
      updatePreferences((p) => p.copyWith(homeMode: mode));

  Future<void> setAccent(int accent) =>
      updatePreferences((p) => p.copyWith(accent: accent));

  Future<void> setCompact(bool value) =>
      updatePreferences((p) => p.copyWith(compact: value));

  Future<void> setReducedMotion(bool value) =>
      updatePreferences((p) => p.copyWith(reducedMotion: value));

  Future<void> setTextScale(double value) =>
      updatePreferences((p) => p.copyWith(textScale: value));

  Future<void> setName(String value) =>
      updatePreferences((p) => p.copyWith(name: value.trim()));

  Future<void> toggleSidebar() =>
      updatePreferences((p) => p.copyWith(sidebarExpanded: !p.sidebarExpanded));

  Future<void> setShowOverview(bool value) =>
      updatePreferences((p) => p.copyWith(showOverview: value));
}
