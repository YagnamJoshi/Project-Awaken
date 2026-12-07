import 'package:flutter/material.dart';

abstract final class AwakenTokens {
  static const seed = Color(0xFF2563EB);

  static const desktopBreakpoint = 850.0;
  static const cardRadius = 12.0;
  static const space = 16.0;

  static const accents = [
    Color(0xFF2563EB),
    Color(0xFF087F8C),
    Color(0xFFB45309),
    Color(0xFFBE185D),
    Color(0xFF16834B),
    Color(0xFF2563EB),
  ];

  static const accentNames = [
    'Cobalt',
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

  final dark = brightness == Brightness.dark;
  final scheme = ColorScheme.fromSeed(seedColor: seed, brightness: brightness)
      .copyWith(
        surface: dark ? const Color(0xFF0D0F12) : const Color(0xFFF8F9FA),
        surfaceContainerLow: dark ? const Color(0xFF16191F) : Colors.white,
        surfaceContainer: dark
            ? const Color(0xFF242933)
            : const Color(0xFFEFF1F4),
        outlineVariant: dark
            ? const Color(0xFF242933)
            : const Color(0xFFE6E8EC),
        onSurfaceVariant: dark
            ? const Color(0xFF9CA3AF)
            : const Color(0xFF6B7280),
        onSurface: dark ? const Color(0xFFF3F4F6) : const Color(0xFF111827),
      );

  final base = ThemeData(useMaterial3: true, colorScheme: scheme);

  return base.copyWith(
    scaffoldBackgroundColor: scheme.surface,
    extensions: const [PrecisionTokens()],

    visualDensity: compact ? VisualDensity.compact : VisualDensity.standard,

    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),

    textTheme: base.textTheme.copyWith(
      headlineLarge: base.textTheme.headlineLarge?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.6,
      ),
      headlineMedium: base.textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
        fontSize: 26,
        letterSpacing: -0.5,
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
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.5)),
        borderRadius: BorderRadius.circular(AwakenTokens.cardRadius),
      ),
    ),

    navigationBarTheme: NavigationBarThemeData(
      elevation: 0,
      backgroundColor: scheme.surfaceContainer,
      indicatorColor: scheme.secondaryContainer,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
    ),

    dialogTheme: DialogThemeData(
      backgroundColor: scheme.surfaceContainerLow,
      surfaceTintColor: Colors.transparent,
      elevation: 2,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      titleTextStyle: base.textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
        color: scheme.onSurface,
      ),
      contentTextStyle: base.textTheme.bodyMedium?.copyWith(
        color: scheme.onSurface,
      ),
    ),
    tabBarTheme: TabBarThemeData(
      indicatorSize: TabBarIndicatorSize.label,
      indicator: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(8),
      ),
      labelColor: scheme.primary,
      unselectedLabelColor: scheme.onSurfaceVariant,
      dividerColor: Colors.transparent,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: scheme.surfaceContainerLow,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: scheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: scheme.primary, width: 2),
      ),
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(48, 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),

    dividerTheme: DividerThemeData(color: scheme.outlineVariant, thickness: 1),
  );
}

@immutable
class PrecisionTokens extends ThemeExtension<PrecisionTokens> {
  const PrecisionTokens();
  double get gap => 12;
  double get inset => 16;
  double get radius => 16;
  double get ringStroke => 5;
  Duration get motion => const Duration(milliseconds: 220);
  TextStyle digits(BuildContext context) =>
      Theme.of(context).textTheme.headlineLarge!.copyWith(
        fontFeatures: const [FontFeature.tabularFigures()],
        fontWeight: FontWeight.w400,
      );
  @override
  PrecisionTokens copyWith() => this;
  @override
  PrecisionTokens lerp(covariant PrecisionTokens? other, double t) => this;
  static PrecisionTokens of(BuildContext context) =>
      Theme.of(context).extension<PrecisionTokens>() ?? const PrecisionTokens();
}
