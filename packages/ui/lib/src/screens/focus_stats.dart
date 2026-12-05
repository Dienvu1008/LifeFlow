// UX2 (ADR-0109): the Focus destination and the focus section of a task's page.
//   periods   today, the last 7 days, all time: the time focused and the sessions
//   days      the last 14 days as bars, today last
//   tasks     by task, the most focused first, with "Focus without a task"; a
//             tap opens the task's page
//   a task    on its page: in all, on average, the last day, recent sessions
// Only the sessions that were saved when they ended count (execution records).
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foundation/foundation.dart';
import 'package:intl/intl.dart' show DateFormat;
import '../l10n.dart';
import '../providers.dart';
import '../shell.dart' show shellMenuButton;
import '../widgets/options_menu.dart';
import 'focus_page.dart' show startFocus;
import 'task_page.dart' show openTaskPage;

/// "1 h 25 min", "25 min", "Less than a minute".
String focusTimeText(BuildContext context, Duration d) {
  final l = context.l10n;
  if (d < const Duration(minutes: 1)) return l.fsLessThanMinute;
  final h = d.inHours, m = d.inMinutes % 60;
  return h == 0 ? l.fsMinutes(m) : l.fsHoursMinutes(h, m);
}

String focusDayText(LocalDate d) => DateFormat('EEE dd MMM').format(DateTime(d.year, d.month, d.day));

class FocusStatsScreen extends ConsumerWidget {
  const FocusStatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final stats = ref.watch(focusStatsProvider);
    return Scaffold(
      appBar: AppBar(
        leading: shellMenuButton(context),
        title: Text(l.navFocus),
        actions: [
          IconButton(
            key: const Key('focus-stats-start'),
            tooltip: l.fsStart,
            icon: const Icon(Icons.timer_outlined),
            onPressed: () => startFocus(context, ref),
          ),
          const OptionsMenu(),
        ],
      ),
      body: stats.when(
        skipLoadingOnReload: true,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => Center(child: Text(l.docCouldNotLoad)),
        data: (s) => Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: s.all.sessions == 0 ? _Empty(onStart: () => startFocus(context, ref)) : _Stats(s),
          ),
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.onStart});
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.timer_outlined, size: 48, color: Theme.of(context).colorScheme.outline),
            const SizedBox(height: 16),
            Text(context.l10n.fsEmpty, key: const Key('focus-stats-empty'), textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton.icon(onPressed: onStart, icon: const Icon(Icons.play_arrow), label: Text(context.l10n.fsStart)),
          ]),
        ),
      );
}

class _Stats extends StatelessWidget {
  const _Stats(this.s);
  final FocusStatsView s;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    Widget heading(String text) => Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
          child: Text(text, style: theme.textTheme.titleSmall),
        );
    return ListView(
      key: const Key('focus-stats'),
      padding: const EdgeInsets.only(bottom: 32),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
          child: LayoutBuilder(builder: (context, box) {
            // Three in a row when they fit, else one under the other.
            final width = box.maxWidth >= 480 ? (box.maxWidth - 16) / 3 : box.maxWidth;
            return Wrap(spacing: 8, runSpacing: 8, children: [
              for (final (key, label, total) in [
                ('focus-today', l.fsToday, s.today),
                ('focus-week', l.fsLast7, s.week),
                ('focus-all', l.fsAllTime, s.all),
              ])
                SizedBox(width: width, child: _TotalCard(key: Key(key), label: label, total: total)),
            ]);
          }),
        ),
        heading(l.fsLast14),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: _DayBars(s.days)),
        heading(l.fsByTask),
        for (final t in s.byTask) _TaskRow(t, max: s.byTask.first.total.focused),
      ],
    );
  }
}

class _TotalCard extends StatelessWidget {
  const _TotalCard({super.key, required this.label, required this.total});
  final String label;
  final FocusTotal total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: theme.textTheme.labelLarge),
          const SizedBox(height: 4),
          Text(focusTimeText(context, total.focused), style: theme.textTheme.titleLarge),
          Text(context.l10n.fsSessions(total.sessions), style: theme.textTheme.bodySmall),
        ]),
      ),
    );
  }
}

/// The days as bars of the same scale, today last and in the strong colour.
class _DayBars extends StatelessWidget {
  const _DayBars(this.days);
  final List<FocusDayTotal> days;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final most = days.fold<int>(0, (m, d) => d.total.focused.inSeconds > m ? d.total.focused.inSeconds : m);
    const barMax = 96.0;
    return SizedBox(
      key: const Key('focus-days'),
      height: barMax + 36,
      child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        for (final (i, d) in days.indexed)
          Expanded(
            child: Semantics(
              label: context.l10n.fsDayBar(focusDayText(d.day), focusTimeText(context, d.total.focused)),
              excludeSemantics: true,
              child: Tooltip(
                message: context.l10n.fsDayBar(focusDayText(d.day), focusTimeText(context, d.total.focused)),
                child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                  Container(
                    key: ValueKey('focus-day-${d.day}'),
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    height: most == 0 ? 0 : (barMax * d.total.focused.inSeconds / most).clamp(d.total.sessions > 0 ? 2.0 : 0.0, barMax),
                    decoration: BoxDecoration(
                      color: i == days.length - 1 ? theme.colorScheme.primary : theme.colorScheme.primaryContainer,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(3)),
                    ),
                  ),
                  const SizedBox(height: 4),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(DateFormat('dd').format(DateTime(d.day.year, d.day.month, d.day.day)), style: theme.textTheme.labelSmall),
                  ),
                ]),
              ),
            ),
          ),
      ]),
    );
  }
}

class _TaskRow extends StatelessWidget {
  const _TaskRow(this.t, {required this.max});
  final FocusTaskTotal t;
  final Duration max;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final name = t.taskId == null ? l.fsNoTask : (t.gone ? l.fsGoneTask : (t.title ?? l.fsGoneTask));
    final opens = t.taskId != null && !t.gone;
    final line = [l.fsSessions(t.total.sessions), l.fsLastDay(focusDayText(t.lastDay))].join(' · ');
    return ListTile(
      key: ValueKey('focus-task-${t.taskId ?? 'none'}'),
      leading: Icon(t.taskId == null ? Icons.timer_outlined : Icons.check_box_outlined),
      title: Text(name, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(line),
        const SizedBox(height: 4),
        LinearProgressIndicator(value: max.inSeconds == 0 ? 0 : t.total.focused.inSeconds / max.inSeconds),
      ]),
      trailing: Text(focusTimeText(context, t.total.focused)),
      onTap: opens ? () => openTaskPage(context, t.taskId!) : null,
    );
  }
}

/// On a task's page: what was focused on it.
class TaskFocusSection extends ConsumerWidget {
  const TaskFocusSection({super.key, required this.taskId});
  final String taskId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final v = ref.watch(taskFocusProvider(taskId)).valueOrNull ?? TaskFocusView.none;
    if (v.total.sessions == 0) {
      return ListTile(
        key: const Key('task-focus-none'),
        leading: const Icon(Icons.timer_outlined),
        title: Text(l.fsTaskSection),
        subtitle: Text(l.fsTaskNone),
      );
    }
    final local = MaterialLocalizations.of(context);
    String clock(Instant i) => local.formatTimeOfDay(TimeOfDay.fromDateTime(i.utc.toLocal()));
    final average = [l.fsTaskAverage(focusTimeText(context, v.total.average)), l.fsLastDay(focusDayText(v.lastDay!))].join(' · ');
    String when(FocusEntry e) => [focusDayText(e.day), [clock(e.start), clock(e.end)].join(' – ')].join(' · ');
    return ExpansionTile(
      key: const Key('task-focus'),
      leading: const Icon(Icons.timer_outlined),
      title: Text(l.fsTaskSummary(focusTimeText(context, v.total.focused), l.fsSessions(v.total.sessions))),
      subtitle: Text(average),
      children: [
        ListTile(dense: true, title: Text(l.fsRecent, style: Theme.of(context).textTheme.labelLarge)),
        for (final e in v.recent)
          ListTile(
            key: ValueKey('task-focus-${e.sessionId}'),
            dense: true,
            title: Text(when(e)),
            trailing: Text(focusTimeText(context, e.focused)),
          ),
      ],
    );
  }
}
