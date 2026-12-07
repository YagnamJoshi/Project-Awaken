import 'package:flutter/material.dart';
import '../design_system/awaken_theme.dart';
import '../design_system/feature_tile.dart';

class FoundationScreen extends StatelessWidget {
  const FoundationScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 900
            ? 3
            : width >= 560
            ? 2
            : 1;
        final tileWidth =
            (width.clamp(0.0, 1200.0).toDouble() - 48 - (columns - 1) * 12) /
            columns;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1152),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'PROJECT / 01',
                          style: TextStyle(
                            color: scheme.onPrimaryContainer,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Your life. Your space.',
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(color: scheme.onPrimaryContainer),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'A private, offline-first foundation for the things that matter.',
                          style: TextStyle(color: scheme.onPrimaryContainer),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Foundation',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      SizedBox(
                        width: tileWidth,
                        child: FeatureTile(
                          title: 'Your appearance',
                          description:
                              'Choose light, dark or system theme in Settings.',
                          icon: Icons.palette_outlined,
                          color: AwakenTokens.accents[0],
                        ),
                      ),
                      SizedBox(
                        width: tileWidth,
                        child: FeatureTile(
                          title: 'Local by design',
                          description:
                              'Theme preferences stay on this device. Core data storage arrives in Stage 3.',
                          icon: Icons.shield_outlined,
                          color: AwakenTokens.accents[1],
                        ),
                      ),
                      SizedBox(
                        width: tileWidth,
                        child: FeatureTile(
                          title: 'Built to grow',
                          description:
                              'Independent spaces will arrive in later stages.',
                          icon: Icons.grid_view_rounded,
                          color: AwakenTokens.accents[2],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Development build • 0.1.0',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
