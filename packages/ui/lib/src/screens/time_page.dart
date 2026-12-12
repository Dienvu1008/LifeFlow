// UX10 (ADR-0121): one time of a task or an event. A tap on its item (the
// Timeline, the Calendar) shows its sheet: the item with what this time has
// and two ways on: the time's page, or the whole task or event. The time's
// page shows and changes what this time has (and what every time of its
// repeat has); everything that is the item's own is changed on its own page.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foundation/foundation.dart';
import '../widgets/two_columns.dart';

import '../calendar_layout.dart' show CalendarEntry;
import '../documents/document_page.dart' show ItemDocumentsSection;
import '../l10n.dart';
import '../providers.dart';
import '../schedule_text.dart';
import '../task_actions.dart';
import '../task_tree.dart';
import '../widgets/checklist.dart';
import '../widgets/item_files.dart';
import '../widgets/place_links.dart';
import '../widgets/time_layers.dart';
import 'calendar_screen.dart' show EventTile, EventTimeMenu;
import 'event_editor.dart' show openEventEditor;
import 'task_page.dart' show openTaskPage;
import 'tasks_screen.dart' show showTextDialog;
import '../workspace/workspace.dart';

/// The date and hours of a time: "Today · 09:00–11:00".
/// UX12 (ADR-0128): on the device's clock ([deviceStart], [deviceEnd]), with
/// the item's own time when its zone shows another (a time's page).
String timeLineOf(SchedulePointInput? start, SchedulePointInput? end, LocalDate date,
    {required LocalDate today, required String zone, SchedulePointInput? deviceStart, SchedulePointInput? deviceEnd}) {
  final s = start, e = end;
  final ds = s == null ? null : deviceStart ?? s;
  final de = e == null ? null : deviceEnd ?? e;
  final hours = s != null && ds != null && ds.isTimed
      ? (e != null && de != null && de.isTimed && de.date == ds.date
          ? '${deviceTimeText(s, ds, withZone: true)}–${deviceTimeText(e, de, withZone: true)}'
          : deviceTimeText(s, ds, withZone: true))
      : null;
  return [formatDate(date, today: today), if (hours != null) hours].join(' · ');
}

// --- the sheet ----------------------------------------------------------------

Future<void> showTaskTimeSheet(BuildContext context, AgendaItem item, {TaskRow? row, required LocalDate today}) =>
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: TimeSheetBody(tile: TaskOccurrenceTile(item: item, row: row, today: today, inSheet: true), task: item, row: row),
        ),
      ),
    );

Future<void> showEventTimeSheet(BuildContext context, EventItem event, {required LocalDate today}) => showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: TimeSheetBody(
              tile: EventTile(event: event, entry: CalendarEntry.event(event), today: today, inSheet: true), event: event),
        ),
      ),
    );

/// UX17 (ADR-0133): a time's sheet that is not a route (the Calendar grid's,
/// beside which the grid can still be used) tells how it is closed.
class TimeSheetScope extends InheritedWidget {
  const TimeSheetScope({super.key, required this.close, required super.child});
  final VoidCallback close;

  static TimeSheetScope? maybeOf(BuildContext context) => context.getInheritedWidgetOfExactType<TimeSheetScope>();

  @override
  bool updateShouldNotify(TimeSheetScope old) => false;
}

/// Closes the time's sheet [context] is in: its own way, else its route.
void closeTimeSheet(BuildContext context) {
  final scope = TimeSheetScope.maybeOf(context);
  if (scope != null) {
    scope.close();
  } else {
    Navigator.of(context).pop();
  }
}

/// A time's sheet: its item (box and menu as in the list), what this time
/// has (its notes, its checklist), and the ways on.
class TimeSheetBody extends ConsumerWidget {
  const TimeSheetBody({super.key, required this.tile, this.task, this.event, this.row});
  final Widget tile;
  final AgendaItem? task;
  final EventItem? event;
  final TaskRow? row;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = task, e = event;
    return Column(key: const Key('time-sheet'), mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      tile,
      if (t != null) _TimePreview(item: t),
      // UX11 (ADR-0122): an event's notes of this time.
      if (e != null && (e.notes ?? '').trim().isNotEmpty)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Icon(Icons.notes, size: 16),
            const SizedBox(width: 6),
            Expanded(child: Text(e.notes!.trim(), key: const Key('sheet-notes'), maxLines: 3, overflow: TextOverflow.ellipsis)),
          ]),
        ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.end, children: [
          TextButton.icon(
            key: const Key('sheet-open-whole'),
            icon: const Icon(Icons.open_in_new),
            label: Text(t != null ? l.timeOpenWholeTask : l.timeOpenWholeEvent),
            onPressed: () {
              final root = Navigator.of(context, rootNavigator: true);
              closeTimeSheet(context);
              if (t != null) {
                openTaskPage(root.context, t.taskId);
              } else if (e != null) {
                openEventEditor(root.context, ref, eventId: e.eventId);
              }
            },
          ),
          FilledButton.icon(
            key: const Key('sheet-open-time'),
            icon: const Icon(Icons.event_note_outlined),
            label: Text(l.timeOpenDetails),
            onPressed: () => t != null
                ? openTaskTimePage(context, t, row: row, fromSheet: true)
                : openEventTimePage(context, e!, fromSheet: true),
          ),
        ]),
      ),
    ]);
  }
}

/// What a task's time has, in short: its notes and its checklist's progress.
class _TimePreview extends ConsumerStatefulWidget {
  const _TimePreview({required this.item});
  final AgendaItem item;

  @override
  ConsumerState<_TimePreview> createState() => _TimePreviewState();
}

class _TimePreviewState extends ConsumerState<_TimePreview> {
  late final Stream<TimeDetails> _details = ref.read(taskChecklistsProvider).watchDetails(checklistTimeOf(widget.item));

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return StreamBuilder<TimeDetails>(
      stream: _details,
      builder: (context, snap) {
        final d = snap.data;
        if (d == null) return const SizedBox.shrink();
        final notes = d.notes.value?.trim() ?? '';
        final items = d.checklist.items;
        if (notes.isEmpty && items.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (notes.isNotEmpty)
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Icon(Icons.notes, size: 16),
                const SizedBox(width: 6),
                Expanded(child: Text(notes, key: const Key('sheet-notes'), maxLines: 3, overflow: TextOverflow.ellipsis)),
              ]),
            if (items.isNotEmpty) ...[
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Row(children: [
                  const Icon(Icons.checklist, size: 16),
                  const SizedBox(width: 6),
                  Text(l.clProgress(items.where((i) => i.done).length, items.length),
                      key: const Key('sheet-checklist'), style: theme.textTheme.bodySmall),
                ]),
              ),
              // UX12 (ADR-0128): every item, ticked here for this time.
              for (final c in items)
                Row(key: ValueKey('sheet-check-${c.id}'), children: [
                  SizedBox(
                    width: 32,
                    height: 32,
                    child: Checkbox(
                      key: ValueKey('sheet-tick-${c.id}'),
                      value: c.done,
                      semanticLabel: c.done ? l.ovMarkNotDone(c.text) : l.ovComplete(c.text),
                      onChanged: (v) => reportResult(context,
                          ref.read(taskChecklistsProvider).tick(checklistTimeOf(widget.item), c.id, done: v ?? false)),
                    ),
                  ),
                  Expanded(
                    child: Text(c.text,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: c.done ? const TextStyle(decoration: TextDecoration.lineThrough) : null),
                  ),
                ]),
            ],
          ]),
        );
      },
    );
  }
}

// --- the pages ----------------------------------------------------------------

/// Opens the page of [item]'s time ([fromSheet]: closes its sheet first).
/// WS1 (ADR-0123): a tab of the workspace on a wide window.
Future<void> openTaskTimePage(BuildContext context, AgendaItem item, {TaskRow? row, bool fromSheet = false}) {
  final root = Navigator.of(context, rootNavigator: true);
  if (fromSheet) closeTimeSheet(context);
  return openWorkspaceTab(
      root.context,
      timePageTab(item.taskId, item.originalDate, item.extraId,
          title: _tabTitle(item.title, item.originalDate), page: (_) => TaskTimePage(item: item, row: row)));
}

Future<void> openEventTimePage(BuildContext context, EventItem event, {bool fromSheet = false}) {
  final root = Navigator.of(context, rootNavigator: true);
  if (fromSheet) closeTimeSheet(context);
  return openWorkspaceTab(
      root.context,
      timePageTab(event.eventId, event.originalDate, event.extraId,
          event: true, title: _tabTitle(event.title, event.originalDate), page: (_) => EventTimePage(event: event)));
}

/// The tab of a time: of the task [id] (or the event, [event]) at
/// [originalDate] ([extraId]: an extra time). [page] is its page, made
/// already; WS3 (ADR-0125): made again from its key, the page finds its time
/// in the calendar.
PageTab timePageTab(String id, LocalDate originalDate, String? extraId,
        {bool event = false, String title = '', WidgetBuilder? page}) =>
    PageTab(
        key: '${event ? 'etime' : 'time'}:$id@$originalDate#${extraId ?? ''}',
        title: title,
        icon: event ? Icons.event_outlined : Icons.event_note_outlined,
        liveTitle: event
            ? null
            : (ref) {
                final t = ref.watch(tasksByIdProvider)[id]?.title;
                return t == null ? null : _tabTitle(t, originalDate);
              },
        builder: page ?? (_) => TimePageLoader(id: id, originalDate: originalDate, extraId: extraId, event: event));

/// WS3: a time's tab again from its key (`time:` or `etime:`), or null.
PageTab? timePageTabOf(String key) {
  final event = key.startsWith('etime:');
  if (!event && !key.startsWith('time:')) return null;
  final hash = key.lastIndexOf('#');
  final at = hash < 0 ? -1 : key.lastIndexOf('@', hash);
  final start = event ? 6 : 5;
  if (at <= start) return null;
  final LocalDate date;
  try {
    date = LocalDate.parse(key.substring(at + 1, hash));
  } on FormatException {
    return null;
  } on ArgumentError {
    return null;
  }
  final extra = key.substring(hash + 1);
  // Its title until its task is read (an event's stays): its day.
  return timePageTab(key.substring(start, at), date, extra.isEmpty ? null : extra,
      event: event, title: [date.day, date.month].join('/'));
}

/// How far around its date a time is looked for (it may have been moved).
const timeLookAround = 31;

/// WS3: the page of a time, found in the calendar around its date; a word
/// when it is not there any more.
class TimePageLoader extends ConsumerWidget {
  const TimePageLoader({super.key, required this.id, required this.originalDate, this.extraId, this.event = false});
  final String id;
  final LocalDate originalDate;
  final String? extraId;
  final bool event;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final range = ref.watch(calendarRangeProvider(
        (from: originalDate.addDays(-timeLookAround), to: originalDate.addDays(timeLookAround))));
    Widget gone() => Scaffold(
        appBar: AppBar(title: Text(l.timePageTitle)),
        body: Center(child: Text(event ? l.wsEventGone : l.tpGone, key: const Key('ws-time-gone'))));
    return range.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (_, __) => gone(),
      data: (r) {
        if (event) {
          final e = r.events.where((e) => e.eventId == id && e.originalDate == originalDate && e.extraId == extraId).firstOrNull;
          return e == null ? gone() : EventTimePage(event: e);
        }
        final t = r.tasks.where((t) => t.taskId == id && t.originalDate == originalDate && t.extraId == extraId).firstOrNull;
        return t == null ? gone() : TaskTimePage(item: t);
      },
    );
  }
}

/// WS1 (ADR-0123): a time's tab: its title and its day and month.
String _tabTitle(String title, LocalDate d) => [title, [d.day, d.month].join('/')].join(' · ');

Widget _section(BuildContext context, String text) => Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
      child: Semantics(header: true, child: Text(text, style: Theme.of(context).textTheme.titleSmall)),
    );

/// What marks a time: it repeats, it is another time, it was moved.
List<String> _marks(BuildContext context, {required bool repeating, required bool extra, required bool moved, bool cancelled = false}) {
  final l = context.l10n;
  return [
    if (!repeating && !extra) l.timeOnce,
    if (repeating) l.timeRepeats,
    if (extra) l.timeExtra,
    if (moved) l.timeMoved,
    if (cancelled) l.timeCancelled,
  ];
}

/// One time of a task: its notes, checklist, place and subtasks for this time
/// (or every time of its repeat), ticked for this time; its links, files and
/// documents (the task's) to open.
class TaskTimePage extends ConsumerStatefulWidget {
  const TaskTimePage({super.key, required this.item, this.row});
  final AgendaItem item;
  final TaskRow? row;

  @override
  ConsumerState<TaskTimePage> createState() => _TaskTimePageState();
}

class _TaskTimePageState extends ConsumerState<TaskTimePage> {
  late final ChecklistTime _time = checklistTimeOf(widget.item);
  TimeLayer _layer = TimeLayer.occurrence;
  late Stream<TimeDetails> _details = _watch();
  late bool _done = widget.item.isDone;

  Stream<TimeDetails> _watch() => ref.read(taskChecklistsProvider).watchDetails(_time, at: _layer);

  void _setLayer(TimeLayer layer) => setState(() {
        _layer = layer;
        _details = _watch();
      });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final i = widget.item;
    final byId = ref.watch(tasksByIdProvider);
    final t = byId[i.taskId];
    final today = ref.watch(todayProvider)();
    final zone = ref.watch(deviceZoneProvider);
    final theme = Theme.of(context);
    if (t == null) {
      return Scaffold(appBar: AppBar(title: Text(l.timePageTitle)), body: Center(child: Text(l.tpGone)));
    }
    final tracked = ref.watch(trackedProvider).valueOrNull?[i.taskId];
    final auto = tracked != null && tracked.completion == CompletionMode.automatic;
    final path = ancestorTitlesOf(byId, t.id);
    final direct = [for (final s in byId.values) if (s.parentId == t.id) s]
      ..sort((a, b) => a.orderKey.compareTo(b.orderKey) != 0 ? a.orderKey.compareTo(b.orderKey) : a.id.compareTo(b.id));
    final marks = _marks(context, repeating: i.isRepeating, extra: i.isExtra, moved: i.isMoved);
    return Scaffold(
      key: const Key('task-time-page'),
      appBar: AppBar(title: Text(l.timePageTitle), actions: [TaskTimeMenu(item: i, row: widget.row, today: today)]),
      // WS4b (ADR-0127): this time on the left; where, and what goes with
      // it, on the right in a wide pane.
      body: StreamBuilder<TimeDetails>(
        stream: _details,
        builder: (context, snap) {
          final d = snap.data;
          final chosen = d?.subtasks.value;
          final subtree = subtreeOf(byId.values, t.id, chosen: chosen);
          return TwoColumns(main: [
            ListTile(
              key: const Key('time-header'),
              leading: Checkbox(
                key: const Key('time-done'),
                value: _done,
                semanticLabel: _done ? l.ovMarkNotDone(t.title) : l.ovComplete(t.title),
                onChanged: auto
                    ? null
                    : (v) async {
                        final ok = await setTimeDone(context, ref, i, widget.row, done: v ?? false);
                        if (ok && mounted) setState(() => _done = v ?? false);
                      },
              ),
              title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                if (path.isNotEmpty)
                  Text(path.join(' / '),
                      style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                Text(t.title,
                    key: const Key('time-title'),
                    style: theme.textTheme.titleLarge?.copyWith(decoration: _done ? TextDecoration.lineThrough : null)),
              ]),
              subtitle: Text(
                [timeLineOf(i.start ?? i.deadline, i.end, i.date,
                    today: today, zone: zone, deviceStart: i.deviceStart, deviceEnd: i.deviceEnd), ...marks].join(' · '),
                key: const Key('time-when'),
              ),
            ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: TextButton.icon(
                  key: const Key('time-open-whole'),
                  icon: const Icon(Icons.open_in_new),
                  label: Text(l.timeOpenWholeTask),
                  onPressed: () => openTaskPage(context, t.id),
                ),
              ),
            ),
            if (_time.hasSeries) TimeLayerBar(time: _time, layer: _layer, onChanged: _setLayer, everyTime: false),
            // UX12 (ADR-0128): how it is split up, right under the time.
            if (direct.isNotEmpty) ...[
              _section(context, l.tpSubtasks),
              if (d != null) TimeSubtasksControl(time: _time, layer: _layer, chosen: d.subtasks, all: direct),
              if (d != null && subtree.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ItemSubtree(
                    item: i.withTime(place: d.place.value, subtaskIds: chosen, doneSubtasks: d.doneSubtasks),
                    rows: subtree,
                    alwaysOpen: true,
                    ticks: _layer == TimeLayer.occurrence,
                  ),
                ),
            ],
            _section(context, l.tpNotes),
            if (d != null) TimeNotesField(key: ValueKey('tv-notes-$_layer'), time: _time, layer: _layer, notes: d.notes),
            ChecklistSection(task: t, repeats: t.schedule?.repeat != null, time: _time, layer: _layer, list: d?.checklist),
          ], side: [
            _section(context, l.placeSection),
            if (d != null) TimePlaceTile(time: _time, layer: _layer, place: d.place),
            if (t.links.isNotEmpty) LinksSection(links: t.links, onChanged: null),
            if (t.files.isNotEmpty) ItemFilesSection(files: t.files, onChanged: null),
            ItemDocumentsSection(type: DocumentItemType.task, itemId: t.id),
          ]);
        },
      ),
    );
  }
}

/// One time of an event: its own title and place (changed for this time
/// only), when, and the event's links, files and documents to open.
class EventTimePage extends ConsumerStatefulWidget {
  const EventTimePage({super.key, required this.event});
  final EventItem event;

  @override
  ConsumerState<EventTimePage> createState() => _EventTimePageState();
}

class _EventTimePageState extends ConsumerState<EventTimePage> {
  late String _title = widget.event.title;
  late String? _location = widget.event.place?.name ?? widget.event.location;
  late bool _changed = widget.event.isMoved || widget.event.isCancelled;
  late final Future<EventDetails?> _whole = ref.read(eventServiceProvider).details(widget.event.eventId);

  /// A time of a repeat, or the one time of an event, takes a change of its
  /// own; a one-time extra time is changed as an extra time.
  bool get _canChange => !(widget.event.isExtra && !widget.event.isRepeating);

  /// UX11 (ADR-0122): this time's own notes ('' = none this time); null:
  /// the event's.
  late String? _ownNotes = widget.event.ownNotes ? (widget.event.notes ?? '') : null;
  late final _notes = TextEditingController(text: widget.event.notes ?? '');
  late String _shownNotes = _notes.text;

  @override
  void initState() {
    super.initState();
    _notes.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  /// Saves what this time has: its title, its place when it is not the
  /// event's (so a change of the notes keeps the event's map point), and its
  /// own notes. An edit is the whole change of a time.
  Future<void> _save({String? title, String? location, String? notes, bool eventNotes = false}) async {
    final whole = (await _whole)?.input;
    if (!mounted) return;
    final newTitle = title ?? _title;
    final newLocation = location ?? _location;
    final newNotes = eventNotes ? null : (notes ?? _ownNotes);
    final placeOfEvent = whole?.effectivePlace?.name;
    final same = whole != null && newTitle == whole.title && newLocation == placeOfEvent && newNotes == null;
    await _change(
        same
            ? null
            : EditEventOccurrence(
                title: newTitle,
                location: newLocation == placeOfEvent ? null : newLocation,
                notes: newNotes,
              ),
        title: newTitle,
        location: newLocation,
        notes: newNotes,
        eventNotes: newNotes == null);
  }

  Future<void> _change(EventOccurrenceChange? c, {String? title, String? location, String? notes, bool eventNotes = false}) async {
    final ev = widget.event;
    final pending = ev.isExtra
        ? ref.read(extraTimesProvider).changeEventOccurrence(ev.extraId!, ev.originalDate, c)
        : ref.read(eventServiceProvider).changeOccurrence(ev.eventId, ev.originalDate, c);
    final r = await reportResult(context, pending);
    if (r is! CommandOk || !mounted) return;
    final whole = await _whole;
    if (!mounted) return;
    setState(() {
      if (c == null) {
        _title = whole?.input.title ?? _title;
        _location = whole?.input.effectivePlace?.name;
        _ownNotes = null;
        _changed = false;
      } else {
        _title = title ?? _title;
        _location = location ?? _location;
        _ownNotes = eventNotes ? null : (notes ?? _ownNotes);
        _changed = true;
      }
      // The notes shown: this time's own, else the event's.
      _shownNotes = _ownNotes ?? whole?.input.notes ?? '';
      _notes.text = _shownNotes;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final ev = widget.event;
    final today = ref.watch(todayProvider)();
    final zone = ref.watch(deviceZoneProvider);
    final theme = Theme.of(context);
    final marks = _marks(context, repeating: ev.isRepeating, extra: ev.isExtra, moved: ev.isMoved, cancelled: ev.isCancelled);
    return Scaffold(
      key: const Key('event-time-page'),
      appBar: AppBar(title: Text(l.timePageTitle), actions: [EventTimeMenu(event: ev, today: today)]),
      body: FutureBuilder<EventDetails?>(
        future: _whole,
        builder: (context, snap) {
          final whole = snap.data?.input;
          final place = _location == null || _location!.isEmpty
              ? null
              : (whole?.effectivePlace?.name == _location ? whole!.effectivePlace : PlaceInput(name: _location));
          return TwoColumns(main: [
            ListTile(
              key: const Key('time-header'),
              leading: const Icon(Icons.event),
              title: Text(_title,
                  key: const Key('time-title'),
                  style: theme.textTheme.titleLarge?.copyWith(decoration: ev.isCancelled ? TextDecoration.lineThrough : null)),
              subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text([timeLineOf(ev.start, ev.end, ev.date,
                        today: today, zone: zone, deviceStart: ev.deviceStart, deviceEnd: ev.deviceEnd), ...marks].join(' · '),
                    key: const Key('time-when')),
                if (whole != null && whole.title != _title)
                  Text(l.timeRenamedFrom(whole.title), key: const Key('time-renamed'), style: theme.textTheme.bodySmall),
              ]),
            ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: TextButton.icon(
                  key: const Key('time-open-whole'),
                  icon: const Icon(Icons.open_in_new),
                  label: Text(l.timeOpenWholeEvent),
                  onPressed: () => openEventEditor(context, ref, eventId: ev.eventId),
                ),
              ),
            ),
            // UX11 (ADR-0122): the notes of this time (or the event's).
            _section(context, l.tpNotes),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                key: const Key('time-notes'),
                controller: _notes,
                enabled: _canChange,
                minLines: 2,
                maxLines: 12,
                maxLength: 20000,
                buildCounter: (_, {required currentLength, required isFocused, maxLength}) => null,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(hintText: l.tpNotesHint, border: const OutlineInputBorder()),
              ),
            ),
            if (_notes.text.trim() != _shownNotes.trim())
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: FilledButton(
                    key: const Key('time-save-notes'),
                    onPressed: () => _save(notes: _notes.text.trim()),
                    child: Text(l.tpSaveNotes),
                  ),
                ),
              ),
            if (_canChange)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 8, 0),
                child: Row(children: [
                  Expanded(
                    child: Text(_ownNotes != null ? l.tvSetHere : l.evNotesFromEvent,
                        key: const Key('time-notes-from'),
                        style: theme.textTheme.bodySmall?.copyWith(
                            color: _ownNotes != null ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant)),
                  ),
                  if (_ownNotes != null)
                    TextButton(key: const Key('time-clear-notes'), onPressed: () => _save(eventNotes: true), child: Text(l.tvClear)),
                ]),
              ),
          ], side: [
            _section(context, l.placeSection),
            PlaceTile(place: place),
            if (_canChange)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Wrap(spacing: 4, children: [
                  TextButton.icon(
                    key: const Key('time-rename'),
                    icon: const Icon(Icons.edit_outlined),
                    label: Text(l.timeRenameThis),
                    onPressed: () async {
                      final title = await showTextDialog(context, title: l.timeRenameThis, initial: _title, confirmLabel: l.save);
                      if (title == null || title.trim().isEmpty || !context.mounted) return;
                      await _save(title: title.trim());
                    },
                  ),
                  TextButton.icon(
                    key: const Key('time-place'),
                    icon: const Icon(Icons.place_outlined),
                    label: Text(l.timeChangePlaceThis),
                    onPressed: () async {
                      final where = await showTextDialog(context, title: l.timeChangePlaceThis, initial: _location ?? '', confirmLabel: l.save);
                      if (where == null || where.trim().isEmpty || !context.mounted) return;
                      await _save(location: where.trim());
                    },
                  ),
                  if (_changed || (whole != null && (whole.title != _title || whole.effectivePlace?.name != _location)))
                    TextButton.icon(
                      key: const Key('time-undo'),
                      icon: const Icon(Icons.undo),
                      label: Text(l.timeUndoThis),
                      onPressed: () => _change(null),
                    ),
                ]),
              ),
            if (whole != null && whole.links.isNotEmpty) LinksSection(links: whole.links, onChanged: null),
            if (whole != null && whole.files.isNotEmpty) ItemFilesSection(files: whole.files, onChanged: null),
            ItemDocumentsSection(type: DocumentItemType.event, itemId: ev.eventId),
          ]);
        },
      ),
    );
  }
}
