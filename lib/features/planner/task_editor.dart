import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/awaken_database.dart';
import '../../core/scheduling/date_utils.dart';
import 'planner_repository.dart';

Future<void> openTaskEditor(BuildContext context, {PlannerTask? task}) {
  return showDialog<void>(
    context: context,
    builder: (_) => TaskEditor(task: task),
  );
}

class TaskEditor extends ConsumerStatefulWidget {
  const TaskEditor({super.key, this.task});

  final PlannerTask? task;

  @override
  ConsumerState<TaskEditor> createState() => _TaskEditorState();
}

class _TaskEditorState extends ConsumerState<TaskEditor> {
  final _form = GlobalKey<FormState>();

  late final TextEditingController _title;
  late final TextEditingController _notes;
  late final TextEditingController _category;
  late final TextEditingController _estimated;
  late final TextEditingController _actual;
  late final TextEditingController _tags;

  final _checklistInput = TextEditingController();

  late String _priority;
  late String _recurrence;

  String? _due;
  String? _scheduled;

  late List<TaskChecklistItem> _checklist;

  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();

    final draft = widget.task == null
        ? const TaskDraft(title: '')
        : TaskDraft.fromTask(widget.task!);

    _title = TextEditingController(text: draft.title);
    _notes = TextEditingController(text: draft.notes);
    _category = TextEditingController(text: draft.category);

    _estimated = TextEditingController(text: draft.estimatedMinutes.toString());

    _actual = TextEditingController(text: draft.actualMinutes.toString());

    _tags = TextEditingController(text: draft.tags.join(', '));

    _priority = draft.priority;
    _recurrence = draft.recurrence;
    _due = draft.dueDate;
    _scheduled = draft.scheduledDate;
    _checklist = [...draft.checklist];
  }

  @override
  void dispose() {
    _title.dispose();
    _notes.dispose();
    _category.dispose();
    _estimated.dispose();
    _actual.dispose();
    _tags.dispose();
    _checklistInput.dispose();

    super.dispose();
  }

  Future<void> _chooseDate(bool due) async {
    final value = due ? _due : _scheduled;

    final result = await showDatePicker(
      context: context,
      initialDate: value == null ? DateTime.now() : ScheduleDates.decode(value),
      firstDate: DateTime(1900),
      lastDate: DateTime(2200),
    );

    if (result == null || !mounted) return;

    setState(() {
      if (due) {
        _due = ScheduleDates.encode(result);
      } else {
        _scheduled = ScheduleDates.encode(result);
      }
    });
  }

  void _addChecklistItem() {
    final value = _checklistInput.text.trim();

    if (value.isEmpty) return;

    setState(() {
      _checklist.add(TaskChecklistItem(title: value));

      _checklistInput.clear();
    });
  }

  Future<void> _save() async {
    if (_saving || !_form.currentState!.validate()) {
      return;
    }

    setState(() {
      _saving = true;
      _error = null;
    });

    try {
      await ref
          .read(plannerRepositoryProvider)
          .save(
            TaskDraft(
              title: _title.text,
              notes: _notes.text,
              category: _category.text,
              priority: _priority,
              recurrence: _recurrence,
              dueDate: _due,
              scheduledDate: _scheduled,
              estimatedMinutes: int.tryParse(_estimated.text) ?? 0,
              actualMinutes: int.tryParse(_actual.text) ?? 0,
              tags: _tags.text
                  .split(',')
                  .map((value) => value.trim())
                  .where((value) => value.isNotEmpty)
                  .toSet()
                  .toList(),
              checklist: _checklist,
            ),
            existing: widget.task,
          );

      if (mounted) Navigator.pop(context);
    } catch (_) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error =
              'Could not save task. Check its '
              'schedule and reload if the record changed.';
        });
      }
    }
  }

  String? _validateMinutes(String? value) {
    final minutes = int.tryParse(value ?? '');

    if (minutes == null || minutes < 0 || minutes > 1000000) {
      return 'Enter valid minutes';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_saving,
      child: AlertDialog(
        title: Row(
          children: [
            Icon(
              Icons.edit_calendar_outlined,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(widget.task == null ? 'New task' : 'Edit task'),
            ),
          ],
        ),
        content: SizedBox(
          width: 540,
          child: SingleChildScrollView(
            child: Form(
              key: _form,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: _title,
                    maxLength: 200,
                    autofocus: true,
                    decoration: const InputDecoration(labelText: 'Task title'),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Enter a task title'
                        : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _notes,
                    maxLines: 3,
                    decoration: const InputDecoration(labelText: 'Notes'),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _category,
                    decoration: const InputDecoration(labelText: 'Category'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: _priority,
                    decoration: const InputDecoration(labelText: 'Priority'),
                    items: ScheduleOptions.priorities
                        .map(
                          (item) => DropdownMenuItem(
                            value: item,
                            child: Text(ScheduleOptions.label(item)),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _priority = value);
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  ListTile(
                    leading: const Icon(Icons.event),
                    title: const Text('Due date'),
                    subtitle: Text(_due ?? 'Not set'),
                    onTap: () => _chooseDate(true),
                    trailing: _due == null
                        ? null
                        : IconButton(
                            tooltip: 'Clear due date',
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              setState(() => _due = null);
                            },
                          ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.calendar_month),
                    title: const Text('Scheduled date'),
                    subtitle: Text(_scheduled ?? 'Unscheduled'),
                    onTap: () => _chooseDate(false),
                    trailing: _scheduled == null
                        ? null
                        : IconButton(
                            tooltip: 'Clear schedule',
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              setState(() => _scheduled = null);
                            },
                          ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: _recurrence,
                    decoration: const InputDecoration(labelText: 'Repeat'),
                    items: ScheduleOptions.recurrence
                        .map(
                          (item) => DropdownMenuItem(
                            value: item,
                            child: Text(ScheduleOptions.label(item)),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _recurrence = value);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _estimated,
                    keyboardType: TextInputType.number,
                    validator: _validateMinutes,
                    decoration: const InputDecoration(
                      labelText: 'Estimated minutes',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _actual,
                    keyboardType: TextInputType.number,
                    validator: _validateMinutes,
                    decoration: const InputDecoration(
                      labelText: 'Actual minutes',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _tags,
                    decoration: const InputDecoration(
                      labelText: 'Tags',
                      hintText: 'College, important, personal',
                    ),
                  ),
                  const SizedBox(height: 20),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Checklist',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  for (var index = 0; index < _checklist.length; index++)
                    Row(
                      children: [
                        Checkbox(
                          value: _checklist[index].done,
                          onChanged: (value) {
                            setState(() {
                              _checklist[index] = TaskChecklistItem(
                                title: _checklist[index].title,
                                done: value ?? false,
                              );
                            });
                          },
                        ),
                        Expanded(child: Text(_checklist[index].title)),
                        IconButton(
                          tooltip: 'Remove checklist item',
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            setState(() => _checklist.removeAt(index));
                          },
                        ),
                      ],
                    ),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _checklistInput,
                          decoration: const InputDecoration(
                            hintText: 'Add checklist item',
                          ),
                          onSubmitted: (_) => _addChecklistItem(),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Add checklist item',
                        onPressed: _addChecklistItem,
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _error!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: _saving ? null : () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: Text(_saving ? 'Saving...' : 'Save task'),
          ),
        ],
      ),
    );
  }
}
