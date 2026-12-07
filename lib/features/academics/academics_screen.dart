import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/academics/academic_fields.dart';
import '../../core/academics/academic_calculations.dart';
import '../../core/scheduling/date_utils.dart';
import 'academic_repository.dart';
import '../../design_system/components/awaken_metrics.dart';

const academicLabels = {
  'profile': 'Profiles',
  'semester': 'Semesters',
  'subject': 'Subjects',
  'attendance': 'Attendance',
  'baseline': 'Attendance baselines',
  'timetable': 'Timetable',
  'assignment': 'Assignments',
  'exam': 'Exams',
  'topic': 'Syllabus',
  'grade': 'Grades',
  'study': 'Study sessions',
  'resource': 'Resources',
};

class AcademicsScreen extends ConsumerWidget {
  const AcademicsScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final states = {
      for (final kind in academicFields.keys)
        kind: ref.watch(academicRecordsProvider(kind)),
    };
    if (states.values.any((s) => s.hasError)) {
      return Center(
        child: FilledButton(
          onPressed: () {
            for (final k in states.keys) {
              ref.invalidate(academicRecordsProvider(k));
            }
          },
          child: const Text('Retry academic data'),
        ),
      );
    }
    if (states.values.any((s) => !s.hasValue)) {
      return const Center(child: CircularProgressIndicator());
    }
    final data = {for (final e in states.entries) e.key: e.value.requireValue};
    return DefaultTabController(
      length: 4,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Academics',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                PopupMenuButton<String>(
                  tooltip: 'Add academic record',
                  onSelected: (k) => openAcademicEditor(context, ref, k, data),
                  itemBuilder: (_) => [
                    for (final e in academicLabels.entries)
                      PopupMenuItem(value: e.key, child: Text(e.value)),
                  ],
                  icon: const Icon(Icons.add_circle_outline),
                ),
              ],
            ),
          ),
          const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Overview'),
              Tab(text: 'Subjects'),
              Tab(text: 'Schedule'),
              Tab(text: 'Results'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                AcademicOverview(data: data),
                AcademicRecordsPane(
                  kinds: const [
                    'profile',
                    'semester',
                    'subject',
                    'topic',
                    'resource',
                  ],
                  data: data,
                ),
                AcademicRecordsPane(
                  kinds: const ['timetable', 'assignment', 'exam', 'study'],
                  data: data,
                ),
                AcademicRecordsPane(
                  kinds: const ['attendance', 'baseline', 'grade'],
                  data: data,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AcademicOverview extends StatelessWidget {
  const AcademicOverview({super.key, required this.data});
  final Map<String, List<AcademicRecord>> data;
  @override
  Widget build(BuildContext context) {
    final today = ScheduleDates.encode(DateTime.now());
    final subjects = data['subject']!;
    final upcoming =
        data['exam']!
            .where((r) => (r.data['date'] as String).compareTo(today) >= 0)
            .toList()
          ..sort(
            (a, b) =>
                (a.data['date'] as String).compareTo(b.data['date'] as String),
          );
    final pending = data['assignment']!
        .where((r) => r.data['status'] != 'submitted')
        .length;
    final minutes = data['study']!.fold<int>(
      0,
      (sum, r) => sum + (r.data['minutes'] as int),
    );
    final semesterGrades = <String, List<({double credits, double points})>>{};
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        AwakenMetricGrid(
          children: [
            AwakenMetric(
              label: 'Subjects',
              value: '${subjects.length}',
              icon: Icons.school_outlined,
              color: Theme.of(context).colorScheme.primary,
            ),
            AwakenMetric(
              label: 'Pending assignments',
              value: '$pending',
              icon: Icons.assignment_outlined,
              color: Colors.deepOrange,
            ),
            AwakenMetric(
              label: 'Lifetime study minutes',
              value: '$minutes',
              icon: Icons.schedule,
              color: Colors.teal,
            ),
            AwakenMetric(
              label: 'Upcoming exams',
              value: '${upcoming.length}',
              icon: Icons.event_outlined,
              color: Colors.indigo,
            ),
          ],
        ),
        if (subjects.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Create a profile, then a semester and subjects using the + menu.',
              ),
            ),
          ),
        Text('Attendance', style: Theme.of(context).textTheme.titleLarge),
        for (final subject in subjects) attendanceCard(subject),
        Text('Upcoming exams', style: Theme.of(context).textTheme.titleLarge),
        for (final exam in upcoming.take(5))
          ListTile(
            title: Text(exam.title),
            subtitle: Text('${exam.data['date']} · ${exam.data['start']}'),
          ),
        if (upcoming.isEmpty) const Text('No upcoming exams'),
        Text('Grades', style: Theme.of(context).textTheme.titleLarge),
        for (final subject in subjects)
          Builder(
            builder: (_) {
              final finals = data['grade']!
                  .where(
                    (r) =>
                        r.data['subjectId'] == subject.id &&
                        r.data['kind'] == 'final',
                  )
                  .toList();
              if (finals.length != 1) {
                return ListTile(
                  title: Text(subject.title),
                  subtitle: Text(
                    finals.isEmpty
                        ? 'No final grade'
                        : 'Multiple final grades; resolve in Results',
                  ),
                );
              }
              final entry = (
                credits: (subject.data['credits'] as num).toDouble(),
                points: (finals.single.data['gradePoint'] as num).toDouble(),
              );
              // Grade aggregation is computed separately below, not as a build side effect.
              return ListTile(
                title: Text(subject.title),
                subtitle: Text('${entry.credits} credits'),
                trailing: Text('${entry.points}'),
              );
            },
          ),
        Builder(
          builder: (_) {
            semesterGrades.clear();
            for (final subject in subjects) {
              final finals = data['grade']!
                  .where(
                    (r) =>
                        r.data['subjectId'] == subject.id &&
                        r.data['kind'] == 'final',
                  )
                  .toList();
              if (finals.length != 1) {
                continue;
              }
              final entry = (
                credits: (subject.data['credits'] as num).toDouble(),
                points: (finals.single.data['gradePoint'] as num).toDouble(),
              );
              semesterGrades
                  .putIfAbsent(subject.data['semesterId'] as String, () => [])
                  .add(entry);
            }
            return Column(
              children: [
                for (final semester in data['semester']!)
                  ListTile(
                    title: Text('${semester.title} SGPA (recorded grades)'),
                    trailing: Text(
                      AcademicCalculations.weightedGrade(
                            semesterGrades[semester.id] ?? [],
                          )?.toStringAsFixed(2) ??
                          '—',
                    ),
                  ),
                for (final profile in data['profile']!)
                  ListTile(
                    title: Text('${profile.title} CGPA (recorded grades)'),
                    trailing: Text(
                      AcademicCalculations.weightedGrade(
                            data['semester']!
                                .where((s) => s.data['profileId'] == profile.id)
                                .expand((s) => semesterGrades[s.id] ?? []),
                          )?.toStringAsFixed(2) ??
                          '—',
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget attendanceCard(AcademicRecord subject) {
    final baselines =
        data['baseline']!
            .where((r) => r.data['subjectId'] == subject.id)
            .toList()
          ..sort(
            (a, b) =>
                (b.data['date'] as String).compareTo(a.data['date'] as String),
          );
    final baseline = baselines.firstOrNull;
    if (baselines.length > 1 &&
        baselines[0].data['date'] == baselines[1].data['date']) {
      return ListTile(
        title: Text(subject.title),
        subtitle: const Text('Duplicate latest baselines; resolve in Results'),
      );
    }
    final logs = data['attendance']!.where(
      (r) =>
          r.data['subjectId'] == subject.id &&
          (baseline == null ||
              (r.data['date'] as String).compareTo(
                    baseline.data['date'] as String,
                  ) >
                  0),
    );
    final held = logs.fold<int>(
      baseline?.data['held'] as int? ?? 0,
      (s, r) => s + (r.data['held'] as int),
    );
    final attended = logs.fold<int>(
      baseline?.data['attended'] as int? ?? 0,
      (s, r) => s + (r.data['attended'] as int),
    );
    final percent = AcademicCalculations.attendance(attended, held);
    final needed = AcademicCalculations.classesNeeded(
      attended,
      held,
      (subject.data['target'] as num).toDouble(),
    );
    return Card(
      child: ListTile(
        title: Text(subject.title),
        subtitle: Text(
          '$attended/$held classes · ${held == 0
              ? 'No recorded classes'
              : needed == null
              ? 'Target unreachable by attendance alone'
              : '$needed consecutive attended classes to target'}',
        ),
        trailing: Text(
          percent == null ? '—' : '${percent.toStringAsFixed(1)}%',
        ),
      ),
    );
  }
}

class AcademicRecordsPane extends ConsumerStatefulWidget {
  const AcademicRecordsPane({
    super.key,
    required this.kinds,
    required this.data,
  });
  final List<String> kinds;
  final Map<String, List<AcademicRecord>> data;
  @override
  ConsumerState<AcademicRecordsPane> createState() =>
      _AcademicRecordsPaneState();
}

class _AcademicRecordsPaneState extends ConsumerState<AcademicRecordsPane> {
  String? selected, subject;
  String query = '';
  @override
  Widget build(BuildContext context) {
    final kind = selected ?? widget.kinds.first;
    final rows = widget.data[kind]!
        .where(
          (r) =>
              (subject == null ||
                  r.data['subjectId'] == subject ||
                  !academicFields[kind]!.any((f) => f.key == 'subjectId')) &&
              ('${r.title} ${r.data.values.join(' ')}').toLowerCase().contains(
                query.toLowerCase(),
              ),
        )
        .toList();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              Expanded(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: kind,
                  items: [
                    for (final k in widget.kinds)
                      DropdownMenuItem(
                        value: k,
                        child: Text(academicLabels[k]!),
                      ),
                  ],
                  onChanged: (v) => setState(() => selected = v),
                ),
              ),
              IconButton(
                tooltip: 'Add ${academicLabels[kind]}',
                onPressed: () =>
                    openAcademicEditor(context, ref, kind, widget.data),
                icon: const Icon(Icons.add),
              ),
            ],
          ),
        ),
        if (academicFields[kind]!.any((f) => f.key == 'subjectId'))
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: DropdownButton<String>(
              isExpanded: true,
              value: widget.data['subject']!.any((r) => r.id == subject)
                  ? subject
                  : '',
              items: [
                const DropdownMenuItem(value: '', child: Text('All subjects')),
                for (final r in widget.data['subject']!)
                  DropdownMenuItem(
                    value: r.id,
                    child: Text(r.title, overflow: TextOverflow.ellipsis),
                  ),
              ],
              onChanged: (v) => setState(() => subject = v == '' ? null : v),
            ),
          ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: TextField(
            onChanged: (v) => setState(() => query = v),
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Filter records',
            ),
          ),
        ),
        Expanded(
          child: rows.isEmpty
              ? const Center(child: Text('No matching records'))
              : ListView.builder(
                  itemCount: rows.length,
                  itemBuilder: (context, i) {
                    final r = rows[i];
                    return Card(
                      child: ListTile(
                        title: Text(r.title),
                        subtitle: Text(
                          academicFields[kind]!
                              .where((f) => f.key != 'title')
                              .map((f) {
                                final v = r.data[f.key];
                                return '${f.label}: ${f.type == 'r' ? (widget.data[f.initial] ?? []).where((p) => p.id == v).firstOrNull?.title ?? 'Unavailable reference' : v}';
                              })
                              .join(' · '),
                        ),
                        onTap: () => openAcademicEditor(
                          context,
                          ref,
                          kind,
                          widget.data,
                          existing: r,
                        ),
                        trailing: IconButton(
                          tooltip: 'Delete record',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () async {
                            final hasChildren = widget.data.values
                                .expand((v) => v)
                                .any(
                                  (child) => academicFields[child.kind]!.any(
                                    (f) =>
                                        f.type == 'r' &&
                                        child.data[f.key] == r.id,
                                  ),
                                );
                            if (hasChildren) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Remove dependent records first.',
                                  ),
                                ),
                              );
                              return;
                            }
                            final yes = await showDialog<bool>(
                              context: context,
                              builder: (c) => AlertDialog(
                                title: const Text('Delete record?'),
                                content: Text(r.title),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(c, false),
                                    child: const Text('Cancel'),
                                  ),
                                  FilledButton(
                                    onPressed: () => Navigator.pop(c, true),
                                    child: const Text('Delete'),
                                  ),
                                ],
                              ),
                            );
                            if (yes != true || !context.mounted) return;
                            try {
                              await ref
                                  .read(academicRepositoryProvider)
                                  .save(
                                    kind,
                                    r.data,
                                    existing: r,
                                    deleted: true,
                                  );
                            } catch (e) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(
                                  context,
                                ).showSnackBar(SnackBar(content: Text('$e')));
                              }
                            }
                          },
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

Future<void> openAcademicEditor(
  BuildContext context,
  WidgetRef ref,
  String kind,
  Map<String, List<AcademicRecord>> data, {
  AcademicRecord? existing,
}) async {
  final repo = ref.read(academicRepositoryProvider);
  await showDialog<void>(
    context: context,
    builder: (_) =>
        AcademicEditor(kind: kind, data: data, existing: existing, repo: repo),
  );
}

class AcademicEditor extends StatefulWidget {
  const AcademicEditor({
    super.key,
    required this.kind,
    required this.data,
    required this.repo,
    this.existing,
  });
  final String kind;
  final Map<String, List<AcademicRecord>> data;
  final AcademicRepository repo;
  final AcademicRecord? existing;
  @override
  State<AcademicEditor> createState() => _AcademicEditorState();
}

class _AcademicEditorState extends State<AcademicEditor> {
  final controllers = <String, TextEditingController>{};
  final values = <String, String>{};
  bool busy = false;
  String? error;
  List<AcademicField> get fields => academicFields[widget.kind]!;
  @override
  void initState() {
    super.initState();
    for (final f in fields) {
      final v = widget.existing?.data[f.key];
      if (f.type == 'r') {
        values[f.key] =
            v as String? ?? widget.data[f.initial]!.firstOrNull?.id ?? '';
      } else if (f.choices.isNotEmpty) {
        values[f.key] = v as String? ?? f.initial as String;
      } else {
        controllers[f.key] = TextEditingController(
          text:
              v?.toString() ??
              (f.type == 'd'
                  ? ScheduleDates.encode(DateTime.now())
                  : f.initial.toString()),
        );
      }
    }
  }

  @override
  void dispose() {
    for (final c in controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> save() async {
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final data = <String, dynamic>{};
      for (final f in fields) {
        final text = controllers[f.key]?.text.trim() ?? values[f.key] ?? '';
        data[f.key] = switch (f.type) {
          'i' => int.parse(text),
          'n' => double.parse(text),
          _ => text,
        };
      }
      await widget.repo.save(widget.kind, data, existing: widget.existing);
      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          busy = false;
          error = '$e';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text('${widget.existing == null ? 'Add' : 'Edit'} ${widget.kind}'),
    content: SizedBox(
      width: 480,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final f in fields)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: f.type == 'r' || f.choices.isNotEmpty
                    ? DropdownButtonFormField<String>(
                        isExpanded: true,
                        initialValue:
                            (f.type == 'r'
                                    ? widget.data[f.initial]!.map((r) => r.id)
                                    : f.choices)
                                .contains(values[f.key])
                            ? values[f.key]
                            : null,
                        decoration: InputDecoration(labelText: f.label),
                        items: f.type == 'r'
                            ? [
                                for (final r in widget.data[f.initial]!)
                                  DropdownMenuItem(
                                    value: r.id,
                                    child: Text(
                                      r.title,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                              ]
                            : [
                                for (final v in f.choices)
                                  DropdownMenuItem(value: v, child: Text(v)),
                              ],
                        onChanged: busy
                            ? null
                            : (v) => setState(() => values[f.key] = v ?? ''),
                      )
                    : TextField(
                        controller: controllers[f.key],
                        enabled: !busy,
                        keyboardType: f.type == 'i' || f.type == 'n'
                            ? const TextInputType.numberWithOptions(
                                decimal: true,
                              )
                            : TextInputType.text,
                        decoration: InputDecoration(
                          labelText: f.label,
                          hintText: f.type == 'd' ? 'YYYY-MM-DD' : null,
                        ),
                      ),
              ),
            if (error != null)
              Text(
                error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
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
      FilledButton(onPressed: busy ? null : save, child: const Text('Save')),
    ],
  );
}
