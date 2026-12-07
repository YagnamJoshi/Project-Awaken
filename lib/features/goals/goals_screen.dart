import 'package:flutter/material.dart';
import '../../design_system/components/precision_widgets.dart';
import '../../design_system/awaken_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/awaken_database.dart';
import '../../core/productivity/productivity_calculations.dart';
import '../../core/productivity/productivity_repository.dart';
import '../../core/scheduling/date_utils.dart';
import 'goal_repository.dart';

Future<String?> goalTextDialog(
  BuildContext context,
  String title,
  String label, {
  bool numeric = false,
}) async {
  final controller = TextEditingController();

  final result = await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: TextField(
        controller: controller,
        autofocus: true,
        keyboardType: numeric
            ? const TextInputType.numberWithOptions(decimal: true)
            : TextInputType.text,
        decoration: InputDecoration(labelText: label),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, controller.text.trim()),
          child: const Text('Save'),
        ),
      ],
    ),
  );

  controller.dispose();
  return result;
}

Future<void> openGoalEditor(BuildContext context) {
  return showDialog<void>(context: context, builder: (_) => const GoalEditor());
}

class GoalEditor extends ConsumerStatefulWidget {
  const GoalEditor({super.key});

  @override
  ConsumerState<GoalEditor> createState() => _GoalEditorState();
}

class _GoalEditorState extends ConsumerState<GoalEditor> {
  final title = TextEditingController();
  final target = TextEditingController(text: '10');
  final unit = TextEditingController(text: 'items');
  final category = TextEditingController(text: 'Personal');
  final description = TextEditingController();

  String period = 'annual';
  String type = 'numeric';

  DateTime start = DateTime.now();
  DateTime? end;
  bool busy = false;

  @override
  void dispose() {
    title.dispose();
    target.dispose();
    unit.dispose();
    category.dispose();
    description.dispose();
    super.dispose();
  }

  Future<void> save() async {
    final value = double.tryParse(target.text);

    if (title.text.trim().isEmpty ||
        value == null ||
        !value.isFinite ||
        value <= 0 ||
        (period == 'custom' && end == null)) {
      return;
    }

    setState(() => busy = true);

    try {
      await ref
          .read(goalRepositoryProvider)
          .createGoal(
            title: title.text,
            period: period,
            target: value,
            unit: unit.text,
            category: category.text,
            description: description.text,
            trackingType: type,
            date: start,
            customEnd: end,
          );

      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (mounted) {
        setState(() => busy = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$error')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New goal'),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final item in [
                (title, 'Goal name'),
                (category, 'Category'),
                (description, 'Description'),
                (target, 'Target'),
                (unit, 'Unit'),
              ]) ...[
                TextField(
                  controller: item.$1,
                  decoration: InputDecoration(labelText: item.$2),
                ),
                const SizedBox(height: 10),
              ],
              DropdownButtonFormField<String>(
                initialValue: period,
                decoration: const InputDecoration(labelText: 'Period'),
                items: [
                  for (final item in [
                    'daily',
                    'weekly',
                    'monthly',
                    'quarterly',
                    'annual',
                    'lifetime',
                    'custom',
                  ])
                    DropdownMenuItem(value: item, child: Text(item)),
                ],
                onChanged: (value) => setState(() => period = value!),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: type,
                decoration: const InputDecoration(labelText: 'Progress type'),
                items: const [
                  DropdownMenuItem(value: 'numeric', child: Text('Numerical')),
                  DropdownMenuItem(
                    value: 'milestone',
                    child: Text('Milestones'),
                  ),
                ],
                onChanged: (value) => setState(() => type = value!),
              ),
              ListTile(
                title: const Text('Period reference date'),
                subtitle: Text(ScheduleDates.encode(start)),
                onTap: () async {
                  final result = await showDatePicker(
                    context: context,
                    initialDate: start,
                    firstDate: DateTime(1900),
                    lastDate: DateTime(2100),
                  );

                  if (result != null && mounted) {
                    setState(() => start = result);
                  }
                },
              ),
              if (period == 'custom')
                ListTile(
                  title: const Text('End date'),
                  subtitle: Text(
                    end == null ? 'Select date' : ScheduleDates.encode(end!),
                  ),
                  onTap: () async {
                    final result = await showDatePicker(
                      context: context,
                      initialDate: start,
                      firstDate: start,
                      lastDate: DateTime(2100),
                    );

                    if (result != null && mounted) {
                      setState(() => end = result);
                    }
                  },
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: busy ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: busy ? null : save,
          child: const Text('Create goal'),
        ),
      ],
    );
  }
}

class GoalsScreen extends ConsumerWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = ref.watch(goalsProvider);
    final progress = ref.watch(goalProgressProvider);
    final milestones = ref.watch(goalMilestonesProvider);

    if (goals.hasError || progress.hasError || milestones.hasError) {
      return Center(
        child: FilledButton(
          onPressed: () {
            ref.invalidate(goalsProvider);
            ref.invalidate(goalProgressProvider);
            ref.invalidate(goalMilestonesProvider);
          },
          child: const Text('Retry'),
        ),
      );
    }

    if (!goals.hasValue || !progress.hasValue || !milestones.hasValue) {
      return const Center(child: CircularProgressIndicator());
    }

    final all = goals.requireValue;
    final today = ScheduleDates.encode(DateTime.now());

    final current = all.where(
      (g) =>
          g.status == 'active' &&
          g.startDate.compareTo(today) <= 0 &&
          (g.endDate == null || g.endDate!.compareTo(today) >= 0),
    );

    Widget list(Iterable<GoalDefinition> items) {
      final data = items.toList();

      if (data.isEmpty) {
        return const Center(child: Text('No goals in this view'));
      }

      return ListView(
        padding: const EdgeInsets.all(12),
        children: [
          for (final goal in data)
            GoalCard(
              goal: goal,
              entries: progress.requireValue,
              milestones: milestones.requireValue,
            ),
        ],
      );
    }

    return DefaultTabController(
      length: 5,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Goals',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                FilledButton.icon(
                  onPressed: () => openGoalEditor(context),
                  icon: const Icon(Icons.add),
                  label: const Text('Goal'),
                ),
              ],
            ),
          ),
          const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Active'),
              Tab(text: 'Annual'),
              Tab(text: 'Lifetime'),
              Tab(text: 'History'),
              Tab(text: 'All'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                list(current),
                list(all.where((g) => g.period == 'annual')),
                list(all.where((g) => g.period == 'lifetime')),
                list(
                  all.where(
                    (g) =>
                        g.status != 'active' ||
                        (g.endDate != null && g.endDate!.compareTo(today) < 0),
                  ),
                ),
                list(all),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class GoalCard extends ConsumerWidget {
  const GoalCard({
    super.key,
    required this.goal,
    required this.entries,
    required this.milestones,
  });

  final GoalDefinition goal;
  final List<GoalProgressEntry> entries;
  final List<GoalMilestone> milestones;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repository = ref.read(goalRepositoryProvider);

    final value = GoalRepository.progress(goal, entries, milestones);

    Future<void> perform(Future<void> Function() operation) async {
      try {
        await operation();
      } catch (error) {
        if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('$error')));
        }
      }
    }

    return Card(
      child: ExpansionTile(
        leading: SizedBox(
          width: 48,
          height: 48,
          child: PrecisionRing(
            value: ProductivityCalculations.progress(value, goal.target),
            child: Text(
              '${(ProductivityCalculations.progress(value, goal.target) * 100).round()}%',
              style: PrecisionTokens.of(context)
                  .digits(context)
                  .copyWith(
                    fontSize: Theme.of(context).textTheme.labelSmall?.fontSize,
                  ),
            ),
          ),
        ),
        title: Text(goal.title, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${goal.period} · ${goal.status} · '
              '${goal.category}',
            ),
            const SizedBox(height: 6),
            Text('$value / ${goal.target} ${goal.unit}'),
          ],
        ),
        children: [
          ListTile(
            title: Text(goal.description),
            subtitle: Text('${goal.startDate} — ${goal.endDate ?? "Lifetime"}'),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (goal.trackingType == 'numeric')
                FilledButton.tonal(
                  onPressed: () async {
                    final input = await goalTextDialog(
                      context,
                      'Log progress',
                      goal.unit,
                      numeric: true,
                    );

                    final amount = double.tryParse(input ?? '');

                    if (amount == null || !amount.isFinite || amount <= 0) {
                      return;
                    }

                    await perform(
                      () => repository.logProgress(
                        goal: goal,
                        amount: amount,
                        date: DateTime.now(),
                      ),
                    );
                  },
                  child: const Text('Add progress'),
                ),
              OutlinedButton(
                onPressed: () async {
                  final title = await goalTextDialog(
                    context,
                    'Milestone',
                    'Title',
                  );

                  if (title == null || title.isEmpty) return;

                  await perform(
                    () => repository.addMilestone(goal: goal, title: title),
                  );
                },
                child: const Text('Milestone'),
              ),
              OutlinedButton(
                onPressed: () async {
                  final notes = await goalTextDialog(
                    context,
                    'Goal review',
                    'Reflection',
                  );

                  if (notes == null || notes.isEmpty) return;

                  await perform(
                    () => repository.logProgress(
                      goal: goal,
                      amount: 0,
                      date: DateTime.now(),
                      notes: notes,
                      entryType: 'review',
                    ),
                  );
                },
                child: const Text('Review'),
              ),
              PopupMenuButton<String>(
                onSelected: (status) =>
                    perform(() => repository.setStatus(goal, status)),
                itemBuilder: (_) => [
                  for (final status in [
                    'active',
                    'completed',
                    'paused',
                    'abandoned',
                  ])
                    PopupMenuItem(value: status, child: Text(status)),
                ],
                child: const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text('Change status'),
                ),
              ),
              if (goal.period == 'annual')
                TextButton(
                  onPressed: () => perform(
                    () => repository.renewAnnual(
                      goal,
                      ScheduleDates.decode(goal.startDate).year + 1,
                    ),
                  ),
                  child: const Text('Copy to next year'),
                ),
            ],
          ),
          for (final milestone in milestones.where((m) => m.goalId == goal.id))
            CheckboxListTile(
              title: Text(milestone.title),
              value: milestone.completed,
              onChanged: (_) =>
                  perform(() => repository.toggleMilestone(milestone)),
            ),
          for (final entry in entries.where((e) => e.goalId == goal.id))
            ListTile(
              leading: Icon(
                entry.entryType == 'review'
                    ? Icons.edit_note
                    : Icons.trending_up,
              ),
              title: Text(
                entry.entryType == 'review'
                    ? entry.notes
                    : '+${entry.amount} ${goal.unit}',
              ),
              subtitle: Text(entry.date),
            ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
