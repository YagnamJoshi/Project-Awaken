import 'package:flutter/material.dart';

import '../../core/modules/module_registry.dart';

class SpaceCard extends StatelessWidget {
  const SpaceCard({
    super.key,
    required this.space,
    required this.favourite,
    required this.onOpen,
    required this.onFavourite,
  });

  final SpaceDefinition space;
  final bool favourite;
  final VoidCallback onOpen;
  final VoidCallback onFavourite;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final dark = theme.brightness == Brightness.dark;

    final accent = dark
        ? space.color
        : Color.lerp(space.color, Colors.black, 0.35)!;

    return Card(
      margin: EdgeInsets.zero,
      color: Color.alphaBlend(
        space.color.withValues(alpha: dark ? 0.09 : 0.06),
        scheme.surfaceContainerLow,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(11),
                    decoration: BoxDecoration(
                      color: space.color.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(space.icon, color: accent, size: 24),
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: favourite
                        ? 'Remove ${space.name} from favourites'
                        : 'Favourite ${space.name}',
                    onPressed: onFavourite,
                    icon: Icon(
                      favourite
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      color: favourite ? accent : null,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                space.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 5),
              Text(
                space.available
                    ? 'Available'
                    : 'Planned · Stage ${space.stage}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ResponsiveSpaceGrid extends StatelessWidget {
  const ResponsiveSpaceGrid({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(1);

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: scale > 1.15 ? 310 : 245,
        mainAxisExtent: 150 + (scale - 1) * 70,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemCount: children.length,
      itemBuilder: (context, index) => children[index],
    );
  }
}
