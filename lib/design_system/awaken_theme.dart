import 'package:flutter/material.dart';

abstract final class AwakenTokens {
  static const seed = Color(0xFF6558D3);

  static const desktopBreakpoint = 850.0;
  static const cardRadius = 24.0;
  static const space = 16.0;

  static const accents = [
    Color(0xFF6558D3),
    Color(0xFF087F8C),
    Color(0xFFB45309),
    Color(0xFFBE185D),
    Color(0xFF16834B),
    Color(0xFF2563EB),
  ];

  static const accentNames = [
    'Amethyst',
    'Ocean',
    'Sunset',
    'Rose',
    'Forest',
    'Sapphire',
  ];
}

ThemeData awakenTheme(
  Brightness brightness, {
  int accent = 0,
  bool compact = false,
}) {
  final seed = AwakenTokens
      .accents[accent.clamp(0, AwakenTokens.accents.length - 1).toInt()];

  final scheme = ColorScheme.fromSeed(seedColor: seed, brightness: brightness);

  final base = ThemeData(useMaterial3: true, colorScheme: scheme);

  return base.copyWith(
    scaffoldBackgroundColor: scheme.surface,

    visualDensity: compact ? VisualDensity.compact : VisualDensity.standard,

    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),

    textTheme: base.textTheme.copyWith(
      headlineLarge: base.textTheme.headlineLarge?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -1.2,
      ),
      headlineMedium: base.textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -0.8,
      ),
      titleLarge: base.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
      ),
      titleMedium: base.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    ),

    cardTheme: CardThemeData(
      elevation: 0,
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AwakenTokens.cardRadius),
      ),
    ),

    navigationBarTheme: NavigationBarThemeData(
      elevation: 0,
      backgroundColor: scheme.surfaceContainer,
      indicatorColor: scheme.secondaryContainer,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: scheme.surfaceContainerLow,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(48, 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),

    dividerTheme: DividerThemeData(color: scheme.outlineVariant, thickness: 1),
  );
}
