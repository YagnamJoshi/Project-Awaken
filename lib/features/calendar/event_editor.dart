import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/awaken_database.dart';
import '../../core/scheduling/date_utils.dart';
import 'calendar_repository.dart';

Future<void> openEventEditor(
  BuildContext context, {
  required DateTime day,
  required List<PersonalCalendar> calendars,
  CalendarEvent? event,
}) {
  return showDialog<void>(
    context: context,
    builder: (_) => EventEditor(day: day, calendars: calendars, event: event),
  );
}

class EventEditor extends ConsumerStatefulWidget {
  const EventEditor({
    super.key,
    required this.day,
    required this.calendars,
    this.event,
  });

  final DateTime day;
  final List<PersonalCalendar> calendars;
  final CalendarEvent? event;

  @override
  ConsumerState<EventEditor> createState() => _EventEditorState();
}

class _EventEditorState extends ConsumerState<EventEditor> {
  final _form = GlobalKey<FormState>();

  late final TextEditingController _title;
  late final TextEditingController _description;
  late final TextEditingController _location;

  late String _calendarId;
  late DateTime _start;
  late DateTime _end;
  late bool _allDay;
  late String _recurrence;

  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();

    final initial = DateTime(
      widget.day.year,
      widget.day.month,
      widget.day.day,
      9,
    );

    final draft = widget.event == null
        ? EventDraft(
            calendarId: widget.calendars.first.id,
            title: '',
            start: initial,
            end: initial.add(const Duration(hours: 1)),
          )
        : EventDraft.fromEvent(widget.event!);

    _title = TextEditingController(text: draft.title);

    _description = TextEditingController(text: draft.description);

    _location = TextEditingController(text: draft.location);

    _calendarId = draft.calendarId;
    _start = draft.start;
    _end = draft.end;
    _allDay = draft.allDay;
    _recurrence = draft.recurrence;
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _location.dispose();

    super.dispose();
  }

  Future<void> _pickDateTime(bool start) async {
    final current = start ? _start : _end;

    final date = await showDatePicker(
      context: context,
      initialDate: current,
      firstDate: DateTime(1900),
      lastDate: DateTime(2200),
    );

    if (date == null || !mounted) return;

    var time = TimeOfDay.fromDateTime(current);

    if (!_allDay) {
      final selected = await showTimePicker(
        context: context,
        initialTime: time,
      );

      if (selected == null || !mounted) return;

      time = selected;
    }

    final result = DateTime(
      date.year,
      date.month,
      date.day,
      _allDay ? 0 : time.hour,
      _allDay ? 0 : time.minute,
    );

    setState(() {
      if (start) {
        final duration = _end.difference(_start);

        _start = result;

        if (_end.isBefore(_start) || (!_allDay && _end == _start)) {
          _end = _allDay
              ? result
              : result.add(
                  duration.isNegative || duration == Duration.zero
                      ? const Duration(hours: 1)
                      : duration,
                );
        }
      } else {
        _end = result;
      }
    });
  }

  String _format(DateTime date) {
    final localizations = MaterialLocalizations.of(context);

    final day = localizations.formatMediumDate(date);

    if (_allDay) return day;

    return '$day · ${TimeOfDay.fromDateTime(date).format(context)}';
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
          .read(calendarRepositoryProvider)
          .saveEvent(
            EventDraft(
              calendarId: _calendarId,
              title: _title.text,
              start: _start,
              end: _end,
              description: _description.text,
              location: _location.text,
              allDay: _allDay,
              recurrence: _recurrence,
            ),
            existing: widget.event,
          );

      if (mounted) Navigator.pop(context);
    } catch (_) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error =
              'Could not save event. Verify its '
              'dates, calendar and current revision.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_saving,
      child: AlertDialog(
        title: Text(widget.event == null ? 'New event' : 'Edit event'),
        content: SizedBox(
          width: 500,
          child: SingleChildScrollView(
            child: Form(
              key: _form,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    autofocus: true,
                    controller: _title,
                    maxLength: 200,
                    decoration: const InputDecoration(labelText: 'Event title'),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Enter a title'
                        : null,
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: _calendarId,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Calendar'),
                    items: widget.calendars
                        .map(
                          (calendar) => DropdownMenuItem(
                            value: calendar.id,
                            child: Text(calendar.name),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _calendarId = value);
                      }
                    },
                  ),
                  SwitchListTile(
                    title: const Text('All-day event'),
                    value: _allDay,
                    onChanged: (value) {
                      setState(() => _allDay = value);
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.event_available),
                    title: const Text('Starts'),
                    subtitle: Text(_format(_start)),
                    onTap: () => _pickDateTime(true),
                  ),
                  ListTile(
                    leading: const Icon(Icons.event),
                    title: const Text('Ends'),
                    subtitle: Text(_format(_end)),
                    onTap: () => _pickDateTime(false),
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
                  if (widget.event != null &&
                      widget.event!.recurrence != 'none')
                    const Padding(
                      padding: EdgeInsets.all(8),
                      child: Text('Editing affects the entire series.'),
                    ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _location,
                    decoration: const InputDecoration(
                      labelText: 'Location',
                      prefixIcon: Icon(Icons.location_on_outlined),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _description,
                    maxLines: 3,
                    decoration: const InputDecoration(labelText: 'Notes'),
                  ),
                  if (_error != null)
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        _error!,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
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
            child: Text(_saving ? 'Saving...' : 'Save event'),
          ),
        ],
      ),
    );
  }
}
