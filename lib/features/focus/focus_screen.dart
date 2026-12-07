import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../design_system/awaken_theme.dart';
import '../../design_system/components/precision_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/awaken_database.dart';
import '../../core/productivity/productivity_repository.dart';
import '../../core/productivity/productivity_calculations.dart';
import '../../core/scheduling/date_utils.dart';
import 'focus_repository.dart';

class FocusScreen extends ConsumerStatefulWidget {
  const FocusScreen({super.key});

  @override
  ConsumerState<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends ConsumerState<FocusScreen>
    with WidgetsBindingObserver {
  Timer? ticker;

  final title = TextEditingController(text: 'Focus session');
  final duration = TextEditingController(text: '25');
  final category = TextEditingController(text: 'General');

  String mode = 'pomodoro';
  bool busy = false;
  bool showSetup = false;
  bool dial = true;
  bool completionSound = true;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    ticker = Timer.periodic(const Duration(seconds: 1), (_) => refresh());
  }

  @override
  void dispose() {
    ticker?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    title.dispose();
    duration.dispose();
    category.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      refresh();
    }
  }

  Future<void> perform(Future<void> Function() action) async {
    if (busy || !mounted) return;

    setState(() => busy = true);
    await HapticFeedback.lightImpact();

    try {
      await action();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$error')));
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  void refresh() {
    if (!mounted) return;

    setState(() {});

    final sessions = ref.read(focusSessionsProvider).asData?.value;

    if (sessions == null || busy) return;

    for (final session in sessions) {
      if (session.status == 'running' &&
          session.mode != 'stopwatch' &&
          FocusRepository.elapsed(session) >= session.plannedSeconds) {
        perform(() async {
          await ref.read(focusRepositoryProvider).finish(session);
          if (completionSound) await SystemSound.play(SystemSoundType.alert);
        });
        break;
      }
    }
  }

  String formatSeconds(int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    final s = seconds % 60;

    String pad(int n) => n.toString().padLeft(2, '0');

    return h > 0 ? '${pad(h)}:${pad(m)}:${pad(s)}' : '${pad(m)}:${pad(s)}';
  }

  Future<String?> prompt(String label) async {
    final controller = TextEditingController();

    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(label),
        content: TextField(controller: controller, autofocus: true),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    controller.dispose();
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final sessions = ref.watch(focusSessionsProvider);
    final targets = ref.watch(focusTargetsProvider);

    final repository = ref.read(focusRepositoryProvider);

    if (sessions.hasError || targets.hasError) {
      return Center(
        child: FilledButton(
          onPressed: () {
            ref.invalidate(focusSessionsProvider);
            ref.invalidate(focusTargetsProvider);
          },
          child: const Text('Retry'),
        ),
      );
    }

    if (!sessions.hasValue || !targets.hasValue) {
      return const Center(child: CircularProgressIndicator());
    }

    final all = [...sessions.requireValue]
      ..sort((a, b) => b.startedAtUtc.compareTo(a.startedAtUtc));

    final active = all
        .where((s) => s.status == 'running' || s.status == 'paused')
        .firstOrNull;

    final elapsed = active == null ? 0 : FocusRepository.elapsed(active);

    final display = active == null
        ? (mode == 'stopwatch' ? 0 : (int.tryParse(duration.text) ?? 0) * 60)
        : active.mode == 'stopwatch'
        ? elapsed
        : (active.plannedSeconds - elapsed)
              .clamp(0, active.plannedSeconds)
              .toInt();

    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Focus',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
          ),
          const TabBar(
            tabs: [
              Tab(text: 'Timer'),
              Tab(text: 'History'),
              Tab(text: 'Statistics'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 480),
                      child: Column(
                        children: [
                          if (active == null) ...[
                            Wrap(
                              spacing: 8,
                              children: [
                                for (final item in [
                                  ('pomodoro', 'Pomodoro', 25),
                                  ('short_break', 'Short break', 5),
                                  ('long_break', 'Long break', 15),
                                  ('stopwatch', 'Stopwatch', 0),
                                ])
                                  ChoiceChip(
                                    label: Text(item.$2),
                                    selected: mode == item.$1,
                                    onSelected: (_) {
                                      setState(() {
                                        mode = item.$1;
                                        duration.text = '${item.$3}';
                                      });
                                    },
                                  ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: () =>
                                  setState(() => showSetup = !showSetup),
                              icon: const Icon(Icons.tune),
                              label: Text(
                                showSetup
                                    ? 'Hide session settings'
                                    : 'Session settings',
                              ),
                            ),
                            AnimatedSize(
                              duration: MediaQuery.disableAnimationsOf(context)
                                  ? Duration.zero
                                  : PrecisionTokens.of(context).motion,
                              curve: Curves.easeOutCubic,
                              child: showSetup
                                  ? Column(
                                      children: [
                                        TextField(
                                          controller: title,
                                          decoration: const InputDecoration(
                                            labelText: 'Session name',
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        TextField(
                                          controller: category,
                                          decoration: const InputDecoration(
                                            labelText: 'Category',
                                          ),
                                        ),
                                        if (mode != 'stopwatch') ...[
                                          const SizedBox(height: 10),
                                          TextField(
                                            controller: duration,
                                            keyboardType: TextInputType.number,
                                            onChanged: (_) => setState(() {}),
                                            decoration: const InputDecoration(
                                              labelText: 'Duration in minutes',
                                            ),
                                          ),
                                        ],
                                      ],
                                    )
                                  : const SizedBox.shrink(),
                            ),
                          ],
                          const SizedBox(height: 12),
                          PrecisionSurface(
                            child: Column(
                              children: [
                                Text(
                                  active?.title ?? title.text,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                                Text(
                                  active?.status ?? 'Ready',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const SizedBox(height: 16),
                                ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxWidth: 300,
                                  ),
                                  child: AspectRatio(
                                    aspectRatio: 1,
                                    child: PrecisionRing(
                                      dial: dial,
                                      value: active == null
                                          ? 1
                                          : active.mode == 'stopwatch'
                                          ? 1
                                          : 1 -
                                                ProductivityCalculations.progress(
                                                  elapsed,
                                                  active.plannedSeconds,
                                                ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(42),
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                            formatSeconds(display),
                                            style: PrecisionTokens.of(
                                              context,
                                            ).digits(context),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Wrap(
                                  spacing: 8,
                                  children: [
                                    FilterChip(
                                      label: const Text('Dial marks'),
                                      selected: dial,
                                      onSelected: (v) =>
                                          setState(() => dial = v),
                                    ),
                                    FilterChip(
                                      label: const Text('Completion sound'),
                                      selected: completionSound,
                                      onSelected: (v) =>
                                          setState(() => completionSound = v),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          if (active == null)
                            FilledButton.icon(
                              onPressed: busy
                                  ? null
                                  : () => perform(() async {
                                      final minutes =
                                          int.tryParse(duration.text) ?? 0;

                                      await repository.start(
                                        mode: mode,
                                        minutes: minutes,
                                        title: title.text,
                                        category: category.text,
                                      );
                                    }),
                              icon: const Icon(Icons.play_arrow),
                              label: const Text('Start session'),
                            )
                          else
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                FilledButton.icon(
                                  onPressed: busy
                                      ? null
                                      : () => perform(
                                          () => active.status == 'running'
                                              ? repository.pause(active)
                                              : repository.resume(active),
                                        ),
                                  icon: Icon(
                                    active.status == 'running'
                                        ? Icons.pause
                                        : Icons.play_arrow,
                                  ),
                                  label: Text(
                                    active.status == 'running'
                                        ? 'Pause'
                                        : 'Resume',
                                  ),
                                ),
                                OutlinedButton(
                                  onPressed: busy
                                      ? null
                                      : () => perform(
                                          () => repository.finish(active),
                                        ),
                                  child: const Text('Finish'),
                                ),
                                TextButton(
                                  onPressed: busy
                                      ? null
                                      : () => perform(
                                          () => repository.finish(
                                            active,
                                            cancelled: true,
                                          ),
                                        ),
                                  child: const Text('Cancel'),
                                ),
                                OutlinedButton(
                                  onPressed: busy
                                      ? null
                                      : () async {
                                          final text = await prompt(
                                            'Log distraction',
                                          );

                                          if (text == null ||
                                              text.trim().isEmpty) {
                                            return;
                                          }

                                          await perform(
                                            () => repository.distraction(
                                              active,
                                              text.trim(),
                                            ),
                                          );
                                        },
                                  child: const Text('Distraction'),
                                ),
                              ],
                            ),
                          const SizedBox(height: 20),
                          const Text(
                            'Sessions recover from saved timestamps. '
                            'Background alarms are not enabled.',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                ListView(
                  padding: const EdgeInsets.all(12),
                  children: [
                    for (final session in all)
                      Card(
                        child: ListTile(
                          title: Text(session.title),
                          subtitle: Text(
                            '${session.status} Â· ${session.category}\n'
                            '${DateTime.fromMillisecondsSinceEpoch(session.startedAtUtc).toLocal()}',
                          ),
                          trailing: Text(
                            formatSeconds(FocusRepository.elapsed(session)),
                          ),
                        ),
                      ),
                  ],
                ),
                statistics(all, targets.requireValue, repository),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget statistics(
    List<FocusSession> sessions,
    List<FocusTarget> targets,
    FocusRepository repository,
  ) {
    final today = ScheduleDates.dayOnly(DateTime.now());
    final week = ScheduleDates.weekStart(today);

    final completed = sessions.where(
      (s) => s.status == 'completed' && !s.mode.endsWith('break'),
    );

    final dailySeconds = completed
        .where(
          (s) => ScheduleDates.sameDay(
            DateTime.fromMillisecondsSinceEpoch(s.startedAtUtc),
            today,
          ),
        )
        .fold<int>(0, (total, s) => total + s.accumulatedSeconds);

    final weeklySeconds = completed
        .where((s) {
          final date = DateTime.fromMillisecondsSinceEpoch(s.startedAtUtc);

          return !date.isBefore(week) &&
              date.isBefore(ScheduleDates.addDays(week, 7));
        })
        .fold<int>(0, (total, s) => total + s.accumulatedSeconds);

    final lifetimeSeconds = completed.fold<int>(
      0,
      (total, s) => total + s.accumulatedSeconds,
    );

    final distractions = sessions.fold<int>(
      0,
      (total, s) => total + (jsonDecode(s.distractionsJson) as List).length,
    );

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (final entry in [
          ('daily', dailySeconds),
          ('weekly', weeklySeconds),
        ])
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Builder(
                builder: (context) {
                  final target = targets
                      .where((t) => t.period == entry.$1)
                      .firstOrNull;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${entry.$1} focus',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(formatSeconds(entry.$2)),
                      if (target != null)
                        LinearProgressIndicator(
                          value: ProductivityCalculations.progress(
                            entry.$2,
                            target.targetMinutes * 60,
                          ),
                        ),
                      TextButton(
                        onPressed: () async {
                          final text = await prompt('Target minutes');

                          final minutes = int.tryParse(text ?? '');

                          if (minutes == null || minutes <= 0) return;

                          await perform(
                            () => repository.setTarget(
                              period: entry.$1,
                              minutes: minutes,
                              existing: target,
                            ),
                          );
                        },
                        child: Text(
                          target == null
                              ? 'Set target'
                              : 'Target: ${target.targetMinutes} min',
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        Card(
          child: ListTile(
            title: const Text('Lifetime focus'),
            subtitle: Text(formatSeconds(lifetimeSeconds)),
          ),
        ),
        Card(
          child: ListTile(
            title: const Text('Completed work sessions'),
            trailing: Text('${completed.length}'),
          ),
        ),
        Card(
          child: ListTile(
            title: const Text('Logged distractions'),
            trailing: Text('$distractions'),
          ),
        ),
      ],
    );
  }
}
