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
  ];
}

ThemeData awakenTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
    seedColor: AwakenTokens.seed,
    brightness: brightness,
  );
  final base = ThemeData(useMaterial3: true, colorScheme: scheme);
  return base.copyWith(
    scaffoldBackgroundColor: scheme.surface,
    textTheme: base.textTheme.copyWith(
      headlineMedium: base.textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -0.8,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AwakenTokens.cardRadius),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}
