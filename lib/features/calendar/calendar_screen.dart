import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/awaken_database.dart';
import '../../core/scheduling/date_utils.dart';
import '../../core/shell_preferences.dart';
import '../planner/planner_repository.dart';
import '../planner/task_editor.dart';
import 'calendar_repository.dart';
import 'event_editor.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  DateTime _selected = ScheduleDates.dayOnly(DateTime.now());

  DateTime _month = ScheduleDates.monthStart(DateTime.now());

  final Set<String> _hiddenCalendars = {};

  bool _showTasks = true;

  Future<void> _calendarDialog({PersonalCalendar? existing}) async {
    final result = await showDialog<CalendarDraft>(
      context: context,
      builder: (_) => CalendarNameDialog(existing: existing),
    );

    if (result == null || !mounted) return;

    try {
      await ref
          .read(calendarRepositoryProvider)
          .saveCalendar(
            name: result.name,
            color: result.color,
            existing: existing,
          );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not save calendar')),
        );
      }
    }
  }

  Future<void> _newEvent(List<PersonalCalendar> calendars) async {
    if (calendars.isEmpty) {
      await _calendarDialog();
      return;
    }

    await openEventEditor(context, day: _selected, calendars: calendars);
  }

  void _select(DateTime date) {
    setState(() {
      _selected = ScheduleDates.dayOnly(date);
      _month = ScheduleDates.monthStart(date);
    });
  }

  void _shiftMonth(int delta) {
    _select(DateTime(_month.year, _month.month + delta, 1));
  }

  @override
  Widget build(BuildContext context) {
    final calendarsValue = ref.watch(personalCalendarsProvider);

    final eventsValue = ref.watch(calendarEventsProvider);

    final preferences = ref.watch(shellPreferencesProvider).asData?.value;

    final plannerEnabled = preferences?.isEnabled('planner') == true;

    final tasks = plannerEnabled && _showTasks
        ? ref.watch(plannerTasksProvider).asData?.value ?? const <PlannerTask>[]
        : const <PlannerTask>[];

    final calendars =
        calendarsValue.asData?.value ?? const <PersonalCalendar>[];

    final events = (eventsValue.asData?.value ?? const <CalendarEvent>[])
        .where((event) => !_hiddenCalendars.contains(event.calendarId))
        .toList();

    final theme = Theme.of(context);

    return DefaultTabController(
      length: 4,
      initialIndex: 2,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Calendar',
                    style: theme.textTheme.headlineMedium,
                  ),
                ),
                FilledButton.icon(
                  onPressed: calendarsValue.hasValue
                      ? () => _newEvent(calendars)
                      : null,
                  icon: const Icon(Icons.add),
                  label: const Text('New event'),
                ),
              ],
            ),
          ),
          const TabBar(
            tabs: [
              Tab(text: 'Day'),
              Tab(text: 'Week'),
              Tab(text: 'Month'),
              Tab(text: 'Calendars'),
            ],
          ),
          if (calendarsValue.isLoading || eventsValue.isLoading)
            const LinearProgressIndicator(),
          Expanded(
            child: calendarsValue.hasError || eventsValue.hasError
                ? Center(
                    child: FilledButton(
                      onPressed: () {
                        ref.invalidate(personalCalendarsProvider);
                        ref.invalidate(calendarEventsProvider);
                      },
                      child: const Text('Retry calendar'),
                    ),
                  )
                : TabBarView(
                    children: [
                      Column(
                        children: [
                          _dateHeader(
                            MaterialLocalizations.of(
                              context,
                            ).formatFullDate(_selected),
                            () => _select(ScheduleDates.addDays(_selected, -1)),
                            () => _select(ScheduleDates.addDays(_selected, 1)),
                          ),
                          Expanded(
                            child: _agenda(_selected, events, tasks, calendars),
                          ),
                        ],
                      ),
                      _weekView(events, tasks, calendars),
                      _monthView(events, tasks, calendars),
                      _calendarsView(calendars, plannerEnabled),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _dateHeader(String label, VoidCallback previous, VoidCallback next) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Previous',
            onPressed: previous,
            icon: const Icon(Icons.chevron_left),
          ),
          Expanded(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          IconButton(
            tooltip: 'Next',
            onPressed: next,
            icon: const Icon(Icons.chevron_right),
          ),
          TextButton(
            onPressed: () => _select(DateTime.now()),
            child: const Text('Today'),
          ),
        ],
      ),
    );
  }

  List<PlannerTask> _tasksForDay(DateTime date, List<PlannerTask> tasks) {
    final day = ScheduleDates.encode(date);

    return tasks.where((task) {
      return task.status != 'archived' &&
          (task.dueDate == day || task.scheduledDate == day);
    }).toList();
  }

  Widget _monthView(
    List<CalendarEvent> events,
    List<PlannerTask> tasks,
    List<PersonalCalendar> calendars,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final first = ScheduleDates.weekStart(ScheduleDates.monthStart(_month));
    final occurrences = CalendarOccurrences.inRange(
      events,
      first,
      ScheduleDates.addDays(first, 42),
    );
    final colors = {for (final c in calendars) c.id: Color(c.color)};
    return Column(
      children: [
        _dateHeader(
          MaterialLocalizations.of(context).formatMonthYear(_month),
          () => _shiftMonth(-1),
          () => _shiftMonth(1),
        ),
        Expanded(
          flex: 3,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [
              Row(
                children: [
                  for (final label in ['M', 'T', 'W', 'T', 'F', 'S', 'S'])
                    Expanded(
                      child: Center(
                        child: Text(
                          label,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 42,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisExtent: 46,
                  mainAxisSpacing: 3,
                  crossAxisSpacing: 3,
                ),
                itemBuilder: (context, index) {
                  final day = ScheduleDates.addDays(first, index);
                  final next = ScheduleDates.addDays(day, 1);
                  final items = occurrences
                      .where(
                        (e) => e.start.isBefore(next) && e.end.isAfter(day),
                      )
                      .toList();
                  final count = items.length + _tasksForDay(day, tasks).length;
                  final selected = ScheduleDates.sameDay(day, _selected);
                  final today = ScheduleDates.sameDay(day, DateTime.now());
                  final dots = [
                    for (final e in items.take(3))
                      colors[e.event.calendarId] ?? scheme.primary,
                    if (items.length < 3 && count > items.length)
                      scheme.tertiary,
                  ];
                  return Semantics(
                    selected: selected,
                    label: '${ScheduleDates.encode(day)}, $count items',
                    child: Material(
                      color: selected
                          ? scheme.primaryContainer
                          : scheme.surfaceContainerLow,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(
                          color: today ? scheme.primary : Colors.transparent,
                        ),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: () => _select(day),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${day.day}',
                              style: TextStyle(
                                fontWeight: selected || today
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                color: day.month == _month.month
                                    ? scheme.onSurface
                                    : scheme.onSurfaceVariant.withValues(
                                        alpha: .65,
                                      ),
                              ),
                            ),
                            if (dots.isNotEmpty)
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  for (final color in dots)
                                    Container(
                                      width: 5,
                                      height: 5,
                                      margin: const EdgeInsets.all(1),
                                      decoration: BoxDecoration(
                                        color: color,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(flex: 2, child: _agenda(_selected, events, tasks, calendars)),
      ],
    );
  }

  Widget _weekView(
    List<CalendarEvent> events,
    List<PlannerTask> tasks,
    List<PersonalCalendar> calendars,
  ) {
    final first = ScheduleDates.weekStart(_selected);

    return Column(
      children: [
        _dateHeader(
          'Week of ${ScheduleDates.encode(first)}',
          () => _select(ScheduleDates.addDays(_selected, -7)),
          () => _select(ScheduleDates.addDays(_selected, 7)),
        ),
        SizedBox(
          height: 64,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(8),
            children: List.generate(7, (index) {
              final day = ScheduleDates.addDays(first, index);

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ChoiceChip(
                  label: Text(
                    MaterialLocalizations.of(context).formatShortDate(day),
                  ),
                  selected: ScheduleDates.sameDay(day, _selected),
                  onSelected: (_) => _select(day),
                ),
              );
            }),
          ),
        ),
        Expanded(child: _agenda(_selected, events, tasks, calendars)),
      ],
    );
  }

  Widget _agenda(
    DateTime date,
    List<CalendarEvent> events,
    List<PlannerTask> tasks,
    List<PersonalCalendar> calendars,
  ) {
    final day = ScheduleDates.dayOnly(date);

    final occurrences = CalendarOccurrences.inRange(
      events,
      day,
      ScheduleDates.addDays(day, 1),
    );

    final dailyTasks = _tasksForDay(day, tasks);

    final colorMap = {
      for (final calendar in calendars) calendar.id: Color(calendar.color),
    };

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          MaterialLocalizations.of(context).formatFullDate(day),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        if (occurrences.isEmpty && dailyTasks.isEmpty)
          const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: Text('Nothing scheduled for this day')),
          ),
        for (final item in occurrences)
          Card(
            child: ListTile(
              leading: Icon(
                Icons.event,
                color: colorMap[item.event.calendarId],
              ),
              title: Text(item.event.title),
              subtitle: Text(
                item.event.allDay
                    ? 'All day'
                    : '${TimeOfDay.fromDateTime(item.start).format(context)}'
                          ' â€“ '
                          '${TimeOfDay.fromDateTime(item.end).format(context)}',
              ),
              onTap: () {
                if (calendars.isNotEmpty) {
                  openEventEditor(
                    context,
                    day: day,
                    calendars: calendars,
                    event: item.event,
                  );
                }
              },
              trailing: IconButton(
                tooltip: 'Delete event or series',
                icon: const Icon(Icons.delete_outline),
                onPressed: () => _deleteEvent(item.event),
              ),
            ),
          ),
        for (final task in dailyTasks)
          Card(
            child: ListTile(
              leading: Icon(
                task.status == 'done'
                    ? Icons.check_circle_outline
                    : Icons.task_alt,
              ),
              title: Text(task.title),
              subtitle: const Text('Planner task'),
              onTap: () => openTaskEditor(context, task: task),
            ),
          ),
      ],
    );
  }

  Future<void> _deleteEvent(CalendarEvent event) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          event.recurrence == 'none'
              ? 'Delete event?'
              : 'Delete entire recurring series?',
        ),
        content: Text(event.title),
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

    if (confirmed != true || !mounted) return;

    try {
      await ref.read(calendarRepositoryProvider).removeEvent(event);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Could not delete event')));
      }
    }
  }

  Widget _calendarsView(List<PersonalCalendar> calendars, bool plannerEnabled) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        FilledButton.tonalIcon(
          onPressed: () => _calendarDialog(),
          icon: const Icon(Icons.add),
          label: const Text('Create calendar'),
        ),
        const SizedBox(height: 16),
        for (final calendar in calendars)
          Card(
            child: ListTile(
              leading: Icon(Icons.calendar_month, color: Color(calendar.color)),
              title: Text(calendar.name),
              onTap: () => _calendarDialog(existing: calendar),
              trailing: Switch(
                value: !_hiddenCalendars.contains(calendar.id),
                onChanged: (value) {
                  setState(() {
                    if (value) {
                      _hiddenCalendars.remove(calendar.id);
                    } else {
                      _hiddenCalendars.add(calendar.id);
                    }
                  });
                },
              ),
            ),
          ),
        if (plannerEnabled)
          SwitchListTile(
            title: const Text('Show Planner tasks'),
            value: _showTasks,
            onChanged: (value) {
              setState(() => _showTasks = value);
            },
          ),
      ],
    );
  }
}

class CalendarDraft {
  const CalendarDraft(this.name, this.color);

  final String name;
  final int color;
}

class CalendarNameDialog extends StatefulWidget {
  const CalendarNameDialog({super.key, this.existing});

  final PersonalCalendar? existing;

  @override
  State<CalendarNameDialog> createState() => _CalendarNameDialogState();
}

class _CalendarNameDialogState extends State<CalendarNameDialog> {
  static const colors = [
    0xFF2563EB,
    0xFF16A34A,
    0xFF9333EA,
    0xFFEA580C,
    0xFFDB2777,
    0xFF0891B2,
  ];

  late final TextEditingController _name;
  late int _color;

  @override
  void initState() {
    super.initState();

    _name = TextEditingController(text: widget.existing?.name ?? '');

    _color = widget.existing?.color ?? colors.first;
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.existing == null ? 'Create calendar' : 'Edit calendar',
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _name,
            maxLength: 200,
            autofocus: true,
            decoration: const InputDecoration(
              labelText: 'Calendar name',
              hintText: 'Personal, College, Work',
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: colors.map((color) {
              return InkWell(
                onTap: () => setState(() => _color = color),
                borderRadius: BorderRadius.circular(24),
                child: CircleAvatar(
                  backgroundColor: Color(color),
                  radius: 22,
                  child: _color == color
                      ? const Icon(Icons.check, color: Colors.white)
                      : null,
                ),
              );
            }).toList(),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _name.text.trim().isEmpty
              ? null
              : () => Navigator.pop(
                  context,
                  CalendarDraft(_name.text.trim(), _color),
                ),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
