import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../shell_preferences.dart';

class QuickAction {
  const QuickAction({
    required this.id,
    required this.moduleId,
    required this.label,
    required this.icon,
    required this.route,
  });

  final String id;
  final String moduleId;
  final String label;
  final IconData icon;
  final String route;
}

/// Feature modules will contribute implemented actions here.
final registeredQuickActionsProvider = Provider<List<QuickAction>>(
  (ref) => const [],
);

final availableQuickActionsProvider = Provider<List<QuickAction>>((ref) {
  final preferences = ref.watch(shellPreferencesProvider).asData?.value;

  if (preferences == null) return const [];

  return ref.watch(registeredQuickActionsProvider).where((action) {
    return preferences.isEnabled(action.moduleId);
  }).toList();
});

Future<void> openQuickAdd(
  BuildContext context,
  List<QuickAction> actions,
) async {
  if (actions.isEmpty) return;

  final route = await showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      child: ListView(
        shrinkWrap: true,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              'Quick Add',
              style: Theme.of(sheetContext).textTheme.titleLarge,
            ),
          ),
          ...actions.map(
            (action) => ListTile(
              leading: Icon(action.icon),
              title: Text(action.label),
              onTap: () => Navigator.pop(sheetContext, action.route),
            ),
          ),
        ],
      ),
    ),
  );

  if (route != null && context.mounted) {
    context.go(route);
  }
}
