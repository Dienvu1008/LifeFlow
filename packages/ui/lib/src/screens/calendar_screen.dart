// P02 T6b / P03 UX U5 (ADR-0049): the Calendar tab. Day and week as a time
// grid, month and year grids, a view switcher at the bottom; conflicts are
// shown, never resolved (D7); weeks start on the device setting (D3). The
// views only read CalendarQueries; every change is a command.
// Dogfooding C2 (ADR-0051): every view turns like pages, with a slide.
import 'dart:math' as math;
import '../assistant/assistant_page.dart';
import 'package:application/application.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foundation/foundation.dart';
import 'package:go_router/go_router.dart';
import '../widgets/day_colours.dart';

import '../calendar_grid.dart' show minDrawnMinutes, minutesPerDay, slotMinutes;
import '../calendar_layout.dart';
import '../calendar_reschedule.dart';
import '../l10n.dart';
import '../theme/lifeflow_theme.dart';
import '../layout.dart';
import '../shell.dart' show shellMenuButton;
import '../providers.dart';
import '../schedule_text.dart';
import '../task_actions.dart';
import '../task_tree.dart';
import '../widgets/place_links.dart' show openPlaceOnMap;
import '../widgets/bar_actions.dart';
import '../widgets/options_menu.dart';
import '../widgets/schedule_fields.dart';
import '../widgets/speed_dial.dart';
import 'calendars_dialog.dart';
import 'document_pins_ui.dart' show PinSheetBody;
import 'calendar_grid_view.dart';
import 'event_editor.dart';
import 'extra_time_editor.dart';
import 'tasks_screen.dart' show showTextDialog;
import 'add_sheet.dart';
import 'time_page.dart';
import 'timeline_view.dart' show jumpTimelineTo;

/// Which view and which date the Calendar tab shows; null until first shown
/// (then: today, and the view that suits the width).
final calendarPositionProvider = StateProvider<({CalendarMode mode, LocalDate anchor})?>((ref) => null);

/// Below this content width the week is a list of days, not seven columns.
const _weekColumnsMinWidth = 720.0;

/// Pages either side of where the pager starts; far more than anyone turns.
const _home = 100000;

/// How long a page takes to slide in (buttons, keys, the wheel).
const _turnDuration = Duration(milliseconds: 280);

/// Sideways wheel or touchpad travel that turns one page.
const _wheelStep = 40.0;

/// Dogfooding C2 (ADR-0051): every view turns like pages. A swipe (touch, a
/// mouse drag or a touchpad), a sideways wheel, ←/→ and PageUp/PageDown, and
/// the app bar's arrows slide the next period in. A vertical drag still
/// scrolls the hours and a tap still picks a slot (the gesture arena picks
/// by direction); while two fingers are down (pinch zoom) pages hold still.
class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  CalendarMode? _mode;
  late LocalDate _base;
  int _page = _home;
  int? _target;
  int _rebases = 0;
  PageController _pager = PageController(initialPage: _home);
  final _touches = <int>{};
  double _wheel = 0;

  @override
  void dispose() {
    _pager.dispose();
    super.dispose();
  }

  /// The period on page [i]; the start page is exactly the anchor it began on.
  LocalDate _anchorAt(int i) => i == _home ? _base : stepAnchor(_mode!, _base, i - _home);

  /// A new view or a jump (Today, a day, a month): the pager starts again there.
  void _rebase(CalendarMode mode, LocalDate anchor) {
    _mode = mode;
    _base = anchor;
    _page = _home;
    _target = null;
    _rebases++;
    final old = _pager;
    _pager = PageController(initialPage: _home);
    WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
  }

  void _go(({CalendarMode mode, LocalDate anchor}) p) {
    clearGridSelection(ref);
    // UX22: a day or week view newly shown opens with the hours fitting the
    // height (the person zooms from there).
    final was = ref.read(calendarPositionProvider)?.mode ?? _mode;
    if (p.mode != was && (p.mode == CalendarMode.day || p.mode == CalendarMode.week)) {
      ref.read(calendarHourHeightProvider.notifier).state = ref.read(calendarOpeningHourHeightProvider);
    }
    ref.read(calendarPositionProvider.notifier).state = p;
  }

  /// Slides [by] pages on (back when negative); presses during a slide add up.
  void _turn(int by) {
    if (!_pager.hasClients) return;
    final t = (_target ?? _page) + by;
    _target = t;
    _pager.animateToPage(t, duration: _turnDuration, curve: Curves.easeOutCubic).whenComplete(() {
      if (_target == t) _target = null;
    });
  }

  /// A sideways wheel or touchpad scroll turns a page (Shift + a mouse wheel
  /// too); a mostly vertical one is left to the grid.
  void _onSignal(PointerSignalEvent e) {
    if (e is! PointerScrollEvent || HardwareKeyboard.instance.isControlPressed) return;
    final shift = HardwareKeyboard.instance.isShiftPressed && e.kind == PointerDeviceKind.mouse;
    final dx = shift ? e.scrollDelta.dy : e.scrollDelta.dx;
    final dy = shift ? 0.0 : e.scrollDelta.dy;
    if (dx == 0 || dx.abs() <= dy.abs()) return;
    GestureBinding.instance.pointerSignalResolver.register(e, (_) {
      if (_target != null) {
        _wheel = 0;
        return;
      }
      _wheel += dx;
      if (_wheel.abs() >= _wheelStep) {
        _turn(_wheel > 0 ? 1 : -1);
        _wheel = 0;
      }
    });
  }

  void _onDown(PointerDownEvent e) {
    _touches.add(e.pointer);
    if (_touches.length == 2) setState(() {});
  }

  void _onUp(PointerEvent e) {
    if (_touches.remove(e.pointer) && _touches.length == 1) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final today = ref.watch(todayProvider)();
    final first = ref.watch(planningSettingsProvider).value?.firstDayOfWeek ?? Weekday.monday;
    final width = MediaQuery.sizeOf(context).width;
    final pos = ref.watch(calendarPositionProvider) ??
        (mode: layoutClassFor(width) == LayoutClass.compact ? CalendarMode.week : CalendarMode.month, anchor: today);
    if (pos.mode != _mode || pos.anchor != _anchorAt(_page)) _rebase(pos.mode, pos.anchor);
    // The periods either side load ahead, so a page slides in with its items.
    for (final i in [_page - 1, _page + 1]) {
      ref.watch(calendarRangeProvider(rangeOf(pos.mode, _anchorAt(i), first)));
    }
    final grid = pos.mode == CalendarMode.day || pos.mode == CalendarMode.week;
    final showNight = ref.watch(calendarShowNightProvider);
    final rtl = Directionality.of(context) == TextDirection.rtl;

    // P03 UX U4: the task lists are the Timeline now.
    void openTimeline(LocalDate day) {
      jumpTimelineTo(ref, day);
      context.go('/timeline');
    }

    final goToday = BarAction(
        key: const Key('calendar-go-today'),
        label: l.calGoToToday,
        icon: Icons.today,
        onPressed: () => _go((mode: pos.mode, anchor: today)));
    final previous = BarAction(key: const Key('calendar-prev'), label: l.calPrevious, icon: Icons.chevron_left, onPressed: () => _turn(-1));
    final next = BarAction(key: const Key('calendar-next'), label: l.calNext, icon: Icons.chevron_right, onPressed: () => _turn(1));
    final zoomOut =
        BarAction(key: const Key('zoom-out'), label: l.calZoomOut, icon: Icons.zoom_out, onPressed: () => zoomCalendar(ref, 1 / 1.25));
    final zoomIn = BarAction(key: const Key('zoom-in'), label: l.calZoomIn, icon: Icons.zoom_in, onPressed: () => zoomCalendar(ref, 1.25));
    final night = BarAction(
        key: const Key('night-toggle'),
        label: showNight ? l.calHideNight : l.calShowNight,
        selected: showNight,
        icon: Icons.bedtime_outlined,
        selectedIcon: Icons.bedtime,
        onPressed: () => ref.read(calendarShowNightProvider.notifier).state = !showNight);
    final assistant = BarAction(
        key: const Key('calendar-assistant'),
        label: l.aiPlanThisDay,
        icon: Icons.auto_awesome,
        onPressed: () => openAssistantPage(context, date: pos.mode == CalendarMode.day ? pos.anchor : today));
    final timeline = BarAction(
        key: const Key('calendar-today-tasks'),
        label: l.calOpenTimeline,
        icon: Icons.view_timeline_outlined,
        onPressed: () => openTimeline(pos.mode == CalendarMode.day ? pos.anchor : today));
    // UX1: the date is the first thing the bar says; the buttons take what is
    // left, in this order of priority, and the rest go into the options menu.
    final title = periodTitle(pos.mode, pos.anchor, first, today: today);
    final groups = [
      BarGroup([goToday], priority: 1),
      BarGroup([previous, next], priority: 2),
      if (grid) BarGroup([zoomOut, zoomIn], priority: 6),
      if (grid) BarGroup([night], priority: 5),
      // P06 T7: the assistant plans the shown day (today in a longer view).
      if (ref.watch(aiAssistantProvider) != null) BarGroup([assistant], priority: 4),
      BarGroup([timeline], priority: 3),
    ];    final pages = Listener(
      key: const Key('calendar-pages'),
      onPointerDown: _onDown,
      onPointerUp: _onUp,
      onPointerCancel: _onUp,
      child: PageView.builder(
        // A new pager each time it starts again: a reused one would keep
        // its old position.
        key: ValueKey(_rebases),
        controller: _pager,
        physics: _touches.length >= 2 ? const NeverScrollableScrollPhysics() : null,
        // A mouse drags pages too (desktop scrolling leaves it out by
        // default); only for the pager, not for the hours inside.
        scrollBehavior: ScrollConfiguration.of(context).copyWith(dragDevices: PointerDeviceKind.values.toSet()),
        onPageChanged: (i) {
          _page = i;
          _go((mode: pos.mode, anchor: _anchorAt(i)));
        },
        itemCount: 2 * _home + 1,
        itemBuilder: (context, i) => Listener(
          onPointerSignal: _onSignal,
          child: _CalendarPage(mode: pos.mode, anchor: _anchorAt(i), first: first, today: today, onGo: _go),
        ),
      ),
    );

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _turn(rtl ? 1 : -1),
        const SingleActivator(LogicalKeyboardKey.arrowRight): () => _turn(rtl ? -1 : 1),
        const SingleActivator(LogicalKeyboardKey.pageUp): () => _turn(-1),
        const SingleActivator(LogicalKeyboardKey.pageDown): () => _turn(1),
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          appBar: AppBar(
            leading: shellMenuButton(context),
            titleSpacing: 0,
            title: BarTitleActions(
              title: Text(title, key: const Key('calendar-title'), maxLines: 1, overflow: TextOverflow.ellipsis),
              titleWidth: measureBarTitle(context, title),
              groups: groups,
              optionsTooltip: l.calMore,
              // P06b W2: Search first, then the Calendar's own entries.
              options: [
                MenuOption(
                    label: l.calManageCalendars,
                    onSelected: () => showDialog<void>(context: context, builder: (_) => const CalendarsDialog())),
              ],
            ),
          ),          body: Stack(children: [
            pages,
            // Centred at the bottom: there is no + button any more (C1).
            Positioned(
              left: 0,
              right: 0,
              bottom: 12,
              child: SafeArea(
                child: Center(
                    child: CalendarModeSwitcher(
                  mode: pos.mode,
                  onChanged: (m) => _go((mode: m, anchor: pos.anchor)),
                )),
              ),
            ),
          ]),
          // Above the view switcher.
          floatingActionButton: gridAddDial(context, ref, calendarSelectionProvider, heroTag: 'fab-calendar', bottom: 56),
        ),
      ),
    );
  }
}

/// UX17 (ADR-0133): what can be added in the span chosen (a new one) on a
/// grid, as the Overview's +; its X lets go of the span. UX18: the
/// Calendar's or the Timeline's ([selection]).
Widget? gridAddDial(BuildContext context, WidgetRef ref, StateProvider<GridSelection?> selection,
    {required String heroTag, double bottom = 0}) {
  final sel = ref.watch(selection);
  if (sel == null || sel.entry != null) return null;
  final l = context.l10n;
  // The dial closing (onOpenChanged) lets go of the span first.
  void pick(String choice) => _slotAction(context, ref, choice, sel);

  return Padding(
    padding: EdgeInsets.only(bottom: bottom),
    child: SpeedDial(
        key: const Key('slot-dial'),
        mainKey: 'slot-close',
        heroTag: heroTag,
        openTooltip: l.ovAddMenu,
        closeTooltip: l.ovCloseAddMenu,
        open: true,
        onOpenChanged: (open) {
          if (!open) clearGridSelection(ref, selection);
        },
        entries: [
          SpeedDialEntry(
              key: 'slot-schedule-event', label: l.calScheduleEvent, icon: Icons.event_repeat_outlined, onPressed: () => pick('schedule-event')),
          SpeedDialEntry(key: 'slot-schedule', label: l.calScheduleTask, icon: Icons.schedule, onPressed: () => pick('schedule')),
          SpeedDialEntry(key: 'slot-task', label: l.calNewTask, icon: Icons.check_box_outlined, onPressed: () => pick('task')),
          SpeedDialEntry(key: 'slot-event', label: l.calNewEvent, icon: Icons.event_outlined, onPressed: () => pick('event')),
          // UX25 (ADR-0141): a document to read in that span.
          SpeedDialEntry(key: 'slot-pin', label: l.calPinDocument, icon: Icons.push_pin_outlined, onPressed: () => pick('pin')),
        ],
      ),
  );
}

/// UX17 (ADR-0133): the open item's sheet beside the grid (not a route: the
/// grid can still be used), if any.
final _entrySheetProvider = StateProvider<PersistentBottomSheetController?>((ref) => null);

/// Closes the item's sheet beside the grid.
void closeEntrySheet(WidgetRef ref) {
  final s = ref.read(_entrySheetProvider);
  if (s != null) {
    ref.read(_entrySheetProvider.notifier).state = null;
    s.close();
  }
}

/// Lets go of the span chosen on the grid (the Calendar's, or [selection])
/// and its item's sheet.
void clearGridSelection(WidgetRef ref, [StateProvider<GridSelection?>? selection]) {
  final s = selection ?? calendarSelectionProvider;
  closeEntrySheet(ref);
  if (ref.read(s) != null) ref.read(s.notifier).state = null;
}

/// UX17 (ADR-0133): a tap on an empty slot chooses an hour from there; the
/// screen's + then offers what to add in it.
void chooseGridSlot(WidgetRef ref, StateProvider<GridSelection?> selection, LocalDate day, int minute) {
  closeEntrySheet(ref);
  ref.read(selection.notifier).state =
      GridSelection(day, minute, (minute + newSelectionMinutes).clamp(minute + slotMinutes, minutesPerDay));
}

/// UX17 (ADR-0133): an item tapped on the grid: its span chosen (its edges
/// can be dragged) and its sheet beside the grid; closing the sheet lets go.
void openEntryOnGrid(BuildContext context, WidgetRef ref, CalendarEntry e, _ViewData v) {
  closeEntrySheet(ref);
  final selection = v.selection;
  final day = e.deviceStart.date;
  final from = e.deviceStart.time?.minuteOfDay ?? 0;
  final end = e.deviceEnd;
  final to = end == null || end.date != day ? (from + minDrawnMinutes).clamp(from + 1, minutesPerDay) : end.time!.minuteOfDay;
  ref.read(selection.notifier).state = GridSelection(day, from, to, entry: e);
  late final PersistentBottomSheetController controller;
  controller = showBottomSheet(
    context: context,
    showDragHandle: true,
    builder: (_) => TimeSheetScope(
      close: () {
        if (ref.read(_entrySheetProvider) == controller) ref.read(_entrySheetProvider.notifier).state = null;
        controller.close();
      },
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _sheetOf(e, v),
        ),
      ),
    ),
  );
  ref.read(_entrySheetProvider.notifier).state = controller;
  controller.closed.then((_) {
    if (ref.read(_entrySheetProvider) == controller) ref.read(_entrySheetProvider.notifier).state = null;
    if (ref.read(selection)?.entry?.key == e.key) {
      ref.read(selection.notifier).state = null;
    }
  });
}

/// UX18 (ADR-0134): the Calendar's blocks and all-day chips for another
/// grid (the Timeline's), with its own chosen span.
class CalendarGridItems {
  CalendarGridItems(CalendarRange range, LocalDate from, LocalDate to,
      {required LocalDate today, required Weekday first, required StateProvider<GridSelection?> selection})
      : _v = _ViewData(range, from, to, today, first, selection: selection);
  final _ViewData _v;

  Map<LocalDate, List<CalendarEntry>> get byDay => _v.byDay;
  Widget block(CalendarEntry e, double height) => _GridBlock(e, _v, height: height);
  Widget chip(CalendarEntry e) => _EntryChip(e, _v);
}

/// One period of one view: its own range, loaded on its own.
class _CalendarPage extends ConsumerWidget {
  const _CalendarPage({
    required this.mode,
    required this.anchor,
    required this.first,
    required this.today,
    required this.onGo,
  });
  final CalendarMode mode;
  final LocalDate anchor;
  final Weekday first;
  final LocalDate today;
  final ValueChanged<({CalendarMode mode, LocalDate anchor})> onGo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final range = rangeOf(mode, anchor, first);
    return ref.watch(calendarRangeProvider(range)).when(
          loading: () => Center(child: CircularProgressIndicator(semanticsLabel: l.calLoading)),
          error: (e, _) => Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(l.calLoadError, style: Theme.of(context).textTheme.bodyLarge),
            ),
          ),
          data: (r) {
            final view = _ViewData(r, range.from, range.to, today, first);
            void toDay(LocalDate d) => onGo((mode: CalendarMode.day, anchor: d));
            final body = switch (mode) {
              CalendarMode.day || CalendarMode.week => TimeGridView(
                  days: [for (var d = range.from; !d.isAfter(range.to); d = d.addDays(1)) d],
                  byDay: view.byDay,
                  today: today,
                  block: (e, h) => _GridBlock(e, view, height: h),
                  allDay: (e) => _EntryChip(e, view),
                  // UX17 (ADR-0133): a tap chooses an hour there; the
                  // screen's + then offers what to add in it.
                  onSlot: (d, m) => chooseGridSlot(ref, calendarSelectionProvider, d, m),
                  onDay: toDay,
                  // P06d: drag a block to another time or day.
                  canDrag: canDragEntry,
                  onMove: (e, shift) => rescheduleEntry(context, ref, e, shift),
                  canRetime: canRetimeEntry,
                  onRetime: (e, from, to) => retimeEntry(context, ref, e, from: from, to: to),
                ),
              CalendarMode.month => _MonthView(view, anchor, onDay: toDay),
              CalendarMode.year => YearView(
                  year: anchor.year,
                  counts: {for (final MapEntry(:key, :value) in view.byDay.entries) key: value.length},
                  // UX15 (ADR-0131): each item's own colour.
                  colours: {
                    for (final MapEntry(:key, :value) in view.byDay.entries) key: [for (final e in value) _colorOf(ref, e, Theme.of(context))],
                  },
                  first: first,
                  today: today,
                  onDay: toDay,
                  onMonth: (m) => onGo((mode: CalendarMode.month, anchor: LocalDate(anchor.year, m, 1))),
                ),
            };
            return Column(
              children: [
                if (r.truncated)
                  Card(
                    key: const Key('calendar-truncated'),
                    margin: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                    child: ListTile(
                      leading: const Icon(Icons.info_outline),
                      title: Text(l.tlTruncated),
                      subtitle: Text(l.tlTruncatedHint),
                    ),
                  ),
                Expanded(child: body),
              ],
            );
          },
        );
  }
}

/// A tap on an empty slot: a new event or task there, or an existing task
/// scheduled there (P03 UX U5).
/// UX17 (ADR-0133): adds [choice] (a new event or task, or one scheduled) in
/// the span [sel] chosen on the grid.
Future<void> _slotAction(BuildContext context, WidgetRef ref, String choice, GridSelection sel) async {
  final day = sel.day;
  final time = TimeOfDayValue(sel.start ~/ 60, sel.start % 60);
  final endMinute = sel.end.clamp(sel.start + 1, minutesPerDay - 1);
  final endTime = TimeOfDayValue(endMinute ~/ 60, endMinute % 60);
  final today = ref.read(todayProvider)();
  final zone = ref.read(deviceZoneProvider);
  final span = ExtraTimeInput(start: SchedulePointInput.at(day, time, zone), end: SchedulePointInput.at(day, endTime, zone));
  final start = TaskScheduleInput(start: span.start, end: span.end);
  switch (choice) {
    case 'event':
      // UX23 (ADR-0139): the add sheet, with the span's start and end.
      await showAddSheet(context, ref, kind: AddKind.event, date: day, time: time, endTime: endTime);
    case 'task':
      await showAddSheet(context, ref, date: day, time: time, endTime: endTime);
    case 'schedule':
      await _scheduleTaskIn(context, ref, start, span, today: today);
    case 'schedule-event':
      await _scheduleEventIn(context, ref, span, today: today);
    case 'pin':
      await _pinDocumentIn(context, ref, span.start, span.end!);
  }
}

/// UX25 (ADR-0141): a document pinned to [start]..[end]; pinned again
/// elsewhere it is another pin.
Future<void> _pinDocumentIn(BuildContext context, WidgetRef ref, SchedulePointInput start, SchedulePointInput end) async {
  final l = context.l10n;
  final docs = await ref.read(documentQueriesProvider).watchTree().first;
  if (!context.mounted) return;
  final byId = {for (final d in docs) d.id: d};
  String pathOf(DocumentNodeView d) {
    final up = <String>[];
    for (var p = d.parentId == null ? null : byId[d.parentId]; p != null && up.length < 8; p = p.parentId == null ? null : byId[p.parentId]) {
      up.insert(0, p.title);
    }
    return up.join(' / ');
  }

  final picked = await _showPicker<DocumentNodeView>(context, _PickItem<DocumentNodeView>(
    title: l.calPickDocument,
    empty: l.calNoDocuments,
    items: [
      for (final d in docs) _Pickable(value: d, key: 'pick-doc-${d.id}', title: d.title, subtitle: pathOf(d)),
    ],
  ));
  if (picked == null || !context.mounted) return;
  await reportResult(context, ref.read(documentServiceProvider).pin(picked.id, start, end));
}

/// An existing task in [start] (another time of it, if it has a schedule).
Future<void> _scheduleTaskIn(BuildContext context, WidgetRef ref, TaskScheduleInput start, ExtraTimeInput span,
    {required LocalDate today}) async {
  final l = context.l10n;
  // P06c E4 (ADR-0098): every task; a task with a schedule gets another time.
  final zone = ref.read(deviceZoneProvider);
  final tasks = ref.read(tasksProvider).valueOrNull ?? const <TaskView>[];
  final picked = await _showPicker<TaskView>(context, _PickItem<TaskView>(
      title: l.calPickTask,
      empty: l.calNoTasks,
      items: [
        for (final t in tasks)
          _Pickable(
            value: t,
            key: 'pick-task-${t.id}',
            title: t.title,
            subtitle: [
              t.schedule == null ? l.tpNotScheduled : describeSchedule(t.schedule!, today: today, deviceZone: zone),
              if (t.isDone) l.calDoneReopens,
            ].join(' · '),
            struck: t.isDone,
          ),
      ],
    ),
  );
  if (picked == null || !context.mounted) return;
  // A done task is opened again first (the owner's Q5); if that fails, nothing else is done.
  if (picked.isDone) {
    final reopened = await reportResult(context, ref.read(taskServiceProvider).reopen(picked.id));
    if (reopened is! CommandOk || !context.mounted) return;
  }
  if (picked.schedule == null) {
    await reportResult(context, ref.read(taskSchedulingProvider).setSchedule(picked.id, start));
  } else {
    await reportResult(context, ref.read(extraTimesProvider).add(ExtraTimeSubject.task, picked.id, span));
  }
}

/// An existing event in [span] (another time of it).
Future<void> _scheduleEventIn(BuildContext context, WidgetRef ref, ExtraTimeInput span, {required LocalDate today}) async {
  final l = context.l10n;
  final zone = ref.read(deviceZoneProvider);
  final events = ref.read(overviewEventsProvider).valueOrNull ?? const <OverviewEventView>[];
  final picked = await _showPicker<OverviewEventView>(context, _PickItem<OverviewEventView>(
      title: l.calPickEvent,
      empty: l.calNoEvents,
      items: [
        for (final e in events)
          _Pickable(
            value: e,
            key: 'pick-event-${e.id}',
            title: e.title,
            subtitle: [
              if (e.schedule != null) describeSchedule(e.schedule!, today: today, deviceZone: zone),
              if (e.isCancelled) l.calCancelledEvent,
            ].join(' · '),
            enabled: !e.isCancelled,
          ),
      ],
    ),
  );
  if (picked == null || !context.mounted) return;
  await reportResult(context, ref.read(extraTimesProvider).add(ExtraTimeSubject.event, picked.id, span));
}


class _Pickable<T> {
  const _Pickable({
    required this.value,
    required this.key,
    required this.title,
    required this.subtitle,
    this.struck = false,
    this.enabled = true,
  });
  final T value;
  final String key;
  final String title;
  final String subtitle;
  final bool struck;
  final bool enabled;
}

/// A list of items to pick from, with a filter on the title (P06c E4).
class _PickItem<T> extends StatefulWidget {
  const _PickItem({required this.title, required this.empty, required this.items});
  final String title;
  final String empty;
  final List<_Pickable<T>> items;

  @override
  State<_PickItem<T>> createState() => _PickItemState<T>();
}

/// UX22: the list to pick from as a sheet from the bottom, most of the
/// height for the list; the search starts only when its button is tapped.
Future<T?> _showPicker<T>(BuildContext context, _PickItem<T> picker) => showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      // UX27: over the whole app, so the keyboard is made room for once.
      useRootNavigator: true,
      showDragHandle: true,
      builder: (_) => picker,
    );

class _PickItemState<T> extends State<_PickItem<T>> {
  var _query = '';
  var _searching = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final q = _query.trim().toLowerCase();
    final shown = [for (final i in widget.items) if (q.isEmpty || i.title.toLowerCase().contains(q)) i];
    final media = MediaQuery.of(context);
    return Padding(
      key: const Key('pick-sheet'),
      // Above the keyboard once the search is typed in.
      padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
      child: SizedBox(
        height: math.min((media.size.height - media.viewInsets.bottom) * 0.75, sheetMaxHeight(media)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 8, 4),
            child: Row(children: [
              Expanded(child: Semantics(header: true, child: Text(widget.title, style: theme.textTheme.titleLarge))),
              if (widget.items.isNotEmpty)
                IconButton(
                  key: const Key('pick-search'),
                  tooltip: _searching ? l.cancel : l.calFilterTitle,
                  isSelected: _searching,
                  icon: Icon(_searching ? Icons.search_off : Icons.search),
                  onPressed: () => setState(() {
                    _searching = !_searching;
                    if (!_searching) _query = '';
                  }),
                ),
            ]),
          ),
          if (_searching)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: TextField(
                key: const Key('pick-filter'),
                // Asked for by the tap on the search button.
                autofocus: true,
                decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: l.calFilterTitle),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
          Expanded(
            child: widget.items.isEmpty || shown.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(widget.items.isEmpty ? widget.empty : l.calNoMatch),
                  )
                : ListView(
                    key: const Key('pick-list'),
                    children: [
                      for (final i in shown)
                        ListTile(
                          key: ValueKey(i.key),
                          enabled: i.enabled,
                          title: Text(i.title, style: i.struck ? const TextStyle(decoration: TextDecoration.lineThrough) : null),
                          subtitle: i.subtitle.isEmpty ? null : Text(i.subtitle),
                          onTap: i.enabled ? () => Navigator.pop(context, i.value) : null,
                        ),
                    ],
                  ),
          ),
        ]),
      ),
    );
  }
}

/// A timed item's block in the grid; opens the full row in a sheet.
class _GridBlock extends ConsumerWidget {
  const _GridBlock(this.e, this.v, {required this.height});
  final CalendarEntry e;
  final _ViewData v;
  final double height;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final color = _colorOf(ref, e, theme);
    final conflicted = v.conflicts.containsKey(e.key);
    final done = e.task?.isDone ?? false;
    final time = entryTime(e, deviceZone: ref.watch(deviceZoneProvider));
    final struck = e.isCancelled || done ? TextDecoration.lineThrough : null;
    // UX4 (ADR-0115): the parents' titles above the task's, when there is
    // room (always in the label).
    final path = _pathOf(ref, e);
    final pathLine = path.isNotEmpty && height >= 44;
    return Semantics(
      button: true,
      label: '${[...path, e.title].join(' / ')}, $time',
      excludeSemantics: true,
      child: Material(
        color: Color.alphaBlend(color.withValues(alpha: 0.18), theme.colorScheme.surface),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: ValueKey('chip-${e.key}'),
          onTap: () => openEntryOnGrid(context, ref, e, v),
          child: DecoratedBox(
            decoration: BoxDecoration(border: Border(left: BorderSide(color: color, width: 3))),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(4, 1, 2, 1),
              child: height < 30
                  ? Text(e.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(decoration: struck))
                  : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      if (pathLine)
                        Text(path.join(' / '),
                            key: ValueKey('block-path-${e.key}'),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                      Row(children: [
                        if (e.task != null) Icon(done ? Icons.check_box : Icons.check_box_outline_blank, size: 12),
                        if (e.pin != null) const Icon(Icons.push_pin_outlined, size: 12, key: Key('pin-mark')),
                        if (conflicted) Icon(Icons.warning_amber_rounded, size: 12, color: theme.colorScheme.error),
                        Expanded(
                          child: Text(e.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelMedium?.copyWith(decoration: struck)),
                        ),
                      ]),
                      if (height >= (pathLine ? 58 : 44))
                        Text(time, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.labelSmall),
                    ]),
            ),
          ),
        ),
      ),
    );
  }
}

/// What every view needs, computed once per range.
class _ViewData {
  _ViewData(this.range, this.from, this.to, this.today, this.first, {StateProvider<GridSelection?>? selection})
      : selection = selection ?? calendarSelectionProvider,
        byDay = entriesByDay(range, from, to),
        conflicts = conflictTitles(range);

  /// UX18: where a tapped block's span goes (the Calendar's, or the
  /// Timeline grid's).
  final StateProvider<GridSelection?> selection;
  final CalendarRange range;
  final LocalDate from;
  final LocalDate to;
  final LocalDate today;
  final Weekday first;
  final Map<LocalDate, List<CalendarEntry>> byDay;
  final Map<String, List<String>> conflicts;

  List<CalendarEntry> on(LocalDate d) => byDay[d] ?? const [];
}

class _MonthView extends StatelessWidget {
  const _MonthView(this.v, this.anchor, {required this.onDay});
  final _ViewData v;
  final LocalDate anchor;
  final ValueChanged<LocalDate> onDay;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LayoutBuilder(builder: (context, box) {
      final wide = box.maxWidth >= _weekColumnsMinWidth;
      return Column(
        key: const Key('calendar-month'),
        children: [
          Row(
            children: [
              for (final d in weekFrom(v.first))
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    // UX14 (ADR-0130): Saturday's and Sunday's colours.
                    child: Text(weekdayShort(d),
                        textAlign: TextAlign.center,
                        style: theme.textTheme.labelMedium?.copyWith(color: weekdayColourOf(context, d))),
                  ),
                ),
            ],
          ),
          for (var w = 0; w < 6; w++)
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < 7; i++)
                    Expanded(child: _MonthCell(v, v.from.addDays(w * 7 + i), anchor.month, wide: wide, onTap: onDay)),
                ],
              ),
            ),
        ],
      );
    });
  }
}

class _MonthCell extends ConsumerWidget {
  const _MonthCell(this.v, this.day, this.month, {required this.wide, required this.onTap});
  final _ViewData v;
  final LocalDate day;
  final int month;
  final bool wide;
  final ValueChanged<LocalDate> onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final entries = v.on(day);
    final isToday = day == v.today;
    final outside = day.month != month;
    final conflicted = entries.any((e) => v.conflicts.containsKey(e.key));
    final n = entries.length;
    final label = '${formatDateLong(day, today: v.today)}, '
        '${n == 0 ? 'nothing planned' : n == 1 ? '1 item' : '$n items'}'
        '${conflicted ? ', with overlaps' : ''}';
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        key: ValueKey('month-cell-$day'),
        onTap: () => onTap(day),
        child: DecoratedBox(
          decoration: BoxDecoration(border: Border.all(color: theme.dividerColor, width: 0.5)),
          child: Padding(
            padding: const EdgeInsets.all(2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                      decoration: isToday
                          ? BoxDecoration(color: theme.colorScheme.primary, borderRadius: BorderRadius.circular(10))
                          : null,
                      child: Text(
                        '${day.day}',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: isToday
                              ? theme.colorScheme.onPrimary
                              : outside
                                  ? theme.disabledColor
                                  : weekdayColourOf(context, day.weekday),
                        ),
                      ),
                    ),
                    if (conflicted)
                      Icon(Icons.warning_amber_rounded, size: 12, color: theme.colorScheme.error),
                  ],
                ),
                if (wide)
                  Expanded(
                    child: ClipRect(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final e in entries.take(3))
                            Text(e.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.labelSmall?.copyWith(
                                    decoration: e.isCancelled ? TextDecoration.lineThrough : null)),
                          if (n > 3) Text('+${n - 3} more', style: theme.textTheme.labelSmall),
                        ],
                      ),
                    ),
                  )
                else if (n > 0)
                  // UX15 (ADR-0131): one dot per item, in its own colour.
                  Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Center(
                      child: DayDots(
                        key: ValueKey('month-dots-$day'),
                        colours: [for (final e in entries.take(3)) _colorOf(ref, e, theme)],
                        more: n > 3,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// An item's sheet: its time's (a task's or an event's), or a pin's (UX25).
Widget _sheetOf(CalendarEntry e, _ViewData v) =>
    e.pin != null ? PinSheetBody(pin: e.pin!) : TimeSheetBody(tile: _EntryTile(e, v, inSheet: true), task: e.task, event: e.event);

/// A full row: an event row, or the task's own row (D6).
class _EntryTile extends ConsumerWidget {
  const _EntryTile(this.e, this.v, {this.inSheet = false});
  final bool inSheet;
  final CalendarEntry e;
  final _ViewData v;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final others = v.conflicts[e.key] ?? const [];
    final task = e.task;
    if (task != null) {
      final rows = {for (final r in orderTree(ref.watch(tasksProvider).value ?? const [])) r.task.id: r};
      return TaskOccurrenceTile(item: task, row: rows[task.taskId], today: v.today, conflictWith: others, inSheet: inSheet);
    }
    return EventTile(event: e.event!, entry: e, today: v.today, conflictWith: others, inSheet: inSheet);
  }
}

/// A small block in a week column; opens the full row in a sheet.
class _EntryChip extends ConsumerWidget {
  const _EntryChip(this.e, this.v);
  final CalendarEntry e;
  final _ViewData v;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final color = _colorOf(ref, e, theme);
    final conflicted = v.conflicts.containsKey(e.key);
    final done = e.task?.isDone ?? false;
    final time = entryTime(e, deviceZone: ref.watch(deviceZoneProvider));
    final path = _pathOf(ref, e); // UX4 (ADR-0115)
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Semantics(
        button: true,
        label: '${e.task != null ? 'Task' : e.pin != null ? 'Document' : 'Event'} ${[...path, e.title].join(' / ')}, $time'
            '${e.isCancelled ? ', cancelled' : ''}${done ? ', done' : ''}${conflicted ? ', overlaps' : ''}',
        excludeSemantics: true,
        child: InkWell(
          key: ValueKey('chip-${e.key}'),
          onTap: () => showModalBottomSheet<void>(
            context: context,
            showDragHandle: true,
            builder: (_) => SafeArea(
                child: Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _sheetOf(e, v))),
          ),
          child: Container(
            padding: const EdgeInsets.fromLTRB(6, 4, 4, 4),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              border: Border(left: BorderSide(color: color, width: 3)),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  if (e.task != null) Icon(done ? Icons.check_box : Icons.check_box_outline_blank, size: 12),
                  if (e.pin != null) const Icon(Icons.push_pin_outlined, size: 12),
                  if (conflicted) Icon(Icons.warning_amber_rounded, size: 12, color: theme.colorScheme.error),
                  Expanded(
                    child: Text(time, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.labelSmall),
                  ),
                ]),
                if (path.isNotEmpty)
                  Text(path.join(' / '),
                      key: ValueKey('chip-path-${e.key}'),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                Text(e.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelMedium?.copyWith(
                        decoration: e.isCancelled || done ? TextDecoration.lineThrough : null)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// UX4 (ADR-0115): a task's parents' titles, the level-1 task first; none
/// for an event or a level-1 task.
List<String> _pathOf(WidgetRef ref, CalendarEntry e) {
  final task = e.task;
  return task == null ? const [] : ancestorTitlesOf(ref.watch(tasksByIdProvider), task.taskId);
}

Color _colorOf(WidgetRef ref, CalendarEntry e, ThemeData theme) {
  // P03 UX U5: the item's own colour (U-D4) first (a subtask: its level-1
  // task's, UX4).
  final task = e.task;
  if (task != null) {
    // UX4 (ADR-0115): a subtask shows its level-1 task's colour.
    final c = shownColorIndexOf(ref.watch(tasksByIdProvider), task.taskId);
    return c != null && c >= 0 && c < itemPalette.length ? itemPalette[c].on(theme.brightness) : theme.colorScheme.tertiary;
  }
  // UX25 (ADR-0141): a pinned document, in one colour of its own.
  if (e.pin != null) return theme.colorScheme.secondary;
  final own = (ref.watch(overviewEventsProvider).valueOrNull ?? const <OverviewEventView>[])
      .where((x) => x.id == e.event!.eventId)
      .firstOrNull
      ?.colorIndex;
  if (own != null && own >= 0 && own < itemPalette.length) return itemPalette[own].on(theme.brightness);
  final id = e.event!.calendarId;
  final cals = ref.watch(calendarsProvider).value ?? const <CalendarView>[];
  final c = cals.where((c) => c.id == id).firstOrNull;
  return c == null ? theme.colorScheme.primary : Color(c.color);
}

enum _EventAction {
  openMap, // UX5
  edit,
  skip,
  cancelThis,
  move,
  editThis,
  undoThis,
  cancelAll,
  uncancelAll,
  trash,
  addExtra,
  changeExtra,
  removeExtra,
}

/// One occurrence of an event, with its actions: the whole event, or only
/// this time (D4).
class EventTile extends ConsumerWidget {
  const EventTile({
    super.key,
    required this.event,
    required this.entry,
    required this.today,
    this.conflictWith = const [],
    this.inSheet = false,
  });
  final EventItem event;

  /// UX10 (ADR-0121): shown in a time's sheet: a tap opens the time's page.
  final bool inSheet;
  final CalendarEntry entry;
  final LocalDate today;
  final List<String> conflictWith;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ev = event;
    final zone = ref.watch(deviceZoneProvider);
    final theme = Theme.of(context);
    final parts = <String>[
      // UX12 (ADR-0128): the device's clock; in a sheet, the event's own too.
      entryTime(entry, deviceZone: zone, withZone: inSheet),
      if (entry.lastDay != ev.start.date)
        'Until ${formatDate(entry.deviceEnd!.date, today: today)} ${deviceTimeText(ev.end!, entry.deviceEnd!, withZone: inSheet)}'.trimRight(),
      // UX5 (ADR-0116): the place's name and details.
      if (ev.place != null && ev.place!.summary.isNotEmpty)
        ev.place!.summary
      else if (ev.location != null && ev.location!.isNotEmpty)
        ev.location!,
      if (ev.isRepeating) 'Repeats',
      if (ev.isExtra) 'Another time',
      if (ev.isMoved) 'Moved',
      if (ev.isCancelled) 'Cancelled',
    ];
    return ListTile(
      key: ValueKey('event-${ev.eventId}@${ev.originalDate}${ev.extraId == null ? '' : '#${ev.extraId}'}'),
      leading: Icon(Icons.event, color: _colorOf(ref, entry, theme)),
      title: Text(ev.title,
          style: ev.isCancelled ? const TextStyle(decoration: TextDecoration.lineThrough) : null),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(parts.join(' · ')),
          if (conflictWith.isNotEmpty) ConflictBadge(conflictWith),
        ],
      ),
      // UX10 (ADR-0121): a tap shows the time's sheet; in the sheet, its page.
      onTap: () => inSheet
          ? openEventTimePage(context, ev, fromSheet: true)
          : showEventTimeSheet(context, ev, today: today),
      trailing: PopupMenuButton<_EventAction>(
        tooltip: 'Actions for ${ev.title}',
        onSelected: (a) => _onAction(context, ref, a),
        itemBuilder: (_) => _eventMenu(context, ev),
      ),
    );
  }

  Future<void> _onAction(BuildContext context, WidgetRef ref, _EventAction a) => _runEventAction(context, ref, event, today, a);
}

/// UX10 (ADR-0121): the actions of one time of an event (its item's menu, and
/// the menu of its time page).
List<PopupMenuEntry<_EventAction>> _eventMenu(BuildContext context, EventItem ev) => [

          if (ev.place case final p? when mapUrlOf(p) != null)

            PopupMenuItem(key: const Key('event-menu-open-map'), value: _EventAction.openMap, child: Text(context.l10n.placeOpenMap)),

          PopupMenuItem(

              value: _EventAction.edit, child: Text(ev.isRepeating && !ev.isExtra ? 'Edit every time…' : 'Edit event…')),

          // P06c: an extra time can be dropped (E3 adds its change).

          if (ev.isRepeating || ev.isExtra)

            const PopupMenuItem(value: _EventAction.skip, child: Text('Skip this time')),

          if (ev.isExtra && !ev.isRepeating)

            PopupMenuItem(value: _EventAction.changeExtra, child: Text(context.l10n.extraChange)),

          if (ev.isExtra && ev.isRepeating)

            PopupMenuItem(value: _EventAction.removeExtra, child: Text(context.l10n.extraRemoveAll)),

          PopupMenuItem(value: _EventAction.addExtra, child: Text(context.l10n.extraAdd)),

          if (ev.isRepeating) ...[

            if (!ev.isCancelled)

              const PopupMenuItem(value: _EventAction.cancelThis, child: Text('Cancel this time')),

            const PopupMenuItem(value: _EventAction.move, child: Text('Move this time…')),

            const PopupMenuItem(value: _EventAction.editThis, child: Text('Rename this time…')),

            if (ev.isMoved || ev.isCancelled)

              const PopupMenuItem(value: _EventAction.undoThis, child: Text('Undo the change to this time')),

          ],

          if (ev.isCancelled)

            const PopupMenuItem(value: _EventAction.uncancelAll, child: Text('Un-cancel the event'))

          else

            PopupMenuItem(

                value: _EventAction.cancelAll,

                child: Text(ev.isRepeating ? 'Cancel every time' : 'Cancel the event')),

          const PopupMenuItem(value: _EventAction.trash, child: Text('Move to trash')),
    ];

/// The menu of one time of an event, as on its item.
class EventTimeMenu extends ConsumerWidget {
  const EventTimeMenu({super.key, required this.event, required this.today});
  final EventItem event;
  final LocalDate today;

  @override
  Widget build(BuildContext context, WidgetRef ref) => PopupMenuButton<_EventAction>(
        key: const Key('time-menu'),
        tooltip: context.l10n.actionsForTitle(event.title),
        onSelected: (a) => _runEventAction(context, ref, event, today, a),
        itemBuilder: (_) => _eventMenu(context, event),
      );
}

Future<void> _runEventAction(BuildContext context, WidgetRef ref, EventItem event, LocalDate today, _EventAction a) async {
    final ev = event;
    final events = ref.read(eventServiceProvider);
    // P06c E3: one time of a repeating extra time is changed on the extra time.
    Future<CommandResult> change(EventOccurrenceChange? c) => ev.isExtra
        ? ref.read(extraTimesProvider).changeEventOccurrence(ev.extraId!, ev.originalDate, c)
        : events.changeOccurrence(ev.eventId, ev.originalDate, c);
    switch (a) {
      case _EventAction.openMap:
        if (ev.place != null) await openPlaceOnMap(context, ref, ev.place!);
      case _EventAction.edit:
        await openEventEditor(context, ref, eventId: ev.eventId);
      case _EventAction.skip when ev.isExtra && !ev.isRepeating:
        await reportResult(context, ref.read(extraTimesProvider).remove(ev.extraId!));
      case _EventAction.addExtra:
        await openExtraTimeEditor(context, ref,
            subject: ExtraTimeSubject.event, subjectId: ev.eventId, title: ev.title, date: ev.date);
      case _EventAction.changeExtra:
        final x = (await ref.read(extraTimesProvider).of(ExtraTimeSubject.event, ev.eventId))
            .where((x) => x.id == ev.extraId)
            .firstOrNull;
        if (x == null || !context.mounted) return;
        await openExtraTimeEditor(context, ref,
            subject: ExtraTimeSubject.event, subjectId: ev.eventId, title: ev.title, initial: x);
      case _EventAction.removeExtra:
        await reportResult(context, ref.read(extraTimesProvider).remove(ev.extraId!));
      case _EventAction.skip:
        await reportResult(context, change(const SkipEventOccurrence()));
      case _EventAction.cancelThis:
        await reportResult(context, change(const CancelEventOccurrence()));
      case _EventAction.move:
        final picked = await pickLocalDate(context, current: ev.date, today: today, help: 'Move this time to');
        if (picked == null || !context.mounted) return;
        await reportResult(context, change(MoveEventOccurrence(picked)));
      case _EventAction.editThis:
        final title =
            await showTextDialog(context, title: 'Rename this time', initial: ev.title, confirmLabel: 'Save');
        if (title == null || !context.mounted) return;
        await reportResult(context, change(EditEventOccurrence(title: title)));
      case _EventAction.undoThis:
        await reportResult(context, change(null));
      case _EventAction.cancelAll:
        await reportResult(context, events.setCancelled(ev.eventId, cancelled: true));
      case _EventAction.uncancelAll:
        await reportResult(context, events.setCancelled(ev.eventId, cancelled: false));
      case _EventAction.trash:
        final r = await reportResult(context, events.trash(ev.eventId));
        if (r is CommandOk && context.mounted) {
          showMessage(context, 'Event moved to the trash.',
              action: SnackBarAction(label: 'Undo', onPressed: () => events.restore(ev.eventId)));
        }
    }
}
