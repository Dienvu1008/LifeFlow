// Task actions shared by the Tasks tab and the Calendar tab: completing with
// the open-subtasks question (OQ-R3), reporting a refused command, and the
// row of one scheduled task occurrence (P02 T6a/T6b).
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foundation/foundation.dart';

import 'habit_text.dart';
import 'l10n.dart';
import 'messages.dart';
import 'providers.dart';
import 'schedule_text.dart';
import 'screens/extra_time_editor.dart';
import 'screens/focus_page.dart';
import 'screens/schedule_editor.dart';
import 'screens/time_page.dart';
import 'task_tree.dart';
import 'widgets/place_links.dart' show openPlaceOnMap;
import 'widgets/schedule_fields.dart';

enum _CompleteChoice { withSubtasks, onlyThis }

/// OQ-R3: with open subtasks the user chooses between the two commands.
Future<void> completeTask(BuildContext context, WidgetRef ref, TaskRow row) async {
  var withDescendants = false;
  if (row.hasOpenChildren) {
    final choice = await showDialog<_CompleteChoice>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('This task has open subtasks'),
        content: const Text('Complete the subtasks too, or only this task?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, _CompleteChoice.onlyThis), child: const Text('Only this task')),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, _CompleteChoice.withSubtasks), child: const Text('With subtasks')),
        ],
      ),
    );
    if (choice == null || !context.mounted) return;
    withDescendants = choice == _CompleteChoice.withSubtasks;
  }
  await reportResult(context, ref.read(taskServiceProvider).complete(row.task.id, withDescendants: withDescendants));
}

/// Shows a failure as a snackbar; success needs no message (lists update).
/// Returns the result.
Future<CommandResult> reportResult(BuildContext context, Future<CommandResult> pending) async {
  final result = await pending;
  if (result is CommandFailure && context.mounted) {
    showMessage(context, describeFailure(result));
  }
  return result;
}

void showMessage(BuildContext context, String message, {SnackBarAction? action}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message), action: action));
}

/// UX6 (ADR-0117), UX10 (ADR-0121): the time of [i]: an occurrence of a
/// repeat, an extra time, or the one time of a task that does not repeat
/// (whose ticks are the task's own, ChecklistTime.ownTicks).
ChecklistTime checklistTimeOf(AgendaItem i) {
  if (i.isExtra) return ChecklistTime.ofExtra(i.taskId, i.extraId!, originalDate: i.isRepeating ? i.originalDate : null);
  return ChecklistTime.ofRule(i.taskId, i.originalDate, repeats: i.isRepeating);
}

/// The actions of one time of a task (its item's menu, and its time page's).
List<PopupMenuEntry<_OccurrenceAction>> _taskMenu(BuildContext context, AgendaItem i,
        {required bool showBox, required bool auto, required bool done, required PlaceInput? place}) =>
    [

          if (!showBox && !auto)

            PopupMenuItem(

              key: const Key('menu-toggle-done'),

              value: _OccurrenceAction.toggleDone,

              child: Text(i.isDone ? context.l10n.itMarkNotCompleted : context.l10n.itMarkCompleted),

            ),

          if (place != null && mapUrlOf(place) != null)

            PopupMenuItem(key: const Key('menu-open-map'), value: _OccurrenceAction.openMap, child: Text(context.l10n.placeOpenMap)),

          if (!done) const PopupMenuItem(value: _OccurrenceAction.focus, child: Text('Focus…')),

          // P06c: an extra time is changed or dropped on its own; one that

          // repeats has its own skip and move, like the item's rule.

          if (i.isRepeating || i.isExtra)

            const PopupMenuItem(value: _OccurrenceAction.skip, child: Text('Skip this time')),

          if (i.isExtra && i.isRepeating) ...[

            PopupMenuItem(value: _OccurrenceAction.move, child: Text(context.l10n.extraMove)),

            if (i.isMoved)

              PopupMenuItem(value: _OccurrenceAction.undoChange, child: Text(context.l10n.extraUndoChange)),

            PopupMenuItem(value: _OccurrenceAction.editExtraRepeat, child: Text(context.l10n.extraEditRepeat)),

            PopupMenuItem(value: _OccurrenceAction.removeExtra, child: Text(context.l10n.extraRemoveAll)),

          ],

          if (i.isExtra && !i.isRepeating)

            PopupMenuItem(value: _OccurrenceAction.changeExtra, child: Text(context.l10n.extraChange)),

          PopupMenuItem(value: _OccurrenceAction.addExtra, child: Text(context.l10n.extraAdd)),

          if (!i.isExtra) ...[

            if (i.isRepeating) ...[

              const PopupMenuItem(value: _OccurrenceAction.move, child: Text('Move this time…')),

              if (i.isMoved)

                const PopupMenuItem(value: _OccurrenceAction.undoChange, child: Text('Undo the change to this time')),

            ],

            PopupMenuItem(

                value: _OccurrenceAction.schedule,

                child: Text(i.isRepeating ? 'Edit the whole repeat…' : 'Schedule…')),

          ],
    ];

/// UX10 (ADR-0121): the menu of one time of a task, as on its item.
class TaskTimeMenu extends ConsumerWidget {
  const TaskTimeMenu({super.key, required this.item, required this.row, required this.today});
  final AgendaItem item;
  final TaskRow? row;
  final LocalDate today;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final i = item;
    final tracked = ref.watch(trackedProvider).valueOrNull?[i.taskId];
    final auto = tracked != null && tracked.completion == CompletionMode.automatic;
    final done = auto && !i.isExtra ? isDoneAutomatically(tracked, i.originalDate) : i.isDone;
    final showBox = (ref.watch(appearanceProvider).valueOrNull ?? const AppearanceSettings()).completeButton;
    final place = i.place ?? ref.watch(tasksByIdProvider)[i.taskId]?.place;
    final tile = TaskOccurrenceTile(item: i, row: row, today: today);
    return PopupMenuButton<_OccurrenceAction>(
      key: const Key('time-menu'),
      tooltip: context.l10n.actionsForTitle(i.title),
      onSelected: (a) => tile._onAction(context, ref, a),
      itemBuilder: (_) => _taskMenu(context, i, showBox: showBox, auto: auto, done: done, place: place),
    );
  }
}

enum _OccurrenceAction { toggleDone, openMap, focus, skip, move, undoChange, schedule, addExtra, changeExtra, editExtraRepeat, removeExtra }

/// One occurrence of a scheduled task (Today, Upcoming, Calendar). A
/// repeating task is ticked one occurrence at a time (D5); "only this time"
/// changes are offered for it (D4).
class TaskOccurrenceTile extends ConsumerWidget {
  const TaskOccurrenceTile({
    super.key,
    required this.item,
    required this.row,
    required this.today,
    this.showDate = false,
    this.showTimes = true,
    this.conflictWith = const [],
    this.inSheet = false,
    this.showMarks = true,
  });
  final AgendaItem item;

  /// UX16 (ADR-0132): "Repeats", "Another time" and "Moved" (not on the
  /// Timeline, where the item's sheet and page say it).
  final bool showMarks;

  /// UX10 (ADR-0121): shown in a time's sheet: a tap opens the time's page
  /// (in a list a tap opens the sheet).
  final bool inSheet;

  /// The task's row in the tree (for the open-subtasks question and its
  /// current schedule), if loaded.
  final TaskRow? row;
  final LocalDate today;

  /// Show the date in the subtitle (rows not grouped by date).
  final bool showDate;

  /// Show the start time in the subtitle (false in the Timeline, which has
  /// a time column, P03 UX U4).
  final bool showTimes;

  /// Titles of items this one overlaps (D7: shown, never resolved).
  final List<String> conflictWith;

  String _subtitle(String zone) {
    final s = item.start, e = item.end, d = item.deadline;
    // UX12 (ADR-0128): the device's clock, without a zone; in a sheet, the
    // item's own time too when its zone shows another.
    final ds = s == null ? null : (item.deviceStart ?? s);
    final de = e == null ? null : (item.deviceEnd ?? (s == null ? item.deviceStart : null) ?? e);
    final dd = d == null ? null : (s == null && e == null ? (item.deviceStart ?? d) : d);
    String t(SchedulePointInput own, SchedulePointInput shown) => deviceTimeText(own, shown, withZone: inSheet);
    final parts = <String>[
      if (item.isOverdue) 'Planned ${formatDate(item.date, today: today)}',
      if (showDate && !item.isOverdue) formatDate(item.date, today: today),
      if (showTimes && s != null && ds != null && ds.isTimed)
        de != null && de.isTimed && de.date == ds.date && e!.zone == s.zone
            ? '${t(s, ds)}–${de.time}'
            : t(s, ds),
      if (ds != null && de != null && de.date != ds.date)
        'Until ${formatDate(de.date, today: today)}${de.isTimed ? ' ${t(e!, de)}' : ''}'
      else if (s == null && e != null && de != null && de.isTimed)
        'Ends ${t(e, de)}',
      if (d != null && dd != null) 'Due ${formatDate(dd.date, today: today)}${dd.isTimed ? ' ${t(d, dd)}' : ''}',
      if (showMarks && item.isRepeating) 'Repeats',
      if (showMarks && item.isExtra) 'Another time',
      if (showMarks && item.isMoved) 'Moved',
    ];
    return parts.join(' · ');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final i = item;
    final subtitle = _subtitle(ref.watch(deviceZoneProvider));
    // P03 T6a: a tracked task shows its running period; with automatic
    // completion the box shows the derived state and is not ticked (D8).
    final tracked = ref.watch(trackedProvider).valueOrNull?[i.taskId];
    final auto = tracked != null && tracked.completion == CompletionMode.automatic;
    // P06c (ADR-0096): a habit counts its periods from the rule only; an extra
    // time is ticked on its own (never derived).
    final done = auto && !i.isExtra ? isDoneAutomatically(tracked, i.originalDate) : i.isDone;
    final period =
        tracked == null || i.isExtra || !inCurrentPeriod(tracked, i.originalDate) ? null : currentPeriodLine(tracked);
    // UX4 (ADR-0115): the box can be hidden (Settings > Appearance); then
    // the options menu offers it.
    final showBox = (ref.watch(appearanceProvider).valueOrNull ?? const AppearanceSettings()).completeButton;
    // UX4: the parents' titles above the task's, the level-1 task first.
    final byId = ref.watch(tasksByIdProvider);
    final ancestors = ancestorTitlesOf(byId, i.taskId);
    // UX5 (ADR-0116): where it happens, and the map.
    // UX8 (ADR-0119): this time's place, else its repeat's, else the task's.
    final place = i.place ?? byId[i.taskId]?.place;
    final placeLine = place?.summary ?? '';
    // UX9 (ADR-0120): its subtree (those of this time; not the ones with their
    // own time, which are items of their own).
    final subtree = subtreeOf(byId.values, i.taskId, chosen: i.subtaskIds);
    final titleText = Text(
      i.title,
      style: done ? const TextStyle(decoration: TextDecoration.lineThrough) : null,
    );
    return ListTile(
      key: ValueKey('agenda-${i.taskId}@${i.originalDate}${i.extraId == null ? '' : '#${i.extraId}'}'),
      leading: showBox
          ? Checkbox(
              value: done,
              semanticLabel: auto
                  ? (done ? 'Done from measurements: ${i.title}' : 'Not reached yet: ${i.title}')
                  : i.isDone
                      ? 'Mark as not done: ${i.title}'
                      : 'Complete ${i.title}',
              onChanged: auto ? null : (_) => _toggle(context, ref),
            )
          : null,
      title: ancestors.isEmpty
          ? titleText
          : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                ancestors.join(' / '),
                key: ValueKey('path-${i.taskId}'),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
              titleText,
            ]),
      // UX10 (ADR-0121): a tap shows the time's sheet; in the sheet, its page.
      onTap: () => inSheet
          ? openTaskTimePage(context, i, row: row, fromSheet: true)
          : showTaskTimeSheet(context, i, row: row, today: today),
      subtitle: subtitle.isEmpty && conflictWith.isEmpty && period == null && placeLine.isEmpty && subtree.isEmpty
          ? null
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (subtitle.isNotEmpty) Text(subtitle),
                if (placeLine.isNotEmpty)
                  Row(key: ValueKey('place-${i.taskId}'), children: [
                    const Icon(Icons.place_outlined, size: 14),
                    const SizedBox(width: 2),
                    Flexible(child: Text(placeLine, maxLines: 2, overflow: TextOverflow.ellipsis)),
                  ]),
                if (period != null) Text(period, key: ValueKey('period-${i.taskId}')),
                if (conflictWith.isNotEmpty) ConflictBadge(conflictWith),
                // UX9 (ADR-0120): the subtasks this time carries.
                // UX12 (ADR-0128): open at once in a time's sheet.
                if (subtree.isNotEmpty) ItemSubtree(item: i, rows: subtree, alwaysOpen: inSheet),
              ],
            ),
      trailing: PopupMenuButton<_OccurrenceAction>(
        tooltip: 'Actions for ${i.title}',
        onSelected: (a) => _onAction(context, ref, a),
        itemBuilder: (_) => _taskMenu(context, i, showBox: showBox, auto: auto, done: done, place: place),
      ),
    );
  }

  Future<void> _toggle(BuildContext context, WidgetRef ref) => setTimeDone(context, ref, item, row, done: !item.isDone);

  Future<void> _onAction(BuildContext context, WidgetRef ref, _OccurrenceAction a) async {
    final i = item;
    final scheduling = ref.read(taskSchedulingProvider);
    switch (a) {
      case _OccurrenceAction.toggleDone:
        await _toggle(context, ref);
      case _OccurrenceAction.openMap:
        final place = i.place ?? ref.read(tasksByIdProvider)[i.taskId]?.place;
        if (place != null) await openPlaceOnMap(context, ref, place);
      case _OccurrenceAction.skip when i.isExtra && i.isRepeating:
        await reportResult(
            context, ref.read(extraTimesProvider).changeTaskOccurrence(i.extraId!, i.originalDate, const SkipThisOccurrence()));
      case _OccurrenceAction.skip when i.isExtra:
        await reportResult(context, ref.read(extraTimesProvider).remove(i.extraId!));
      case _OccurrenceAction.move when i.isExtra:
        final picked = await pickLocalDate(context, current: i.date, today: today, help: 'Move this time to');
        if (picked == null || !context.mounted) return;
        await reportResult(context,
            ref.read(extraTimesProvider).changeTaskOccurrence(i.extraId!, i.originalDate, MoveThisOccurrence(picked)));
      case _OccurrenceAction.undoChange when i.isExtra:
        await reportResult(context, ref.read(extraTimesProvider).changeTaskOccurrence(i.extraId!, i.originalDate, null));
      case _OccurrenceAction.addExtra:
        await openExtraTimeEditor(context, ref,
            subject: ExtraTimeSubject.task, subjectId: i.taskId, title: i.title, date: i.date);
      case _OccurrenceAction.changeExtra:
      case _OccurrenceAction.editExtraRepeat:
        final x = (await ref.read(extraTimesProvider).of(ExtraTimeSubject.task, i.taskId))
            .where((x) => x.id == i.extraId)
            .firstOrNull;
        if (x == null || !context.mounted) return;
        await openExtraTimeEditor(context, ref,
            subject: ExtraTimeSubject.task, subjectId: i.taskId, title: i.title, initial: x);
      case _OccurrenceAction.removeExtra:
        await reportResult(context, ref.read(extraTimesProvider).remove(i.extraId!));
      case _OccurrenceAction.skip:
        await reportResult(context, scheduling.changeOccurrence(i.taskId, i.originalDate, const SkipThisOccurrence()));
      case _OccurrenceAction.move:
        final picked = await pickLocalDate(context, current: i.date, today: today, help: 'Move this time to');
        if (picked == null || !context.mounted) return;
        await reportResult(context, scheduling.changeOccurrence(i.taskId, i.originalDate, MoveThisOccurrence(picked)));
      case _OccurrenceAction.focus:
        // D5: the session is for this occurrence of a repeating task.
        await startFocus(context, ref,
            taskId: i.taskId, taskTitle: i.title, occurrenceDate: i.isRepeating && !i.isExtra ? i.originalDate : null);
      case _OccurrenceAction.undoChange:
        await reportResult(context, scheduling.changeOccurrence(i.taskId, i.originalDate, null));
      case _OccurrenceAction.schedule:
        final initial = row?.task.schedule ?? await scheduling.scheduleOf(i.taskId);
        if (!context.mounted) return;
        await openScheduleEditor(context, ref, taskId: i.taskId, title: i.title, initial: initial);
    }
  }
}

/// D7: an overlap is shown, never resolved. Readable without colour.
class ConflictBadge extends StatelessWidget {
  const ConflictBadge(this.others, {super.key});
  final List<String> others;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.error;
    final text = 'Overlaps ${others.join(', ')}';
    return Semantics(
      label: text,
      excludeSemantics: true,
      child: Row(
        key: const Key('conflict-badge'),
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.warning_amber_rounded, size: 16, color: color),
          const SizedBox(width: 4),
          Flexible(
            child: Text(text,
                maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: color, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

/// UX9 (ADR-0120): the items whose subtree is open (folded by default).
final openSubtreesProvider = StateProvider<Set<String>>((ref) => <String>{});

/// The subtasks a time carries, under its item: folded to "2 of 4
/// subtasks"; open, each with its box. A time of a repeat (or an extra time)
/// ticks them for that time only, and a direct subtask can be taken off that
/// time; a one-off task's item ticks the subtasks themselves.
class ItemSubtree extends ConsumerWidget {
  const ItemSubtree({super.key, required this.item, required this.rows, this.alwaysOpen = false, this.ticks = true});
  final AgendaItem item;
  final List<SubtreeRow> rows;

  /// UX10 (ADR-0121): on a time's page: always open; seen from the repeat
  /// ([ticks] false), nothing is ticked or taken off.
  final bool alwaysOpen;
  final bool ticks;

  String get _key => '${item.taskId}@${item.originalDate}${item.extraId == null ? '' : '#${item.extraId}'}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final time = checklistTimeOf(item);
    // UX10: a time that owns its ticks ticks them for itself; the one time of
    // a task that does not repeat ticks the subtasks themselves.
    final own = time.ownTicks;
    bool doneOf(TaskView t) => own ? item.doneSubtasks.contains(t.id) : t.isDone;
    final done = rows.where((r) => doneOf(r.task)).length;
    final open = alwaysOpen || ref.watch(openSubtreesProvider).contains(_key);
    final theme = Theme.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (!alwaysOpen)
      InkWell(
        key: ValueKey('subtree-toggle-$_key'),
        onTap: () {
          final s = {...ref.read(openSubtreesProvider)};
          s.contains(_key) ? s.remove(_key) : s.add(_key);
          ref.read(openSubtreesProvider.notifier).state = s;
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(open ? Icons.expand_less : Icons.expand_more, size: 16),
            const SizedBox(width: 2),
            // UX12: wraps in a narrow row rather than overflow.
            Flexible(
              child: Text(l.subtreeCount(done, rows.length),
                  key: ValueKey('subtree-count-$_key'), style: theme.textTheme.bodySmall),
            ),
          ]),
        ),
      ),
      if (open)
        for (final r in rows)
          Padding(
            key: ValueKey('subtree-row-${r.task.id}'),
            padding: EdgeInsetsDirectional.only(start: (r.depth - 1) * 16.0),
            child: Row(children: [
              SizedBox(
                width: 32,
                height: 32,
                child: Checkbox(
                  key: ValueKey('subtree-tick-${r.task.id}'),
                  value: doneOf(r.task),
                  semanticLabel: doneOf(r.task) ? l.ovMarkNotDone(r.task.title) : l.ovComplete(r.task.title),
                  onChanged: !ticks
                      ? null
                      : (v) => reportResult(
                      context,
                      own
                          ? ref.read(taskChecklistsProvider).tickSubtask(time, r.task.id, done: v ?? false)
                          : (v ?? false)
                              ? ref.read(taskServiceProvider).complete(r.task.id, withDescendants: false)
                              : ref.read(taskServiceProvider).reopen(r.task.id)),
                ),
              ),
              Expanded(
                child: Text(r.task.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: doneOf(r.task) ? const TextStyle(decoration: TextDecoration.lineThrough) : null),
              ),
              if (ticks && own && r.depth == 1)
                IconButton(
                  key: ValueKey('subtree-remove-${r.task.id}'),
                  tooltip: l.subtreeRemove(r.task.title),
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.remove_circle_outline, size: 18),
                  onPressed: () => reportResult(
                      context,
                      // Of what this time has (else every direct subtask), all but this one.
                      ref.read(taskChecklistsProvider).setSubtasks(time, TimeLayer.occurrence, [
                        for (final id in item.subtaskIds ??
                            [for (final t in ref.read(tasksByIdProvider).values) if (t.parentId == item.taskId) t.id])
                          if (id != r.task.id) id
                      ])),
                ),
            ]),
          ),
    ]);
  }
}

/// UX10 (ADR-0121): marks the time [i] done or not, as its item's box does:
/// one time of a repeat or an extra time; a one-off task itself (asking
/// about its open subtasks). True when the change was made.
Future<bool> setTimeDone(BuildContext context, WidgetRef ref, AgendaItem i, TaskRow? row, {required bool done}) async {
  // P06c: an extra time has its own tick; a repeating one, one per time.
  if (i.isExtra) {
    final extras = ref.read(extraTimesProvider);
    final r = await reportResult(
        context,
        i.isRepeating
            ? extras.setOccurrenceDone(i.extraId!, i.originalDate, done: done)
            : extras.setDone(i.extraId!, done: done));
    return r is CommandOk;
  }
  // D5: a repeating task is done one occurrence at a time; it stays open.
  if (i.isRepeating) {
    final r = await reportResult(
        context, ref.read(taskSchedulingProvider).setOccurrenceDone(i.taskId, i.originalDate, done: done));
    return r is CommandOk;
  }
  if (!done) return await reportResult(context, ref.read(taskServiceProvider).reopen(i.taskId)) is CommandOk;
  if (row == null) {
    return await reportResult(context, ref.read(taskServiceProvider).complete(i.taskId, withDescendants: false)) is CommandOk;
  }
  await completeTask(context, ref, row);
  return true;
}