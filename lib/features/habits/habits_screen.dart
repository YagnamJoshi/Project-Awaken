import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../design_system/awaken_theme.dart';
import '../../design_system/components/precision_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/awaken_database.dart';
import '../../core/productivity/productivity_repository.dart';
import '../../core/productivity/productivity_calculations.dart';
import '../../core/scheduling/date_utils.dart';
import 'habit_repository.dart';

Future<void> openHabitEditor(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (_) => const HabitEditor(),
  );
}

class HabitEditor extends ConsumerStatefulWidget {
  const HabitEditor({super.key});

  @override
  ConsumerState<HabitEditor> createState() => _HabitEditorState();
}

class _HabitEditorState extends ConsumerState<HabitEditor> {
  final title = TextEditingController();
  final category = TextEditingController(text: 'General');
  final unit = TextEditingController(text: 'times');
  final target = TextEditingController(text: '1');

  String type = 'boolean';
  String frequency = 'daily';
  String routine = 'anytime';

  DateTime start = DateTime.now();
  final weekdays = <int>{1, 2, 3, 4, 5, 6, 7};

  bool busy = false;

  @override
  void dispose() {
    title.dispose();
    category.dispose();
    unit.dispose();
    target.dispose();
    super.dispose();
  }

  Future<void> save() async {
    final amount = double.tryParse(target.text);

    if (title.text.trim().isEmpty ||
        amount == null ||
        !amount.isFinite ||
        amount <= 0 ||
        weekdays.isEmpty) {
      return;
    }

    setState(() => busy = true);

    try {
      await ref
          .read(habitRepositoryProvider)
          .createHabit(
            title: title.text,
            category: category.text,
            unit: type == 'boolean' ? 'times' : unit.text,
            target: type == 'boolean' ? 1 : amount,
            type: type,
            frequency: frequency,
            weekdays: weekdays.toList(),
            routine: routine,
            start: start,
          );

      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (mounted) {
        setState(() => busy = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Could not save: $error')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New habit'),
      content: SizedBox(
        width: 440,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: title,
                decoration: const InputDecoration(labelText: 'Habit name'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: category,
                decoration: const InputDecoration(labelText: 'Category'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: type,
                decoration: const InputDecoration(labelText: 'Tracking type'),
                items: [
                  for (final item in [
                    'boolean',
                    'numeric',
                    'duration',
                    'quantity',
                  ])
                    DropdownMenuItem(value: item, child: Text(item)),
                ],
                onChanged: (value) => setState(() => type = value!),
              ),
              if (type != 'boolean') ...[
                const SizedBox(height: 12),
                TextField(
                  controller: target,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Target'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: unit,
                  decoration: const InputDecoration(
                    labelText: 'Unit: ml, glasses, pages, minutes...',
                  ),
                ),
              ],
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: frequency,
                decoration: const InputDecoration(labelText: 'Schedule'),
                items: const [
                  DropdownMenuItem(value: 'daily', child: Text('Every day')),
                  DropdownMenuItem(
                    value: 'custom',
                    child: Text('Selected weekdays'),
                  ),
                ],
                onChanged: (value) => setState(() => frequency = value!),
              ),
              if (frequency == 'custom')
                Wrap(
                  children: [
                    for (var day = 1; day <= 7; day++)
                      FilterChip(
                        label: Text(
                          [
                            'Mon',
                            'Tue',
                            'Wed',
                            'Thu',
                            'Fri',
                            'Sat',
                            'Sun',
                          ][day - 1],
                        ),
                        selected: weekdays.contains(day),
                        onSelected: (selected) {
                          setState(() {
                            if (selected) {
                              weekdays.add(day);
                            } else {
                              weekdays.remove(day);
                            }
                          });
                        },
                      ),
                  ],
                ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: routine,
                decoration: const InputDecoration(labelText: 'Routine'),
                items: [
                  for (final item in ['anytime', 'morning', 'evening'])
                    DropdownMenuItem(value: item, child: Text(item)),
                ],
                onChanged: (value) => setState(() => routine = value!),
              ),
              ListTile(
                title: const Text('Start date'),
                subtitle: Text(ScheduleDates.encode(start)),
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: start,
                    firstDate: DateTime(1900),
                    lastDate: DateTime(2100),
                  );

                  if (date != null && mounted) {
                    setState(() => start = date);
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
          child: const Text('Save habit'),
        ),
      ],
    );
  }
}

class HabitsScreen extends ConsumerStatefulWidget {
  const HabitsScreen({super.key});

  @override
  ConsumerState<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends ConsumerState<HabitsScreen> {
  DateTime day = DateTime.now();

  Future<void> logHabit(
    HabitDefinition habit,
    List<HabitLog> logs,
    double amount, {
    String status = 'logged',
  }) async {
    try {
      await ref
          .read(habitRepositoryProvider)
          .log(
            habit: habit,
            date: day,
            amount: amount,
            logs: logs,
            status: status,
          );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Could not log habit: $error')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final habits = ref.watch(habitsProvider);
    final logs = ref.watch(habitLogsProvider);

    if (habits.hasError || logs.hasError) {
      return Center(
        child: FilledButton(
          onPressed: () {
            ref.invalidate(habitsProvider);
            ref.invalidate(habitLogsProvider);
          },
          child: const Text('Retry'),
        ),
      );
    }

    if (!habits.hasValue || !logs.hasValue) {
      return const Center(child: CircularProgressIndicator());
    }

    final all = habits.requireValue;
    final entries = logs.requireValue;
    final active = all.where((h) => !h.archived).toList();
    final selected = ScheduleDates.encode(day);

    return DefaultTabController(
      length: 4,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Habits',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                FilledButton.icon(
                  onPressed: () => openHabitEditor(context),
                  icon: const Icon(Icons.add),
                  label: const Text('Habit'),
                ),
              ],
            ),
          ),
          const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Daily'),
              Tab(text: 'Routines'),
              Tab(text: 'Statistics'),
              Tab(text: 'Manage'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                Column(
                  children: [
                    ListTile(
                      leading: IconButton(
                        icon: const Icon(Icons.chevron_left),
                        onPressed: () => setState(() {
                          day = ScheduleDates.addDays(day, -1);
                        }),
                      ),
                      title: Text(selected),
                      onTap: () async {
                        final result = await showDatePicker(
                          context: context,
                          initialDate: day,
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                        );

                        if (result != null && mounted) {
                          setState(() => day = result);
                        }
                      },
                      trailing: IconButton(
                        icon: const Icon(Icons.chevron_right),
                        onPressed:
                            selected == ScheduleDates.encode(DateTime.now())
                            ? null
                            : () => setState(() {
                                day = ScheduleDates.addDays(day, 1);
                              }),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: PrecisionTokens.of(context).inset,
                      ),
                      child: Row(
                        children: [
                          for (var offset = 0; offset < 7; offset++)
                            Expanded(
                              child: Builder(
                                builder: (context) {
                                  final date = ScheduleDates.addDays(
                                    ScheduleDates.weekStart(day),
                                    offset,
                                  );
                                  final key = ScheduleDates.encode(date);
                                  final scheduled = active
                                      .where(
                                        (h) => HabitStatistics.scheduledDays(
                                          h,
                                          date,
                                        ).contains(key),
                                      )
                                      .toList();
                                  final done = scheduled
                                      .where(
                                        (h) => entries.any(
                                          (l) =>
                                              l.habitId == h.id &&
                                              l.date == key &&
                                              l.status == 'completed',
                                        ),
                                      )
                                      .length;
                                  final c = Theme.of(context).colorScheme;
                                  return InkWell(
                                    borderRadius: BorderRadius.circular(12),
                                    onTap: date.isAfter(DateTime.now())
                                        ? null
                                        : () => setState(() => day = date),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8,
                                      ),
                                      child: Column(
                                        children: [
                                          Text(
                                            [
                                              'M',
                                              'T',
                                              'W',
                                              'T',
                                              'F',
                                              'S',
                                              'S',
                                            ][offset],
                                            style: Theme.of(
                                              context,
                                            ).textTheme.labelSmall,
                                          ),
                                          const SizedBox(height: 4),
                                          SizedBox(
                                            width: 32,
                                            height: 32,
                                            child: PrecisionRing(
                                              value: scheduled.isEmpty
                                                  ? 0
                                                  : done / scheduled.length,
                                              child: Text(
                                                '${date.day}',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelLarge
                                                    ?.copyWith(
                                                      color: selected == key
                                                          ? c.primary
                                                          : c.onSurface,
                                                      fontWeight:
                                                          selected == key
                                                          ? FontWeight.bold
                                                          : FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.all(12),
                        children: [
                          for (final group in [
                            'morning',
                            'afternoon',
                            'evening',
                            'anytime',
                          ])
                            if (active.any(
                              (h) =>
                                  h.routine == group &&
                                  HabitStatistics.scheduledDays(
                                    h,
                                    day,
                                  ).contains(selected),
                            )) ...[
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                  horizontal: 8,
                                ),
                                child: Text(
                                  group.toUpperCase(),
                                  style: Theme.of(context).textTheme.labelMedium
                                      ?.copyWith(letterSpacing: 1),
                                ),
                              ),
                              for (final habit in active.where(
                                (h) =>
                                    h.routine == group &&
                                    HabitStatistics.scheduledDays(
                                      h,
                                      day,
                                    ).contains(selected),
                              ))
                                habitCard(habit, entries),
                            ],
                          if (active.isEmpty)
                            const Center(
                              child: Text('Create your first habit'),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                ListView(
                  padding: const EdgeInsets.all(12),
                  children: [
                    for (final routine in ['morning', 'evening']) ...[
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          '$routine routine',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      for (final habit in active.where(
                        (h) => h.routine == routine,
                      ))
                        if (HabitStatistics.scheduledDays(
                          habit,
                          day,
                        ).contains(selected))
                          habitCard(habit, entries),
                    ],
                  ],
                ),
                ListView(
                  padding: const EdgeInsets.all(12),
                  children: [
                    for (final habit in active) statisticsCard(habit, entries),
                  ],
                ),
                ListView(
                  padding: const EdgeInsets.all(12),
                  children: [
                    for (final habit in all)
                      Card(
                        child: ListTile(
                          title: Text(habit.title),
                          subtitle: Text(
                            habit.archived ? 'Archived' : 'Active',
                          ),
                          trailing: IconButton(
                            tooltip: habit.archived
                                ? 'Restore habit'
                                : 'Archive habit',
                            icon: Icon(
                              habit.archived
                                  ? Icons.unarchive
                                  : Icons.archive_outlined,
                            ),
                            onPressed: () async {
                              try {
                                await ref
                                    .read(habitRepositoryProvider)
                                    .archive(habit);
                              } catch (error) {
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('$error')),
                                  );
                                }
                              }
                            },
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget habitCard(HabitDefinition habit, List<HabitLog> logs) {
    final date = ScheduleDates.encode(day);

    final matches = logs.where((l) => l.habitId == habit.id && l.date == date);

    final current = matches.firstOrNull;
    final amount = current?.amount ?? 0;
    final increment = habit.trackingType == 'boolean' ? habit.target : 1.0;

    final t = PrecisionTokens.of(context);
    final c = Theme.of(context).colorScheme;
    final progress = ProductivityCalculations.progress(amount, habit.target);
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: t.gap),
          leading: Semantics(
            button: true,
            label: 'Complete ${habit.title}',
            child: InkWell(
              borderRadius: BorderRadius.circular(99),
              onTap: () async {
                await HapticFeedback.lightImpact();
                await logHabit(habit, logs, habit.target);
              },
              child: SizedBox(
                width: 44,
                height: 44,
                child: PrecisionRing(
                  value: progress,
                  child: AnimatedSwitcher(
                    duration: MediaQuery.disableAnimationsOf(context)
                        ? Duration.zero
                        : t.motion,
                    child: Icon(
                      progress >= 1
                          ? Icons.check_rounded
                          : Icons.circle_outlined,
                      key: ValueKey(progress >= 1),
                      color: progress >= 1 ? c.primary : Color(habit.color),
                    ),
                  ),
                ),
              ),
            ),
          ),
          title: Text(
            habit.title,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          subtitle: Text(
            '${amount.toStringAsFixed(1)} / ${habit.target} ${habit.unit} · ${current?.status ?? "Unlogged"}',
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (habit.trackingType != 'boolean')
                IconButton(
                  tooltip: 'Add one',
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () => logHabit(habit, logs, amount + increment),
                ),
              PopupMenuButton<String>(
                onSelected: (action) {
                  if (action == 'minus') {
                    logHabit(
                      habit,
                      logs,
                      (amount - increment).clamp(0, double.infinity).toDouble(),
                    );
                  } else if (action == 'complete') {
                    logHabit(habit, logs, habit.target);
                  } else {
                    logHabit(habit, logs, amount, status: action);
                  }
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'complete', child: Text('Complete')),
                  PopupMenuItem(value: 'minus', child: Text('Subtract one')),
                  PopupMenuItem(value: 'excused', child: Text('Excused')),
                  PopupMenuItem(value: 'skipped', child: Text('Skipped')),
                  PopupMenuItem(value: 'missed', child: Text('Missed')),
                ],
              ),
            ],
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }

  Widget statisticsCard(HabitDefinition habit, List<HabitLog> logs) {
    final statuses = HabitStatistics.statuses(habit, logs);

    final days = HabitStatistics.scheduledDays(habit, DateTime.now());

    final today = ScheduleDates.encode(DateTime.now());

    if (days.isNotEmpty && days.last == today && !statuses.containsKey(today)) {
      days.removeLast();
    }

    final streak = ProductivityCalculations.streaks(days, statuses);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(habit.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                Text('Current: ${streak.current} days'),
                Text('Best: ${streak.longest} days'),
                Text(
                  'Consistency: '
                  '${ProductivityCalculations.consistency(days, statuses).toStringAsFixed(1)}%',
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 4,
              runSpacing: 4,
              children: [
                for (var index = 364; index >= 0; index--)
                  Builder(
                    builder: (context) {
                      final date = ScheduleDates.encode(
                        ScheduleDates.addDays(DateTime.now(), -index),
                      );

                      final status = statuses[date];

                      return Tooltip(
                        message: '$date: ${status ?? "Unlogged"}',
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: switch (status) {
                              'completed' => Colors.green,
                              'partial' => Colors.lightGreen,
                              'excused' => Colors.blue,
                              'missed' => Colors.redAccent,
                              'skipped' => Colors.orange,
                              _ => Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest,
                            },
                          ),
                        ),
                      );
                    },
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
