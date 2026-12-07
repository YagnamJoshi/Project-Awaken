import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/modules/module_registry.dart';
import '../../core/shell_preferences.dart';

class SearchDestination {
  const SearchDestination({
    required this.title,
    required this.subtitle,
    required this.path,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final String path;
  final IconData icon;
}

Future<void> openGlobalSearch(
  BuildContext context,
  ShellPreferences preferences,
) async {
  final result = await showDialog<String>(
    context: context,
    builder: (_) => GlobalSearchDialog(preferences: preferences),
  );

  if (result != null && context.mounted) {
    context.go(result);
  }
}

class GlobalSearchDialog extends StatefulWidget {
  const GlobalSearchDialog({super.key, required this.preferences});

  final ShellPreferences preferences;

  @override
  State<GlobalSearchDialog> createState() => _GlobalSearchDialogState();
}

class _GlobalSearchDialogState extends State<GlobalSearchDialog> {
  String _query = '';

  List<SearchDestination> get results {
    final query = _query.trim().toLowerCase();

    const core = [
      SearchDestination(
        title: 'Home',
        subtitle: 'Personal homepage',
        path: '/',
        icon: Icons.home_outlined,
      ),
      SearchDestination(
        title: 'Spaces',
        subtitle: 'Application launcher',
        path: '/spaces',
        icon: Icons.grid_view_rounded,
      ),
      SearchDestination(
        title: 'Settings',
        subtitle: 'Application configuration',
        path: '/settings',
        icon: Icons.settings_outlined,
      ),
    ];

    return [
      ...core.where(
        (item) =>
            '${item.title} ${item.subtitle}'.toLowerCase().contains(query),
      ),
      ...ModuleRegistry.search(query)
          .where((space) => widget.preferences.isEnabled(space.id))
          .map(
            (space) => SearchDestination(
              title: space.name,
              subtitle: space.available
                  ? space.description
                  : 'Planned · Stage ${space.stage}',
              path: '/spaces/${space.id}',
              icon: space.icon,
            ),
          ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final destinations = results;

    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520, maxHeight: 480),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                autofocus: true,
                onChanged: (value) {
                  setState(() => _query = value);
                },
                onSubmitted: (_) {
                  if (destinations.isNotEmpty) {
                    Navigator.pop(context, destinations.first.path);
                  }
                },
                decoration: const InputDecoration(
                  hintText: 'Search AWAKEN...',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: destinations.isEmpty
                    ? const Center(child: Text('No matching destinations'))
                    : ListView.builder(
                        itemCount: destinations.length,
                        itemBuilder: (context, index) {
                          final item = destinations[index];

                          return ListTile(
                            leading: Icon(item.icon),
                            title: Text(item.title),
                            subtitle: Text(item.subtitle),
                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              size: 14,
                            ),
                            onTap: () => Navigator.pop(context, item.path),
                          );
                        },
                      ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
