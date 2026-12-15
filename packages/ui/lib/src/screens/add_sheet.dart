// UX23 (ADR-0139): adding a task or an event, the same way everywhere (the
// Overview, the Calendar, the Time grid): a sheet from the bottom with what
// is needed to plan it, a Task | Event switch above that keeps what was
// typed, and "Open the full page" for the rest (list, colour, calendar,
// files, checklist, reminders). Editing an item stays on its own page.
import 'dart:math' as math;

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foundation/foundation.dart';

import '../l10n.dart';
import '../messages.dart';
import '../providers.dart';
import '../task_actions.dart' show showMessage;
import '../widgets/place_links.dart';
import '../widgets/schedule_fields.dart';
import 'event_editor.dart' show openEventEditor;
import 'schedule_editor.dart' show EditorError, EditorSection, readPlanningDefaults;
import 'task_page.dart' show openTaskPage;

enum AddKind { task, event }

/// UX27: the most a sheet from the bottom takes: all the room above the
/// keyboard while it is up (the sheet itself keeps clear of the status bar
/// and its handle), 90 % of the screen when it is down.
double sheetMaxHeight(MediaQueryData m) {
  return math.max(0.0, m.size.height - m.viewInsets.bottom) * (m.viewInsets.bottom > 0 ? 1 : 0.9);
}

/// What was added: its kind and id.
typedef Added = ({AddKind kind, String id});

/// Shows the sheet; the item added, or null when nothing was. A subtask
/// ([parentId]) is a task only. [date], [time] and [endTime] are a span
/// chosen on a grid (its start and end); [listId] the list it goes to.
Future<Added?> showAddSheet(
  BuildContext context,
  WidgetRef ref, {
  AddKind kind = AddKind.task,
  String? parentId,
  String? listId,
  LocalDate? date,
  TimeOfDayValue? time,
  TimeOfDayValue? endTime,
}) async {
  final defaults = await readPlanningDefaults(ref);
  if (!context.mounted) return null;
  return showModalBottomSheet<Added>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    // UX27: over the whole app, so the keyboard is made room for once (a
    // tab's own navigator sits in a body that already shrinks for it).
    useRootNavigator: true,
    builder: (_) => AddSheet(
      kind: kind,
      parentId: parentId,
      listId: listId,
      date: date,
      time: time,
      endTime: endTime,
      defaults: defaults,
    ),
  );
}

class AddSheet extends ConsumerStatefulWidget {
  const AddSheet({
    super.key,
    required this.kind,
    this.parentId,
    this.listId,
    this.date,
    this.time,
    this.endTime,
    required this.defaults,
  });
  final AddKind kind;
  final String? parentId;
  final String? listId;
  final LocalDate? date;
  final TimeOfDayValue? time;
  final TimeOfDayValue? endTime;
  final PlanningSettings defaults;

  @override
  ConsumerState<AddSheet> createState() => _AddSheetState();
}

class _AddSheetState extends ConsumerState<AddSheet> {
  late AddKind _kind = widget.kind;
  final _title = TextEditingController();
  final _notes = TextEditingController();
  final _place = PlaceDraft();
  late final _repeat = RepeatDraft(monthEnd: widget.defaults.defaultMonthEnd, weekStart: widget.defaults.firstDayOfWeek);
  late final PointDraft _start;
  late final PointDraft _end;
  final _due = PointDraft();
  String? _error;
  bool _busy = false;

  bool get _event => _kind == AddKind.event;

  @override
  void initState() {
    super.initState();
    final zone = ref.read(deviceZoneProvider);
    final d = widget.date;
    final s = widget.time;
    _start = PointDraft(d == null ? null : s == null ? SchedulePointInput.date(d) : SchedulePointInput.at(d, s, zone));
    final e = widget.endTime;
    _end = PointDraft(d == null || e == null ? null : SchedulePointInput.at(d, e, zone));
    if (_event) _eventDefaults();
    _place.addListener(_changed);
  }

  /// An event needs a start: the day (today unless given) at 09:00 or the
  /// time given, for an hour.
  void _eventDefaults() {
    if (_start.date != null) return;
    final today = ref.read(todayProvider)();
    _start
      ..date = today
      ..time = TimeOfDayValue(9, 0);
    _end
      ..date = today
      ..time = TimeOfDayValue(10, 0);
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _title.dispose();
    _notes.dispose();
    _place.dispose();
    _repeat.dispose();
    super.dispose();
  }

  /// Adds what is filled in; the id, or null with the reason shown.
  Future<String?> _add() async {
    final l = context.l10n;
    final title = _title.text.trim();
    if (title.isEmpty) {
      setState(() => _error = l.addTitleNeeded);
      return null;
    }
    final zone = ref.read(deviceZoneProvider);
    final r = _repeat.build();
    if (r.error != null) {
      setState(() => _error = r.error);
      return null;
    }
    if (_place.pointUnread) {
      setState(() => _error = l.placeNotFound);
      return null;
    }
    final place = _place.build();
    final notes = _notes.text.trim().isEmpty ? null : _notes.text.trim();
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (_event) {
        final start = _start.input(zone);
        if (start == null) {
          setState(() => _error = l.addStartNeeded);
          return null;
        }
        final created = await ref.read(eventServiceProvider).create(EventInput(
              title: title,
              start: start,
              end: _end.input(zone),
              location: place?.name,
              place: place,
              notes: notes,
              repeat: r.value,
              listId: widget.listId,
            ));
        if (created is CommandFailure) {
          if (mounted) setState(() => _error = describeFailure(created));
          return null;
        }
        return (created as CommandOk).entityId;
      }
      final tasks = ref.read(taskServiceProvider);
      final created = await tasks.create(title, parentId: widget.parentId, listId: widget.parentId == null ? widget.listId : null);
      if (created is CommandFailure) {
        if (mounted) setState(() => _error = describeFailure(created));
        return null;
      }
      final id = (created as CommandOk).entityId;
      // The task exists now: what follows is said if it fails, never undone.
      final schedule = TaskScheduleInput(start: _start.input(zone), end: _end.input(zone), deadline: _due.input(zone), repeat: r.value);
      final rest = <Future<CommandResult> Function()>[
        if (schedule.start != null || schedule.end != null || schedule.deadline != null || schedule.repeat != null)
          () => ref.read(taskSchedulingProvider).setSchedule(id, schedule),
        if (notes != null) () => tasks.setNotes(id, notes),
        if (place != null) () => tasks.setPlace(id, place),
      ];
      for (final step in rest) {
        final done = await step();
        if (done is CommandFailure && mounted) {
          showMessage(context, l.addSavedNotAll(describeFailure(done)));
          break;
        }
      }
      return id;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _save() async {
    final id = await _add();
    if (id != null && mounted) Navigator.of(context).pop<Added>((kind: _kind, id: id));
  }

  /// Added, then its own page for the rest.
  Future<void> _fullPage() async {
    final kind = _kind;
    final id = await _add();
    if (id == null || !mounted) return;
    final root = Navigator.of(context, rootNavigator: true).context;
    Navigator.of(context).pop<Added>((kind: kind, id: id));
    if (!root.mounted) return;
    if (kind == AddKind.event) {
      await openEventEditor(root, ref, eventId: id);
    } else {
      await openTaskPage(root, id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final device = ref.watch(deviceZoneProvider);
    final today = ref.watch(todayProvider)();
    final media = MediaQuery.of(context);
    Widget point(String label, String key, PointDraft p, {bool removable = true}) => PointField(
        label: label,
        fieldKey: key,
        point: p,
        zone: device,
        deviceZone: device,
        today: today,
        removable: removable,
        onChanged: () => setState(() {}));
    final heading = widget.parentId != null ? l.addNewSubtask : (_event ? l.calNewEvent : l.calNewTask);
    return Padding(
      key: const Key('add-sheet'),
      padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: sheetMaxHeight(media)),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 16, 8),
            // The switch under the title: a phone has no room beside it.
            child: Wrap(spacing: 16, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
              Semantics(header: true, child: Text(heading, style: theme.textTheme.titleLarge)),
              if (widget.parentId == null)
                SegmentedButton<AddKind>(
                  key: const Key('add-kind'),
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: AddKind.task, label: Text(l.addKindTask), icon: const Icon(Icons.check_box_outlined)),
                    ButtonSegment(value: AddKind.event, label: Text(l.addKindEvent), icon: const Icon(Icons.event_outlined)),
                  ],
                  selected: {_kind},
                  // What was typed stays; an event gets a start if it has none.
                  onSelectionChanged: (s) => setState(() {
                    _kind = s.first;
                    _error = null;
                    if (_event) _eventDefaults();
                  }),
                ),
            ]),
          ),
          Flexible(
            child: ListView(shrinkWrap: true, padding: const EdgeInsets.only(bottom: 8), children: [
              if (_error != null) EditorError(_error!),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                child: TextField(
                  key: Key(_event ? 'event-title' : 'add-title'),
                  controller: _title,
                  autofocus: true,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(labelText: l.docTitleLabel),
                  onSubmitted: (_) => _save(),
                ),
              ),
              EditorSection(l.addWhen),
              point(l.addStart, _event ? 'event-start' : 'add-start', _start, removable: !_event),
              point(l.addEnd, _event ? 'event-end' : 'add-end', _end),
              if (!_event) point(l.addDue, 'add-due', _due),
              if (_event && !_start.hasTime && !_end.hasTime && _start.date != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                  child: Text(l.allDayAllDayEventsNever),
                ),
              EditorSection(l.addRepeat),
              RepeatFields(draft: _repeat, firstDayOfWeek: widget.defaults.firstDayOfWeek, today: today, anchor: _start.date),
              EditorSection(l.placeDetail),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: PlaceFields(draft: _place, nameKey: Key(_event ? 'event-location' : 'add-place')),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                child: TextField(
                  key: Key(_event ? 'event-notes' : 'add-notes'),
                  controller: _notes,
                  minLines: 2,
                  maxLines: 6,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(labelText: l.tpNotes, border: const OutlineInputBorder()),
                ),
              ),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: SafeArea(
              top: false,
              child: Row(children: [
                Flexible(
                  child: TextButton.icon(
                    key: const Key('add-full-page'),
                    onPressed: _busy ? null : _fullPage,
                    icon: const Icon(Icons.open_in_full),
                    label: Text(l.addFullPage, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  key: Key(_event ? 'event-save' : 'add-save'),
                  onPressed: _busy ? null : _save,
                  child: Text(l.clAdd),
                ),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}
