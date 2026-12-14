// P02 T6b: create or edit an event (title, start, end, zone, location,
// calendar, repeat). Editing here changes ALL occurrences; one occurrence
// is changed from its actions (owner decision D4). An event is never a task
// (D6). Rules are checked by the command (EventService); the reason of a
// refusal is shown here (AP-12).
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foundation/foundation.dart';
import '../widgets/readable_width.dart';

import '../messages.dart';
import '../providers.dart';
import '../workspace/workspace.dart';
import '../documents/document_page.dart' show ItemDocumentsSection;
import '../widgets/item_files.dart';
import '../widgets/place_links.dart';
import '../widgets/schedule_fields.dart';
import 'extra_time_editor.dart';
import 'schedule_editor.dart';
import '../l10n.dart';
import '../span_drafts.dart';
import 'span_picker.dart' show GridItem, ItemTimesSection, SpanPicker;

/// Opens the editor: a new event on [date] (in the list [listId], P03 UX U3),
/// or the event [eventId].
Future<void> openEventEditor(BuildContext context, WidgetRef ref,
    {String? eventId, LocalDate? date, TimeOfDayValue? time, TimeOfDayValue? endTime, bool allDay = false, String? listId}) async {
  final defaults = await readPlanningDefaults(ref);
  EventDetails? existing;
  if (eventId != null) {
    existing = await ref.read(eventServiceProvider).details(eventId);
    if (existing == null) {
      if (context.mounted) _snack(context, 'That event no longer exists.');
      return;
    }
  }
  final reminders = eventId == null ? const <ReminderInput>[] : await readReminders(ref, ReminderSubject.event, eventId);
  if (!context.mounted) return;
  Widget page(BuildContext _) =>
      EventEditorPage(
          existing: existing,
          date: date,
          time: time,
          endTime: endTime,
          allDay: allDay,
          listId: listId,
          defaults: defaults,
          initialReminders: reminders);
  // WS1 (ADR-0123): an event that exists opens as a tab of the workspace; a
  // new one is a form over everything until it is saved.
  if (existing == null) {
    await Navigator.of(context, rootNavigator: true).push(MaterialPageRoute<void>(fullscreenDialog: true, builder: page));
    return;
  }
  await openWorkspaceTab(context, eventPageTab(eventId!, title: existing.input.title, page: page));
}

/// The tab of the event [eventId]; [page] is its editor, loaded already.
/// WS3 (ADR-0125): made again from its key, the editor loads in the tab.
PageTab eventPageTab(String eventId, {String title = '', WidgetBuilder? page}) => PageTab(
    key: 'event:$eventId',
    title: title,
    icon: Icons.event,
    liveTitle: (ref) => ref.watch(overviewEventsProvider).valueOrNull?.where((e) => e.id == eventId).firstOrNull?.title,
    builder: page ?? (_) => EventEditorLoader(eventId: eventId));

/// WS3: the editor of the event [eventId], once what it needs is read; a
/// word when the event is gone.
class EventEditorLoader extends ConsumerStatefulWidget {
  const EventEditorLoader({super.key, required this.eventId});
  final String eventId;

  @override
  ConsumerState<EventEditorLoader> createState() => _EventEditorLoaderState();
}

class _EventEditorLoaderState extends ConsumerState<EventEditorLoader> {
  late final Future<Widget?> _page = () async {
    final existing = await ref.read(eventServiceProvider).details(widget.eventId);
    if (existing == null) return null;
    final defaults = await readPlanningDefaults(ref);
    final reminders = await readReminders(ref, ReminderSubject.event, widget.eventId);
    return EventEditorPage(existing: existing, defaults: defaults, initialReminders: reminders);
  }();

  @override
  Widget build(BuildContext context) => FutureBuilder<Widget?>(
        future: _page,
        builder: (context, s) => switch (s) {
          AsyncSnapshot(connectionState: ConnectionState.done, data: final Widget page) => page,
          AsyncSnapshot(connectionState: ConnectionState.done) =>
            Scaffold(appBar: AppBar(), body: Center(child: Text(context.l10n.wsEventGone, key: const Key('ws-event-gone')))),
          _ => const Scaffold(body: Center(child: CircularProgressIndicator())),
        },
      );
}

void _snack(BuildContext context, String m) => ScaffoldMessenger.of(context)
  ..hideCurrentSnackBar()
  ..showSnackBar(SnackBar(content: Text(m)));

class EventEditorPage extends ConsumerStatefulWidget {
  const EventEditorPage(
      {super.key,
      this.existing,
      this.date,
      this.time,
      this.endTime,
      this.allDay = false,
      this.listId,
      required this.defaults,
      this.initialReminders = const []});
  final EventDetails? existing;
  final List<ReminderInput> initialReminders;

  /// The day a new event goes on (default: today).
  final LocalDate? date;

  /// The start of a new event (P03 UX U5: a tapped slot); default 09:00.
  final TimeOfDayValue? time;

  /// UX17 (ADR-0133): the end of a new event (a time chosen on the grid);
  /// default an hour after [time].
  final TimeOfDayValue? endTime;

  /// A new all-day event on [date] (dogfooding C1).
  final bool allDay;

  /// The list a new event goes to (null: none).
  final String? listId;
  final PlanningSettings defaults;

  @override
  ConsumerState<EventEditorPage> createState() => _EventEditorPageState();
}

class _EventEditorPageState extends ConsumerState<EventEditorPage> {
  late final EventInput? _in = widget.existing?.input;
  late final _title = TextEditingController(text: _in?.title ?? '');
  // UX11 (ADR-0122): its notes for every time.
  late final _notes = TextEditingController(text: _in?.notes ?? '');
  // UX5 (ADR-0116): the place (name, details, map point) and the links.
  late final _place = PlaceDraft(_in?.effectivePlace);
  late var _links = List<LinkInput>.of(_in?.links ?? const []);
  // UX7 (ADR-0118): its files, saved with the event.
  late var _files = List<AttachmentRef>.of(_in?.files ?? const []);
  late final PointDraft _start;
  late final PointDraft _end;
  late String _zone;
  String? _calendarId;
  late final _repeat =
      RepeatDraft(monthEnd: widget.defaults.defaultMonthEnd, weekStart: widget.defaults.firstDayOfWeek)
        ..load(_in?.repeat);
  late final _reminders = List<ReminderInput>.of(widget.initialReminders);

  /// UX24 (ADR-0140): its times on the time grid (its own and, for an event
  /// that exists, its other times), instead of the start and end fields.
  bool _onGrid = false;
  final _grid = WhenGrid();
  bool _gridAsked = false;

  void _loadExtras() {
    final id = widget.existing?.id;
    if (_gridAsked || id == null) return;
    _gridAsked = true;
    ref.read(extraTimesProvider).of(ExtraTimeSubject.event, id).then((x) {
      if (!mounted) return;
      setState(() {
        _grid.extras = x;
        if (_onGrid) _grid.enter(_start.input(_zone), _end.input(_zone));
      });
    }, onError: (Object _) {});
  }

  void _toggleGrid() => setState(() {
        if (_onGrid) {
          _syncFromGrid();
        } else {
          _loadExtras();
          _grid.enter(_start.input(_zone), _end.input(_zone));
        }
        _onGrid = !_onGrid;
      });

  void _syncFromGrid() {
    final own = _grid.own(_zone);
    _start
      ..date = own.start?.date
      ..time = own.start?.time;
    _end
      ..date = own.end?.date
      ..time = own.end?.time;
  }
  String? _reminderNote;
  String? _error;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    // UX5: the map button follows what the place fields hold.
    _place.addListener(_placeChanged);
    final i = _in;
    final device = ref.read(deviceZoneProvider);
    if (i == null) {
      // A new event: one hour from 09:00 (or the tapped slot) in the device
      // zone (D10); it ends at 23:59 at the latest.
      final d = widget.date ?? ref.read(todayProvider)();
      final s = widget.time ?? TimeOfDayValue(9, 0);
      final e = widget.endTime?.minuteOfDay ?? (s.minuteOfDay + 60).clamp(0, 23 * 60 + 59);
      _start = PointDraft(widget.allDay ? SchedulePointInput.date(d) : SchedulePointInput.at(d, s, device));
      _end = PointDraft(widget.allDay ? null : SchedulePointInput.at(d, TimeOfDayValue(e ~/ 60, e % 60), device));
      _zone = device;
    } else {
      _start = PointDraft(i.start);
      _end = PointDraft(i.end);
      _zone = i.start.zone ?? i.end?.zone ?? device;
      _calendarId = i.calendarId;
    }
  }

  void _placeChanged() {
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

  Future<void> _save() async {
    final title = _title.text.trim();
    if (title.isEmpty) return setState(() => _error = 'Enter a title.');
    if (_onGrid) _syncFromGrid();
    final start = _start.input(_zone);
    if (start == null) return setState(() => _error = 'Choose when it starts.');
    final r = _repeat.build();
    if (r.error != null) return setState(() => _error = r.error);
    if (_place.pointUnread) return setState(() => _error = context.l10n.placeNotFound);
    final place = _place.build();
    final input = EventInput(
      title: title,
      start: start,
      end: _end.input(_zone),
      location: place?.name,
      place: place,
      links: _links,
      files: _files,
      notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
      calendarId: _calendarId,
      repeat: r.value,
      listId: widget.listId,
    );
    final events = ref.read(eventServiceProvider);
    final existing = widget.existing;
    final messenger = ScaffoldMessenger.of(context);
    await _run(() async {
      final saved = existing == null ? await events.create(input) : await events.update(existing.id, input);
      // UX24: the other times chosen on the grid.
      if (saved is CommandOk && existing != null) {
        final extras = await applyExtraTimes(
            ref.read(extraTimesProvider), ExtraTimeSubject.event, existing.id, _grid.plan(ref.read(deviceZoneProvider)));
        if (extras != null) return extras;
      }
      if (saved is! CommandOk || sameReminders(_reminders, widget.initialReminders)) return saved;
      // The reminders are a second command on the (now existing) event.
      final r = await ref.read(reminderServiceProvider).setReminders(ReminderSubject.event, saved.entityId, _reminders);
      if (r is CommandFailure && existing == null) {
        // The event exists now: close (saving again would make a second one)
        // and say what was not saved.
        messenger.showSnackBar(SnackBar(content: Text(context.l10n.eventSavedRemindersFailed(describeFailure(r)))));
        return saved;
      }
      return r;
    }());
  }

  Future<void> _trash() async {
    final id = widget.existing!.id;
    final events = ref.read(eventServiceProvider);
    final messenger = ScaffoldMessenger.of(context);
    final ok = await _run(events.trash(id));
    if (ok) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(
          content: Text(context.l10n.eventMovedToTheTrash),
          action: SnackBarAction(label: context.l10n.undo, onPressed: () => events.restore(id)),
        ));
    }
  }

  /// Runs a command; pops on success. Returns whether it succeeded.
  Future<bool> _run(Future<CommandResult> pending) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    final result = await pending;
    if (!mounted) return result is! CommandFailure;
    if (result is CommandFailure) {
      setState(() {
        _busy = false;
        _error = describeFailure(result);
      });
      return false;
    }
    Navigator.of(context).pop();
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final device = ref.watch(deviceZoneProvider);
    final today = ref.watch(todayProvider)();
    final calendars = ref.watch(calendarsProvider).value ?? const <CalendarView>[];
    final editing = widget.existing != null;
    Widget point(String label, String key, PointDraft p, {bool removable = true}) => PointField(
        label: label,
        fieldKey: key,
        point: p,
        zone: _zone,
        deviceZone: device,
        today: today,
        removable: removable,
        onChanged: () => setState(() {}));
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            tooltip: context.l10n.cancel, icon: const Icon(Icons.close), onPressed: () => Navigator.of(context).pop()),
        title: Text(editing ? 'Edit event' : 'New event'),
        actions: [
          TextButton(key: const Key('event-save'), onPressed: _busy ? null : _save, child: Text(context.l10n.save)),
        ],
      ),
      body: ReadableWidth(child: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          if (_error != null) EditorError(_error!),
          if (editing && (widget.existing!.input.repeat != null))
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Text(context.l10n.eventRepeatHint),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: TextField(
              key: const Key('event-title'),
              controller: _title,
              autofocus: !editing,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(labelText: context.l10n.title),
            ),
          ),
          EditorSection('When', trailing: WhenGridToggle(onGrid: _onGrid, enabled: _zone == device, onPressed: _toggleGrid)),
          if (_onGrid)
            SpanPicker(
              item: GridItem.event(widget.existing?.id ?? ''),
              spans: _grid.spans,
              ownDate: _in?.start.date,
              onChanged: (s) => setState(() => _grid.spans = s),
            )
          else ...[
            point('Start', 'event-start', _start, removable: false),
            point('End', 'event-end', _end),
          ],
          if (!_start.hasTime && !_end.hasTime && _start.date != null)
            Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 4),
              child: Text(context.l10n.allDayAllDayEventsNever),
            ),
          if (_start.hasTime || _end.hasTime)
            ZoneField(
              zone: _zone,
              deviceZone: device,
              zones: () => ref.read(zoneCatalogProvider).zoneNames(),
              onChanged: (z) => setState(() => _zone = z),
            ),
          const EditorSection('Details'),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: PlaceFields(draft: _place, nameKey: const Key('event-location')),
          ),
          if (_place.build() case final p? when mapUrlOf(p) != null)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: TextButton.icon(
                  key: const Key('event-open-map'),
                  onPressed: () => openPlaceOnMap(context, ref, p),
                  icon: const Icon(Icons.map_outlined),
                  label: Text(context.l10n.placeOpenMap),
                ),
              ),
            ),
          LinksSection(
            links: _links,
            onChanged: (links) async => setState(() => _links = links),
          ),
          // UX11 (ADR-0122): its notes, for every time (one time's are on its page).
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
              key: const Key('event-notes'),
              controller: _notes,
              minLines: 2,
              maxLines: 10,
              maxLength: 20000,
              buildCounter: (_, {required currentLength, required isFocused, maxLength}) => null,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(labelText: context.l10n.tpNotes, hintText: context.l10n.tpNotesHint, border: const OutlineInputBorder()),
            ),
          ),
          ItemFilesSection(files: _files, onChanged: (files) async => setState(() => _files = files)),
          // UX5: the documents of a saved event, linked from here too.
          if (widget.existing case final e?)
            ItemDocumentsSection(type: DocumentItemType.event, itemId: e.id, editable: true),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
            child: DropdownButtonFormField<String?>(
              key: const Key('event-calendar'),
              initialValue: calendars.any((c) => c.id == _calendarId) ? _calendarId : null,
              decoration: InputDecoration(labelText: context.l10n.calendar),
              items: [
                DropdownMenuItem<String?>(value: null, child: Text(context.l10n.noCalendar)),
                for (final c in calendars)
                  DropdownMenuItem<String?>(
                    value: c.id,
                    child: Row(children: [
                      Icon(Icons.circle, size: 14, color: Color(c.color)),
                      const SizedBox(width: 8),
                      Text(c.name),
                    ]),
                  ),
              ],
              onChanged: (v) => setState(() => _calendarId = v),
            ),
          ),
          const EditorSection('Repeat'),
          RepeatFields(
              draft: _repeat, firstDayOfWeek: widget.defaults.firstDayOfWeek, today: today, anchor: _start.date),
          // P06c: times outside its own repeat (an existing event only).
          // On the grid its other times are spans there.
          if (widget.existing case final e? when !_onGrid)
            ExtraTimesSection(subject: ExtraTimeSubject.event, subjectId: e.id, title: e.input.title),
          const EditorSection('Reminders'),
          ReminderFields(
            reminders: _reminders,
            anchor: _start.date == null ? null : 'start',
            allDay: !_start.hasTime,
            today: today,
            note: _reminderNote,
            onChanged: ({required bool added}) async {
              setState(() {});
              if (added && _reminders.length == 1) {
                final note = await ensureReminderPermission(ref);
                if (mounted) setState(() => _reminderNote = note);
              }
            },
          ),
          // UX24 (ADR-0140): its times, as a grid (first) or a list.
          if (widget.existing case final e?) ItemTimesSection(item: GridItem.event(e.id)),
          if (editing) ...[
            const Divider(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: OutlinedButton.icon(
                key: const Key('event-trash'),
                onPressed: _busy ? null : _trash,
                icon: const Icon(Icons.delete_outline),
                label: Text(context.l10n.moveToTrash),
              ),
            ),
          ],
        ],
      )),
    );
  }
}
