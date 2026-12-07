import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/awaken_database.dart';
import '../../core/scheduling/date_utils.dart';
import 'planner_repository.dart';
import 'task_editor.dart';
import '../../design_system/components/awaken_metrics.dart';

class PlannerScreen extends ConsumerStatefulWidget {
  const PlannerScreen({super.key});

  @override
  ConsumerState<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends ConsumerState<PlannerScreen> {
  String _search = '';
  String? _priority;

  bool _active(PlannerTask task) {
    return task.status != 'done' && task.status != 'archived';
  }

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(plannerTasksProvider);

    final theme = Theme.of(context);

    return DefaultTabController(
      length: 7,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Row(
              children: [
                Expanded(
                  child: Text('Planner', style: theme.textTheme.headlineMedium),
                ),
                FilledButton.icon(
                  onPressed: () => openTaskEditor(context),
                  icon: const Icon(Icons.add),
                  label: const Text('New task'),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: (value) {
                      setState(() => _search = value);
                    },
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: 'Search tasks',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                PopupMenuButton<String>(
                  tooltip: 'Filter priority',
                  icon: Icon(
                    Icons.filter_list,
                    color: _priority == null ? null : theme.colorScheme.primary,
                  ),
                  onSelected: (value) {
                    setState(() {
                      _priority = value == 'all' ? null : value;
                    });
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(
                      value: 'all',
                      child: Text('All priorities'),
                    ),
                    ...ScheduleOptions.priorities.map(
                      (value) => PopupMenuItem(
                        value: value,
                        child: Text(ScheduleOptions.label(value)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [
              Tab(text: 'Today'),
              Tab(text: 'Inbox'),
              Tab(text: 'Upcoming'),
              Tab(text: 'All'),
              Tab(text: 'Board'),
              Tab(text: 'History'),
              Tab(text: 'Statistics'),
            ],
          ),
          Expanded(
            child: tasks.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, _) => Center(
                child: FilledButton(
                  onPressed: () {
                    ref.invalidate(plannerTasksProvider);
                  },
                  child: const Text('Retry loading tasks'),
                ),
              ),
              data: (records) {
                final today = ScheduleDates.encode(DateTime.now());

                final filtered = records.where((task) {
                  final searchable =
                      '${task.title} ${task.notes} '
                              '${task.category} ${task.tagsJson}'
                          .toLowerCase();

                  return searchable.contains(_search.toLowerCase().trim()) &&
                      (_priority == null || task.priority == _priority);
                }).toList();

                final active = filtered.where(_active).toList();

                return TabBarView(
                  children: [
                    TaskList(
                      tasks: active.where((task) {
                        return task.scheduledDate == today ||
                            (task.dueDate != null &&
                                task.dueDate!.compareTo(today) <= 0);
                      }).toList(),
                      emptyText: 'Nothing due or scheduled today',
                    ),
                    TaskList(
                      tasks: active.where((task) {
                        return task.scheduledDate == null &&
                            task.dueDate == null;
                      }).toList(),
                      emptyText: 'Your inbox is clear',
                    ),
                    TaskList(
                      tasks: active.where((task) {
                        return (task.scheduledDate != null &&
                                task.scheduledDate!.compareTo(today) > 0) ||
                            (task.dueDate != null &&
                                task.dueDate!.compareTo(today) > 0);
                      }).toList(),
                      emptyText: 'No upcoming tasks',
                    ),
                    TaskList(
                      tasks: active,
                      emptyText: 'Create your first task',
                    ),
                    TaskBoard(tasks: filtered),
                    TaskList(
                      tasks: filtered.where((task) {
                        return !_active(task);
                      }).toList(),
                      emptyText: 'No completed or archived tasks',
                    ),
                    PlannerStatistics(tasks: records),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class TaskList extends StatelessWidget {
  const TaskList({super.key, required this.tasks, required this.emptyText});

  final List<PlannerTask> tasks;
  final String emptyText;

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.task_alt_rounded,
              size: 56,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 14),
            Text(emptyText, textAlign: TextAlign.center),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: tasks.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (_, index) => TaskTile(task: tasks[index]),
    );
  }
}

class TaskTile extends ConsumerWidget {
  const TaskTile({super.key, required this.task});

  final PlannerTask task;

  Color get priorityColor => switch (task.priority) {
    'urgent' => Colors.redAccent,
    'high' => Colors.orange,
    'low' => Colors.blueGrey,
    _ => Colors.indigoAccent,
  };

  Future<void> _perform(
    BuildContext context,
    Future<void> Function() action,
  ) async {
    try {
      await action();
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Could not update the task. '
              'Reload its current revision.',
            ),
          ),
        );
      }
    }
  }

  Future<void> _delete(
    BuildContext context,
    PlannerRepository repository,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete task?'),
        content: Text(task.title),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await _perform(context, () => repository.remove(task));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repository = ref.read(plannerRepositoryProvider);

    final completed = task.status == 'done';

    final checklist = jsonDecode(task.checklistJson) as List;

    final checklistDone = checklist
        .where((item) => item['done'] == true)
        .length;

    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        leading: IconButton(
          tooltip: completed ? 'Reopen task' : 'Complete task',
          color: priorityColor,
          icon: Icon(
            completed
                ? Icons.check_circle_rounded
                : Icons.radio_button_unchecked,
          ),
          onPressed:
              task.status == 'archived' ||
                  (completed && task.recurrence != 'none')
              ? null
              : () => _perform(
                  context,
                  () => repository.changeStatus(
                    task,
                    completed ? 'todo' : 'done',
                  ),
                ),
        ),
        title: Text(
          task.title,
          style: TextStyle(
            decoration: completed ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Wrap(
            spacing: 10,
            runSpacing: 4,
            children: [
              Text(task.category),
              Text(
                ScheduleOptions.label(task.priority),
                style: TextStyle(color: priorityColor),
              ),
              if (task.dueDate != null) Text('Due ${task.dueDate}'),
              if (checklist.isNotEmpty)
                Text('$checklistDone/${checklist.length} items'),
              if (task.recurrence != 'none')
                Text(ScheduleOptions.label(task.recurrence)),
            ],
          ),
        ),
        onTap: () => openTaskEditor(context, task: task),
        trailing: PopupMenuButton<String>(
          onSelected: (action) async {
            if (action == 'edit') {
              await openTaskEditor(context, task: task);
            } else if (action == 'delete') {
              await _delete(context, repository);
            } else if (action == 'duplicate') {
              await _perform(context, () => repository.duplicate(task));
            } else {
              await _perform(
                context,
                () => repository.changeStatus(task, action),
              );
            }
          },
          itemBuilder: (_) => [
            const PopupMenuItem(value: 'edit', child: Text('Edit')),
            if (task.status != 'done' && task.status != 'archived')
              const PopupMenuItem(
                value: 'in_progress',
                child: Text('Move to in progress'),
              ),
            if (task.recurrence == 'none')
              const PopupMenuItem(value: 'todo', child: Text('Move to to do')),
            const PopupMenuItem(value: 'duplicate', child: Text('Duplicate')),
            const PopupMenuItem(value: 'archived', child: Text('Archive')),
            const PopupMenuItem(value: 'delete', child: Text('Delete')),
          ],
        ),
      ),
    );
  }
}

class TaskBoard extends StatelessWidget {
  const TaskBoard({super.key, required this.tasks});

  final List<PlannerTask> tasks;

  @override
  Widget build(BuildContext context) {
    const columns = ['todo', 'in_progress', 'done'];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth >= 1000
            ? (constraints.maxWidth - 48) / 3
            : 290.0;

        return ListView(
          padding: const EdgeInsets.all(12),
          scrollDirection: Axis.horizontal,
          children: columns.map((status) {
            final records = tasks
                .where((task) => task.status == status)
                .toList();

            return SizedBox(
              width: width,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      '${ScheduleOptions.label(status)} '
                      '(${records.length})',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  Expanded(
                    child: TaskList(tasks: records, emptyText: 'No tasks'),
                  ),
                ],
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class PlannerStatistics extends StatelessWidget {
  const PlannerStatistics({super.key, required this.tasks});
  final List<PlannerTask> tasks;
  @override
  Widget build(BuildContext context) {
    final done = tasks.where((t) => t.status == 'done').length;
    final archived = tasks.where((t) => t.status == 'archived').length;
    final active = tasks.length - done - archived;
    final total = active + done;
    final rate = total == 0 ? 0.0 : done / total;
    final estimated = tasks.fold<int>(0, (s, t) => s + t.estimatedMinutes);
    final actual = tasks.fold<int>(0, (s, t) => s + t.actualMinutes);
    final categories = <String, int>{};
    for (final t in tasks) {
      final key = t.category.trim().isEmpty ? 'Uncategorized' : t.category;
      categories.update(key, (v) => v + 1, ifAbsent: () => 1);
    }
    final sorted = categories.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Your productivity', style: theme.textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text(
          'All recorded tasks · archived excluded from completion rate',
          style: theme.textTheme.bodySmall,
        ),
        const SizedBox(height: 12),
        AwakenRing(
          value: rate,
          label: total == 0 ? '—' : '${(rate * 100).round()}%',
          detail: '$done completed / $total eligible tasks',
        ),
        AwakenMetricGrid(
          children: [
            AwakenMetric(
              label: 'Completed',
              value: '$done',
              icon: Icons.check_circle_outline,
              color: Colors.teal,
            ),
            AwakenMetric(
              label: 'Active',
              value: '$active',
              icon: Icons.pending_actions,
              color: theme.colorScheme.primary,
            ),
            AwakenMetric(
              label: 'Estimated minutes',
              value: '$estimated',
              icon: Icons.schedule,
              color: Colors.deepOrange,
            ),
            AwakenMetric(
              label: 'Recorded minutes',
              value: '$actual',
              icon: Icons.timelapse,
              color: Colors.indigo,
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text('Task distribution', style: theme.textTheme.titleLarge),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                if (sorted.isEmpty)
                  const Text('Add tasks to see your distribution.'),
                for (final e in sorted)
                  AwakenProgress(
                    label: e.key,
                    value: e.value / tasks.length,
                    detail: '${e.value}',
                  ),
                const Divider(),
                Text('$archived archived tasks'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
