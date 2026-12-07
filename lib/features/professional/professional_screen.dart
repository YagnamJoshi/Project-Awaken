import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/database/awaken_database.dart';
import '../../core/professional/professional_rules.dart';
import 'professional_repository.dart';
import '../../design_system/components/awaken_metrics.dart';

class ProfessionalScreen extends ConsumerStatefulWidget {
  const ProfessionalScreen({super.key, required this.module});
  final String module;
  @override
  ConsumerState<ProfessionalScreen> createState() => _ProfessionalScreenState();
}

class _ProfessionalScreenState extends ConsumerState<ProfessionalScreen> {
  String query = '';
  String? kind;
  String? status;
  bool currentYear = false;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(professionalEntriesProvider(widget.module));
    final title = {
      'career': 'Career',
      'projects': 'Projects',
      'research': 'Research',
    }[widget.module]!;
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
                IconButton(
                  tooltip: 'Add record',
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () => edit(context),
                ),
              ],
            ),
          ),
          const TabBar(
            tabs: [
              Tab(text: 'Overview'),
              Tab(text: 'Records'),
            ],
          ),
          Expanded(
            child: state.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(
                child: FilledButton(
                  onPressed: () => ref.invalidate(
                    professionalEntriesProvider(widget.module),
                  ),
                  child: const Text('Retry'),
                ),
              ),
              data: (entries) =>
                  TabBarView(children: [overview(entries), records(entries)]),
            ),
          ),
        ],
      ),
    );
  }

  Widget overview(List<ProfessionalEntry> entries) {
    final year = DateTime.now().year.toString();
    final rows = entries
        .where((e) => !currentYear || e.date.startsWith('$year-'))
        .toList();
    final complete = rows.where((e) => e.status == 'Completed').length;
    final minutes = rows.fold<int>(0, (sum, e) => sum + e.minutes);
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SegmentedButton<bool>(
          segments: const [
            ButtonSegment(value: false, label: Text('Lifetime')),
            ButtonSegment(value: true, label: Text('This year')),
          ],
          selected: {currentYear},
          onSelectionChanged: (v) => setState(() => currentYear = v.first),
        ),
        const SizedBox(height: 12),
        AwakenMetricGrid(
          children: [
            AwakenMetric(
              label: 'Records',
              value: '${rows.length}',
              icon: Icons.folder_open,
              color: theme.colorScheme.primary,
            ),
            AwakenMetric(
              label: 'Completed',
              value: '$complete',
              icon: Icons.check_circle_outline,
              color: Colors.teal,
            ),
            AwakenMetric(
              label: 'Other statuses',
              value: '${rows.length - complete}',
              icon: Icons.pending_actions,
              color: Colors.deepOrange,
            ),
            AwakenMetric(
              label: 'Recorded minutes',
              value: '$minutes',
              icon: Icons.schedule,
              color: Colors.indigo,
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text('Progress by type', style: theme.textTheme.titleLarge),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                for (final type in professionalKinds[widget.module]!)
                  Builder(
                    builder: (context) {
                      final group = rows.where((e) => e.kind == type).toList();
                      final done = group
                          .where((e) => e.status == 'Completed')
                          .length;
                      return AwakenProgress(
                        label: type,
                        value: group.isEmpty ? 0.0 : done / group.length,
                        detail: '$done / ${group.length}',
                      );
                    },
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget records(List<ProfessionalEntry> entries) {
    final rows =
        entries
            .where(
              (e) =>
                  (kind == null || e.kind == kind) &&
                  (status == null || e.status == status) &&
                  '${e.title} ${e.category} ${e.notes}'.toLowerCase().contains(
                    query.toLowerCase(),
                  ),
            )
            .toList()
          ..sort((a, b) => b.date.compareTo(a.date));
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: TextField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Search records',
            ),
            onChanged: (v) => setState(() => query = v),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              PopupMenuButton<String>(
                tooltip: 'Filter type',
                onSelected: (v) => setState(() => kind = v.isEmpty ? null : v),
                itemBuilder: (_) => [
                  const PopupMenuItem(value: '', child: Text('All types')),
                  for (final k in professionalKinds[widget.module]!)
                    PopupMenuItem(value: k, child: Text(k)),
                ],
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(kind ?? 'All types'),
                ),
              ),
              PopupMenuButton<String>(
                tooltip: 'Filter status',
                onSelected: (v) =>
                    setState(() => status = v.isEmpty ? null : v),
                itemBuilder: (_) => [
                  const PopupMenuItem(value: '', child: Text('All statuses')),
                  for (final s in professionalStatuses)
                    PopupMenuItem(value: s, child: Text(s)),
                ],
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(status ?? 'All statuses'),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: rows.isEmpty
              ? const Center(
                  child: Text('No matching records. Use + to add one.'),
                )
              : ListView.builder(
                  itemCount: rows.length,
                  itemBuilder: (context, i) {
                    final e = rows[i];
                    return Card(
                      child: ListTile(
                        title: Text(e.title),
                        subtitle: Text(
                          '${e.kind} · ${e.status}\n${e.date} · ${e.category}',
                        ),
                        isThreeLine: true,
                        trailing: const Icon(Icons.edit_outlined),
                        onTap: () => edit(context, e),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Future<void> edit(BuildContext context, [ProfessionalEntry? entry]) async {
    final repo = ref.read(professionalRepositoryProvider);
    await showDialog<void>(
      context: context,
      builder: (_) =>
          ProfessionalEditor(module: widget.module, repo: repo, entry: entry),
    );
  }
}

class ProfessionalEditor extends StatefulWidget {
  const ProfessionalEditor({
    super.key,
    required this.module,
    required this.repo,
    this.entry,
  });
  final String module;
  final ProfessionalRepository repo;
  final ProfessionalEntry? entry;
  @override
  State<ProfessionalEditor> createState() => _ProfessionalEditorState();
}

class _ProfessionalEditorState extends State<ProfessionalEditor> {
  late String kind;
  late String status;
  late final Map<String, TextEditingController> fields;
  bool busy = false;
  String? error;

  @override
  void initState() {
    super.initState();
    final e = widget.entry;
    kind = e?.kind ?? professionalKinds[widget.module]!.first;
    status = e?.status ?? 'Planned';
    fields = {
      'title': TextEditingController(text: e?.title ?? ''),
      'date': TextEditingController(
        text: e?.date ?? DateTime.now().toIso8601String().substring(0, 10),
      ),
      'category': TextEditingController(text: e?.category ?? ''),
      'link': TextEditingController(text: e?.link ?? ''),
      'notes': TextEditingController(text: e?.notes ?? ''),
      'minutes': TextEditingController(text: '${e?.minutes ?? 0}'),
    };
  }

  @override
  void dispose() {
    for (final controller in fields.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> save() async {
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final data = <String, dynamic>{
        for (final e in fields.entries) e.key: e.value.text.trim(),
        'kind': kind,
        'status': status,
      };
      data['minutes'] = int.tryParse(fields['minutes']!.text.trim());
      await widget.repo.save(widget.module, data, existing: widget.entry);
      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          busy = false;
          error = e.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.entry == null ? 'Add record' : 'Edit record'),
      content: SizedBox(
        width: 440,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: kind,
                decoration: const InputDecoration(labelText: 'Type'),
                items: [
                  for (final k in professionalKinds[widget.module]!)
                    DropdownMenuItem(value: k, child: Text(k)),
                ],
                onChanged: busy ? null : (v) => setState(() => kind = v!),
              ),
              DropdownButtonFormField<String>(
                initialValue: status,
                decoration: const InputDecoration(labelText: 'Status'),
                items: [
                  for (final s in professionalStatuses)
                    DropdownMenuItem(value: s, child: Text(s)),
                ],
                onChanged: busy ? null : (v) => setState(() => status = v!),
              ),
              for (final e in fields.entries)
                TextField(
                  controller: e.value,
                  enabled: !busy,
                  decoration: InputDecoration(
                    labelText: {
                      'title': 'Title',
                      'date': 'Date (YYYY-MM-DD)',
                      'category': 'Topic / company / difficulty',
                      'link': 'URL (optional)',
                      'notes': 'Notes',
                      'minutes': 'Total minutes',
                    }[e.key],
                  ),
                  maxLines: e.key == 'notes' ? 3 : 1,
                  keyboardType: e.key == 'minutes'
                      ? TextInputType.number
                      : TextInputType.text,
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
        FilledButton(
          onPressed: busy ? null : save,
          child: Text(busy ? 'Saving…' : 'Save'),
        ),
      ],
    );
  }
}
