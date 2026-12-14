// P03 UX U5 (ADR-0049): the day and week time grid and the year view.
// The grid: an hour gutter, the all-day row, timed items side by side, the
// now line, the night hours folded until shown (U-D5), zoom by pinch,
// Ctrl+wheel or buttons. A tap on an empty slot asks what to put there.
// Positions come from calendar_grid.dart (pure); times are the device's
// wall clock resolved by the Time Kernel (deviceStart/deviceEnd).
import 'dart:async';
import 'dart:math' as math;
import '../widgets/day_colours.dart';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foundation/foundation.dart';
import 'package:intl/intl.dart';

import '../calendar_grid.dart';
import '../calendar_layout.dart';
import '../calendar_reschedule.dart' show Shift, shiftOf;
import '../span_drafts.dart' show TimeSpan;
import '../l10n.dart';
import '../providers.dart';
import '../schedule_text.dart';
import '../theme/lifeflow_theme.dart' show isPointerPlatform;

/// The height of one hour in the grid (zoom); kept while the app runs.
/// UX22: null: the hours shown fill the height down to the bottom (as the
/// day or week view opens), until zoomed.
final calendarHourHeightProvider = StateProvider<double?>((ref) => ref.read(calendarOpeningHourHeightProvider));

/// UX22: the hour height a day or week view opens with; null: fitting the
/// height (the app's; a test of the zoomed grid gives one).
final calendarOpeningHourHeightProvider = Provider<double?>((ref) => null);

/// UX22: the hour height that fits the day and week grid's height, as last
/// laid out (the zoom never goes below it).
final calendarFitHourHeightProvider = StateProvider<double>((ref) => defaultHourHeight);

/// The hour height of the day and week grid now.
double calendarHourHeightOf(WidgetRef ref) =>
    ref.read(calendarHourHeightProvider) ?? ref.read(calendarFitHourHeightProvider);

/// UX22: the hours at [h]; at or below the fit, they fit again.
void setCalendarHourHeight(WidgetRef ref, double h) {
  final fit = ref.read(calendarFitHourHeightProvider);
  ref.read(calendarHourHeightProvider.notifier).state =
      h <= fit + 0.5 ? null : math.min(h, math.max(fit, maxHourHeight));
}

/// Whether the night hours are shown (hidden by default, U-D5).
final calendarShowNightProvider = StateProvider<bool>((ref) => false);

/// UX17 (ADR-0133): a span of time chosen on the grid: a new one (a tap on an
/// empty slot, then what to add there), or an item's ([entry]) to change its
/// start and end. [start] and [end] are minutes of [day] on the device's clock.
class GridSelection {
  const GridSelection(this.day, this.start, this.end, {this.entry});
  final LocalDate day;
  final int start;
  final int end;
  final CalendarEntry? entry;

  GridSelection withTimes(int start, int end) => GridSelection(day, start, end, entry: entry);

  @override
  bool operator ==(Object o) =>
      o is GridSelection && o.day == day && o.start == start && o.end == end && o.entry?.key == entry?.key;
  @override
  int get hashCode => Object.hash(day, start, end, entry?.key);
}

/// The span chosen on the Calendar's grid; null: none.
final calendarSelectionProvider = StateProvider<GridSelection?>((ref) => null);

/// How long a new span is, from the slot tapped.
const newSelectionMinutes = 60;

/// The hit area of a selection's handle (its dot is smaller).
const selectionHandleSize = 28.0;

/// UX18 (ADR-0134): the span chosen on the Timeline's time grid (its own, so
/// the Calendar's stays as it was).
final timelineSelectionProvider = StateProvider<GridSelection?>((ref) => null);

/// UX18: the height of an hour on the Timeline's grid; null: the day fills
/// the height (never less).
final timelineHourHeightProvider = StateProvider<double?>((ref) => null);

/// UX18: how many days the Timeline's grid shows across (pinch to change).
final timelineColumnsProvider = StateProvider<double>((ref) => defaultTimelineColumns);
const defaultTimelineColumns = 3.0;
const minTimelineColumns = 1.0;
const maxTimelineColumns = 14.0;

/// UX18 (ADR-0134): the grid as the Timeline's: its days side by side,
/// scrolled sideways, more loaded near either end. [after] starts with the
/// day first in view at the start; [before] has the days before it, the
/// nearest first.
class EndlessDays {
  const EndlessDays({
    required this.before,
    required this.after,
    required this.onNearStart,
    required this.onNearEnd,
    this.onShown,
  });
  final List<LocalDate> before;
  final List<LocalDate> after;
  final VoidCallback onNearStart;
  final VoidCallback onNearEnd;

  /// The first and last day in view (even in part), after each scroll.
  final void Function(LocalDate first, LocalDate last)? onShown;

  /// The day at [i]: 0 is [after]'s first, -1 the day before it.
  LocalDate? dayAt(int i) => i >= 0 ? (i < after.length ? after[i] : null) : (-i - 1 < before.length ? before[-i - 1] : null);
}

/// UX24 (ADR-0140): spans being chosen on the grid (an editor's).
class GridDrafts {
  const GridDrafts({required this.spans, this.active, required this.onTap, required this.onResize});
  final List<TimeSpan> spans;
  final int? active;
  final ValueChanged<int> onTap;

  /// Span [index] now [start] to [end] minutes of its day.
  final void Function(int index, int start, int end) onResize;
}

/// The height of the Timeline grid's day bar.
const endlessHeaderHeight = 52.0;

/// The height of its all-day row (its items scroll inside).
const endlessAllDayHeight = 56.0;

/// Zooms by [factor], within the limits.
void zoomCalendar(WidgetRef ref, double factor) => setCalendarHourHeight(ref, calendarHourHeightOf(ref) * factor);

String _hhmm(int minute) =>
    '${(minute ~/ 60).toString().padLeft(2, '0')}:${(minute % 60).toString().padLeft(2, '0')}';

/// "14:30–15:30" (numbers only, as the other time spans).
String _span(int from, int to) => '${_hhmm(from)}–${_hhmm(to)}';

/// UX24: "2. 14:30–15:30" ([n] is the span's number).
String l10nSpanLabel(BuildContext context, int n, String when) => context.l10n.spanLabel(n, when);

/// UX24: a span's times as the grid shows them.
String spanTimes(TimeSpan s) => _span(s.start, s.end);

const _gutter = 52.0;
const _bottomClearance = 80.0;

/// A block being dragged: the entry, and the part of it that is drawn on
/// the day it is dragged from ([day], its first minute and length).
class _BlockDrag {
  const _BlockDrag(this.entry, this.day, this.minute, this.minutes);
  final CalendarEntry entry;
  final LocalDate day;
  final int minute;
  final int minutes;
}

/// Where a dragged block would land: shown as an outline while it is over a day.
class _DropPreview {
  const _DropPreview(this.day, this.minute, this.minutes);
  final LocalDate day;
  final int minute;
  final int minutes;
  @override
  bool operator ==(Object o) => o is _DropPreview && o.day == day && o.minute == minute && o.minutes == minutes;
  @override
  int get hashCode => Object.hash(day, minute, minutes);
}

class TimeGridView extends ConsumerStatefulWidget {
  const TimeGridView({
    super.key,
    required this.days,
    required this.byDay,
    required this.today,
    required this.block,
    required this.allDay,
    required this.onSlot,
    required this.onDay,
    this.canDrag,
    this.onMove,
    this.canRetime,
    this.onRetime,
    this.selection,
    this.endless,
    this.drafts,
  });

  /// The days in order. With [endless], all of them (its before, then its
  /// after).
  final List<LocalDate> days;
  final Map<LocalDate, List<CalendarEntry>> byDay;
  final LocalDate today;

  /// A timed item's block (it fills the given box).
  final Widget Function(CalendarEntry entry, double height) block;

  /// An all-day item's chip.
  final Widget Function(CalendarEntry entry) allDay;
  final void Function(LocalDate day, int minute) onSlot;
  final ValueChanged<LocalDate> onDay;

  /// P06d: whether a block can be dragged to another time or day, and what a
  /// drop does (the entry moved by this much on the wall clock).
  final bool Function(CalendarEntry entry)? canDrag;
  final void Function(CalendarEntry entry, Shift shift)? onMove;

  /// UX17 (ADR-0133): whether a chosen item's edges can be dragged, and what
  /// a drag of them does (the item from minute [from] to [to] of its day).
  final bool Function(CalendarEntry entry)? canRetime;
  final void Function(CalendarEntry entry, int from, int to)? onRetime;

  /// Where the chosen span is kept; the Calendar's by default.
  final StateProvider<GridSelection?>? selection;

  /// UX24 (ADR-0140): the spans an editor is choosing, numbered; the active
  /// one has the dots that change its start and end.
  final GridDrafts? drafts;

  /// UX18 (ADR-0134): the Timeline's endless grid instead of [days] across
  /// the width.
  final EndlessDays? endless;

  @override
  ConsumerState<TimeGridView> createState() => _TimeGridViewState();
}

class _TimeGridViewState extends ConsumerState<TimeGridView> {
  final _scroll = ScrollController();
  Timer? _tick;
  final _pointers = <int, Offset>{};
  double? _pinchStart;
  double? _pinchHeight;

  // P06d: dragging a block.
  final _viewKey = GlobalKey();
  final _columnKeys = <LocalDate, GlobalKey>{};
  _DropPreview? _preview;
  Offset? _dragPointer;
  Timer? _autoScroll;

  // UX18 (ADR-0134): the endless grid's sideways scroll (the day bar and the
  // all-day row follow the grid's), a column's width, the hour height that
  // fills the height, and what a pinch changes (the hours on their bar, the
  // columns elsewhere).
  final _hScroll = ScrollController();
  final _hHeader = ScrollController();
  final _hAllDay = ScrollController();
  double _columnWidth = 120;
  double _fitHourHeight = defaultHourHeight;

  /// UX22: the hour height that fits the day and week grid's height.
  double _calendarFit = defaultHourHeight;
  bool _pinchHours = false;
  double? _pinchColumns;
  LocalDate? _shownFirst;
  LocalDate? _shownLast;

  StateProvider<GridSelection?> get _selection => widget.selection ?? calendarSelectionProvider;

  @override
  void initState() {
    super.initState();
    // The now line moves once a minute.
    _tick = Timer.periodic(const Duration(minutes: 1), (_) {
      if (mounted) setState(() {});
    });
    _hScroll.addListener(_onHScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToStart());
  }

  @override
  void didUpdateWidget(TimeGridView old) {
    super.didUpdateWidget(old);
    // The endless grid loads more days at its start without moving.
    if (widget.endless == null && old.days.first != widget.days.first)
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToStart());
  }

  @override
  void dispose() {
    _tick?.cancel();
    _autoScroll?.cancel();
    _scroll.dispose();
    _hScroll.dispose();
    _hHeader.dispose();
    _hAllDay.dispose();
    super.dispose();
  }

  /// The day bar and the all-day row follow the grid; near an end, more days.
  void _onHScroll() {
    _syncStrips();
    _afterHScroll();
  }

  void _syncStrips() {
    if (!_hScroll.hasClients) return;
    final o = _hScroll.offset;
    for (final c in [_hHeader, _hAllDay]) {
      if (c.hasClients && c.offset != o) c.jumpTo(o);
    }
  }

  void _afterHScroll() {
    final e = widget.endless;
    if (e == null || !_hScroll.hasClients) return;
    final p = _hScroll.position;
    if (!p.hasContentDimensions || !p.hasViewportDimension) return;
    final ahead = p.viewportDimension * 2;
    if (p.extentBefore < ahead) e.onNearStart();
    if (p.extentAfter < ahead) e.onNearEnd();
    final w = _columnWidth;
    final first = (p.pixels / w).floor();
    final last = ((p.pixels + p.viewportDimension - 1) / w).floor();
    final a = e.dayAt(first) ?? e.dayAt(first + 1);
    final b = e.dayAt(last) ?? e.dayAt(last - 1);
    if (a != null && b != null && (a != _shownFirst || b != _shownLast)) {
      _shownFirst = a;
      _shownLast = b;
      e.onShown?.call(a, b);
    }
  }

  /// UX18: keeps the first day in view where it was when the columns change.
  void _setColumns(double columns) {
    final n = ref.read(timelineColumnsProvider.notifier);
    final next = columns.clamp(minTimelineColumns, maxTimelineColumns);
    if (next == n.state) return;
    final at = _hScroll.hasClients ? _hScroll.offset / _columnWidth : 0.0;
    n.state = next;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _hScroll.hasClients) _hScroll.jumpTo(at * _columnWidth);
    });
  }

  /// UX18: the hours of the endless grid zoomed; never less than the height.
  void _setHourHeight(double h) {
    ref.read(timelineHourHeightProvider.notifier).state =
        h <= _fitHourHeight + 0.5 ? null : math.min(h, math.max(_fitHourHeight, maxHourHeight));
  }

  GridScale _scale() {
    if (widget.endless != null) {
      final h = ref.read(timelineHourHeightProvider);
      return GridScale(hourHeight: math.max(_fitHourHeight, h ?? 0));
    }
    final s = ref.read(planningSettingsProvider).valueOrNull;
    final show = ref.read(calendarShowNightProvider);
    return GridScale(
      hourHeight: ref.read(calendarHourHeightProvider) ?? _calendarFit,
      hidden: show || s == null
          ? const []
          : hiddenSegments(s.hiddenFrom, s.hiddenTo),
    );
  }

  /// Today: an hour before now; another day: 07:00 (or after the fold).
  void _scrollToStart() {
    if (!mounted || !_scroll.hasClients) return;
    final now = ref.read(nowProvider)();
    final showsToday = widget.days.contains(widget.today);
    final minute = showsToday
        ? (now.hour * 60 + now.minute - 60).clamp(0, minutesPerDay)
        : 7 * 60;
    final y = _scale().yOf(minute);
    _scroll.jumpTo(y.clamp(0.0, _scroll.position.maxScrollExtent));
  }

  // --- P06d: dragging a block to another time or day --------------------------

  void _startDrag() {
    _autoScroll?.cancel();
    _autoScroll = Timer.periodic(const Duration(milliseconds: 16), (_) => _scrollNearEdge());
  }

  void _endDrag() {
    _autoScroll?.cancel();
    _autoScroll = null;
    _dragPointer = null;
    if (_preview != null && mounted) setState(() => _preview = null);
  }

  /// Near the top or bottom edge of the grid the dragged block scrolls it.
  void _scrollNearEdge() {
    final p = _dragPointer;
    final box = _viewKey.currentContext?.findRenderObject() as RenderBox?;
    if (p == null || box == null || !box.hasSize || !_scroll.hasClients) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final bottom = top + box.size.height;
    const edge = 56.0, step = 14.0;
    var dy = 0.0;
    if (p.dy < top + edge) {
      dy = -step * ((top + edge - p.dy) / edge).clamp(0.0, 1.0);
    } else if (p.dy > bottom - edge) {
      dy = step * ((p.dy - (bottom - edge)) / edge).clamp(0.0, 1.0);
    }
    if (dy != 0) {
      final to = (_scroll.offset + dy).clamp(0.0, _scroll.position.maxScrollExtent);
      if (to != _scroll.offset) _scroll.jumpTo(to);
    }
    // UX18: the endless grid scrolls sideways near its left and right edges.
    if (widget.endless == null || !_hScroll.hasClients) return;
    final left = box.localToGlobal(Offset.zero).dx + _gutter;
    final right = box.localToGlobal(Offset.zero).dx + box.size.width;
    var dx = 0.0;
    if (p.dx < left + edge) {
      dx = -step * ((left + edge - p.dx) / edge).clamp(0.0, 1.0);
    } else if (p.dx > right - edge) {
      dx = step * ((p.dx - (right - edge)) / edge).clamp(0.0, 1.0);
    }
    if (dx == 0) return;
    final h = _hScroll.position;
    final to = (h.pixels + dx).clamp(h.minScrollExtent, h.maxScrollExtent);
    if (to != h.pixels) _hScroll.jumpTo(to);
  }

  /// UX17: the minute (to the nearest [slotMinutes]) at [global] in [day]'s
  /// column.
  int? _minuteAt(LocalDate day, Offset global) {
    final box = _columnKeys[day]?.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return null;
    final scale = _scale();
    final y = box.globalToLocal(global).dy.clamp(0.0, scale.height);
    final m = scale.minuteAt((y + scale.hourHeight * slotMinutes / 120).clamp(0.0, scale.height - 1));
    return y >= scale.height - 1 ? minutesPerDay : m;
  }

  /// UX17: the chosen span's frame on [day]: around [left]..[width] (an
  /// item's block, or the whole column), with a dot at its top and its
  /// bottom that drag its start and its end.
  Widget _selectionFrame(BuildContext context, GridSelection sel, GridScale scale,
      {required double left, required double width, required bool handles}) {
    final theme = Theme.of(context);
    final colour = theme.colorScheme.primary;
    final top = scale.yOf(sel.start);
    final bottom = scale.yOf(sel.end.clamp(0, minutesPerDay));
    void drag(bool start, Offset global) {
      final m = _minuteAt(sel.day, global);
      final cur = ref.read(_selection);
      if (m == null || cur == null) return;
      final next = start
          ? cur.withTimes(m.clamp(0, cur.end - slotMinutes), cur.end)
          : cur.withTimes(cur.start, m.clamp(cur.start + slotMinutes, minutesPerDay));
      if (next != cur) ref.read(_selection.notifier).state = next;
    }

    void done() {
      final cur = ref.read(_selection);
      final e = cur?.entry;
      if (cur != null && e != null) widget.onRetime?.call(e, cur.start, cur.end);
    }

    Widget handle(bool start) => Positioned(
          key: ValueKey(start ? 'selection-top' : 'selection-bottom'),
          left: start ? left - selectionHandleSize / 2 + 10 : left + width - selectionHandleSize / 2 - 10,
          top: (start ? top : bottom) - selectionHandleSize / 2,
          width: selectionHandleSize,
          height: selectionHandleSize,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onVerticalDragUpdate: (u) => drag(start, u.globalPosition),
            onVerticalDragEnd: (_) => done(),
            child: Center(
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: colour, width: 2.5),
                ),
              ),
            ),
          ),
        );

    return Positioned.fill(
      child: Stack(clipBehavior: Clip.none, children: [
        Positioned(
          key: const Key('selection-frame'),
          top: top,
          height: (bottom - top).clamp(8.0, double.infinity),
          left: left,
          width: width,
          // Taps go through to the grid and to the block under it.
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: sel.entry == null ? colour.withValues(alpha: 0.12) : null,
                border: Border.all(color: colour, width: 2),
                borderRadius: BorderRadius.circular(6),
              ),
              child: sel.entry != null
                  ? null
                  : Padding(
                      padding: const EdgeInsets.all(4),
                      child: Text(_span(sel.start, sel.end),
                          key: const Key('selection-time'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelSmall?.copyWith(color: colour, fontWeight: FontWeight.w600)),
                    ),
            ),
          ),
        ),
        if (handles) ...[handle(true), handle(false)],
      ]),
    );
  }

  /// UX24 (ADR-0140): span [i] of the drafts on its day's column: a frame
  /// with its number and times (a tap makes it the active one); the active
  /// one has a dot at its top and bottom that change its start and end, in
  /// [slotMinutes] steps, never under [slotMinutes] long.
  Widget _draftFrame(BuildContext context, GridDrafts drafts, int i, GridScale scale, double width) {
    final theme = Theme.of(context);
    final s = drafts.spans[i];
    final active = drafts.active == i;
    final colour = theme.colorScheme.primary;
    final top = scale.yOf(s.start);
    final bottom = scale.yOf(s.end.clamp(0, minutesPerDay));
    void drag(bool start, Offset global) {
      final m = _minuteAt(s.day, global);
      final cur = widget.drafts?.spans.elementAtOrNull(i);
      if (m == null || cur == null) return;
      final (a, b) = start
          ? (m.clamp(0, cur.end - slotMinutes), cur.end)
          : (cur.start, m.clamp(cur.start + slotMinutes, minutesPerDay));
      if (a != cur.start || b != cur.end) widget.drafts?.onResize(i, a, b);
    }

    Widget handle(bool start) => Positioned(
          key: ValueKey(start ? 'span-top-$i' : 'span-bottom-$i'),
          left: start ? 1 - selectionHandleSize / 2 + 10 : width - 1 - selectionHandleSize / 2 - 10,
          top: (start ? top : bottom) - selectionHandleSize / 2,
          width: selectionHandleSize,
          height: selectionHandleSize,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onVerticalDragUpdate: (u) => drag(start, u.globalPosition),
            child: Center(
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                    color: theme.colorScheme.surface, shape: BoxShape.circle, border: Border.all(color: colour, width: 2.5)),
              ),
            ),
          ),
        );

    return Positioned.fill(
      child: Stack(clipBehavior: Clip.none, children: [
        Positioned(
          key: ValueKey('span-$i'),
          top: top,
          height: (bottom - top).clamp(8.0, double.infinity),
          left: 1,
          width: width - 2,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => drafts.onTap(i),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colour.withValues(alpha: active ? 0.28 : 0.16),
                border: Border.all(color: colour, width: active ? 2.5 : 1.5),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Padding(
                padding: const EdgeInsets.all(3),
                child: Text(l10nSpanLabel(context, i + 1, _span(s.start, s.end)),
                    key: ValueKey('span-time-$i'),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelSmall?.copyWith(color: colour, fontWeight: FontWeight.w600)),
              ),
            ),
          ),
        ),
        if (active) ...[handle(true), handle(false)],
      ]),
    );
  }

  /// The minute (to the nearest [slotMinutes]) the top of a dragged block is
  /// on in [day]'s column, or null over a folded night.
  int? _dropMinute(LocalDate day, Offset blockTopLeft) {
    final box = _columnKeys[day]?.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return null;
    final scale = _scale();
    final y = box.globalToLocal(blockTopLeft).dy.clamp(0.0, scale.height - 1);
    if (scale.foldAt(y) != null) return null;
    return scale.minuteAt(y + scale.hourHeight * slotMinutes / 120);
  }

  /// [block] that can be dragged: at once with a mouse, after a long press on
  /// touch (so scrolling the grid still works).
  Widget _draggable(BuildContext context, Widget block, _BlockDrag data, double width, double height) {
    final feedback = Material(
      key: const Key('block-drag-feedback'),
      type: MaterialType.transparency,
      child: SizedBox(
        width: width,
        height: height,
        child: Opacity(opacity: 0.9, child: Material(elevation: 6, borderRadius: BorderRadius.circular(4), child: widget.block(data.entry, height))),
      ),
    );
    final dragging = Opacity(opacity: 0.35, child: block);
    void update(DragUpdateDetails u) => _dragPointer = u.globalPosition;
    return isPointerPlatform(Theme.of(context).platform)
        ? Draggable<_BlockDrag>(
            data: data,
            feedback: feedback,
            childWhenDragging: dragging,
            onDragStarted: _startDrag,
            onDragUpdate: update,
            onDragEnd: (_) => _endDrag(),
            child: block,
          )
        : LongPressDraggable<_BlockDrag>(
            data: data,
            feedback: feedback,
            childWhenDragging: dragging,
            onDragStarted: _startDrag,
            onDragUpdate: update,
            onDragEnd: (_) => _endDrag(),
            child: block,
          );
  }

  /// UX18: whether [global] is on the hour bar.
  bool _onGutter(Offset global) {
    final box = _viewKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return false;
    return box.globalToLocal(global).dx < _gutter;
  }

  /// UX18: the distance a pinch is measured by: up and down on the hour bar,
  /// across in the columns (the whole distance when that part is too small).
  double _spread(Offset a, Offset b) {
    if (widget.endless == null) return (a - b).distance;
    final d = _pinchHours ? (a.dy - b.dy).abs() : (a.dx - b.dx).abs();
    return d >= 16 ? d : (a - b).distance;
  }

  void _onPointerDown(PointerDownEvent e) {
    _pointers[e.pointer] = e.position;
    if (_pointers.length == 2) {
      final p = _pointers.values.toList();
      if (widget.endless != null) {
        // UX18 (ADR-0134): on the hour bar the hours, elsewhere the columns.
        _pinchHours = _onGutter(p[0]);
        _pinchColumns = ref.read(timelineColumnsProvider);
        setState(() {}); // no sideways scrolling while pinching
      }
      _pinchStart = _spread(p[0], p[1]);
      _pinchHeight = _scale().hourHeight;
    }
  }

  void _onPointerMove(PointerMoveEvent e) {
    if (!_pointers.containsKey(e.pointer)) return;
    _pointers[e.pointer] = e.position;
    final start = _pinchStart, h = _pinchHeight;
    if (_pointers.length == 2 && start != null && start > 0 && h != null) {
      final p = _pointers.values.toList();
      final ratio = _spread(p[0], p[1]) / start;
      if (widget.endless == null) {
        setCalendarHourHeight(ref, h * ratio);
      } else if (_pinchHours) {
        _setHourHeight(h * ratio);
      } else if (_pinchColumns case final c? when ratio > 0) {
        _setColumns(c / ratio); // apart: fewer, wider days
      }
    }
  }

  void _onPointerUp(PointerEvent e) {
    final was = _pointers.length;
    _pointers.remove(e.pointer);
    if (_pointers.length < 2) {
      _pinchStart = _pinchHeight = _pinchColumns = null;
      if (was == 2 && widget.endless != null && mounted) setState(() {});
    }
  }

  /// Ctrl + wheel zooms (UX18: on the Timeline's grid, the hours over their
  /// bar and the columns elsewhere); the plain wheel scrolls.
  void _onSignal(PointerSignalEvent e) {
    if (e is! PointerScrollEvent || !HardwareKeyboard.instance.isControlPressed)
      return;
    GestureBinding.instance.pointerSignalResolver.register(e, (event) {
      final dy = (event as PointerScrollEvent).scrollDelta.dy;
      if (dy == 0) return;
      final f = dy < 0 ? 1.15 : 1 / 1.15;
      if (widget.endless == null) {
        zoomCalendar(ref, f);
      } else if (_onGutter(event.position)) {
        _setHourHeight(_scale().hourHeight * f);
      } else {
        _setColumns(ref.read(timelineColumnsProvider) / f);
      }
    });
  }

  /// UX18: a drag on the day bar or the all-day row scrolls the grid.
  void _dragBy(double dx) {
    if (!_hScroll.hasClients) return;
    final p = _hScroll.position;
    _hScroll.jumpTo((p.pixels - dx).clamp(p.minScrollExtent, p.maxScrollExtent));
  }

  /// UX18 (ADR-0134): the corner over the hours says the month and year of
  /// the first day in view; the next month's first day pushes it out.
  Widget _monthCorner(BuildContext context, EndlessDays e) {
    final theme = Theme.of(context);
    Widget label(LocalDate d, Key key) {
      final m = DateTime(d.year, d.month);
      return Semantics(
        key: key,
        header: true,
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(DateFormat.MMM().format(m),
              maxLines: 1, overflow: TextOverflow.clip, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600)),
          Text(DateFormat.y().format(m), maxLines: 1, style: theme.textTheme.labelSmall),
        ]),
      );
    }

    return ClipRect(
      child: AnimatedBuilder(
        animation: _hScroll,
        builder: (context, _) {
          final o = _hScroll.hasClients && _hScroll.position.hasPixels ? _hScroll.offset : 0.0;
          final w = _columnWidth;
          final i = (o / w).floor();
          final first = e.dayAt(i) ?? e.dayAt(i + 1);
          if (first == null) return const SizedBox.shrink();
          LocalDate? next;
          var shift = 0.0;
          for (var j = i + 1; j <= i + 3; j++) {
            final d = e.dayAt(j);
            if (d == null) break;
            if (d.month != first.month || d.year != first.year) {
              final x = j * w - o; // its left edge, from the grid's
              if (x < _gutter) {
                next = d;
                shift = x - _gutter;
              }
              break;
            }
          }
          return Stack(children: [
            Positioned(left: shift, top: 0, bottom: 0, width: _gutter, child: label(first, const Key('timeline-grid-month'))),
            if (next != null)
              Positioned(
                  left: shift + _gutter, top: 0, bottom: 0, width: _gutter, child: label(next, const Key('timeline-grid-month-next'))),
          ]);
        },
      ),
    );
  }

  /// UX18 (ADR-0134): the Timeline's grid: the corner, the day bar and the
  /// all-day row over the hours and the days; the day bar and the all-day
  /// row scroll sideways with the days. The hours fill the height until
  /// zoomed on their bar, then scroll up and down.
  Widget _endless(BuildContext context, EndlessDays e,
      {required Widget Function(LocalDate) dayLabel,
      required Map<LocalDate, List<CalendarEntry>> allDay,
      required bool hasAllDay,
      required Widget Function() gutter,
      required Widget Function(LocalDate, int) column,
      required VoidCallback rescale}) {
    final theme = Theme.of(context);
    final l = context.l10n;
    final columns = ref.watch(timelineColumnsProvider);
    final pinching = _pointers.length >= 2;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _syncStrips();
      _afterHScroll();
    });
    return LayoutBuilder(builder: (context, box) {
      final top = endlessHeaderHeight + (hasAllDay ? endlessAllDayHeight : 0);
      final room = math.max(8.0 * 24, box.maxHeight - top);
      _fitHourHeight = room / 24;
      _columnWidth = math.max(40.0, (box.maxWidth - _gutter) / columns);
      rescale();
      final scale = _scale();
      final w = _columnWidth;
      final line = BorderSide(color: theme.dividerColor);

      Widget strip(ScrollController c, Widget Function(LocalDate d, int i) cell, {required bool user, Key? key}) =>
          CustomScrollView(
            key: key,
            controller: c,
            scrollDirection: Axis.horizontal,
            center: const ValueKey('endless-after'),
            physics: !user || pinching ? const NeverScrollableScrollPhysics() : const _CtrlWheelZooms(),
            // A mouse drags the days too, as the Calendar's pages.
            scrollBehavior: ScrollConfiguration.of(context)
                .copyWith(dragDevices: PointerDeviceKind.values.toSet(), scrollbars: false),
            slivers: [
              SliverFixedExtentList(
                itemExtent: w,
                delegate: SliverChildBuilderDelegate((_, i) => cell(e.before[i], -i - 1), childCount: e.before.length),
              ),
              SliverFixedExtentList(
                key: const ValueKey('endless-after'),
                itemExtent: w,
                delegate: SliverChildBuilderDelegate((_, i) => cell(e.after[i], i), childCount: e.after.length),
              ),
            ],
          );

      Widget follower(ScrollController c, Widget Function(LocalDate d, int i) cell, Key key) => GestureDetector(
            // The days follow the finger from where it went down.
            dragStartBehavior: DragStartBehavior.down,
            onHorizontalDragUpdate: (u) => _dragBy(u.delta.dx),
            child: strip(c, cell, user: false, key: key),
          );

      final header = SizedBox(
        height: endlessHeaderHeight,
        child: Row(children: [
          SizedBox(width: _gutter, child: _monthCorner(context, e)),
          Expanded(child: follower(_hHeader, (d, _) => dayLabel(d), const Key('timeline-grid-days'))),
        ]),
      );

      final allDayRow = Container(
        key: const Key('all-day-row'),
        height: endlessAllDayHeight,
        decoration: BoxDecoration(border: Border(bottom: line)),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(
            width: _gutter,
            child: Padding(
              padding: const EdgeInsets.only(top: 6, left: 4),
              child: Text(l.tlAllDay, style: theme.textTheme.labelSmall),
            ),
          ),
          Expanded(
            child: follower(
              _hAllDay,
              (d, _) => Padding(
                padding: const EdgeInsets.all(2),
                child: SingleChildScrollView(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    for (final x in allDay[d] ?? const <CalendarEntry>[]) widget.allDay(x),
                  ]),
                ),
              ),
              const Key('timeline-grid-all-day'),
            ),
          ),
        ]),
      );

      final body = Listener(
        key: _viewKey,
        onPointerDown: _onPointerDown,
        onPointerMove: _onPointerMove,
        onPointerUp: _onPointerUp,
        onPointerCancel: _onPointerUp,
        onPointerSignal: _onSignal,
        child: SingleChildScrollView(
          key: const Key('timeline-grid-hours'),
          controller: _scroll,
          physics: pinching ? const NeverScrollableScrollPhysics() : const _CtrlWheelZooms(),
          child: SizedBox(
            // Not zoomed: exactly the room (the sum of the hours can run a
            // fraction of a pixel over it, and the hours would then scroll).
            height: scale.hourHeight > _fitHourHeight ? scale.height : room,
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              gutter(),
              Expanded(
                child: strip(
                  _hScroll,
                  (d, i) => DecoratedBox(decoration: BoxDecoration(border: Border(left: line)), child: column(d, i)),
                  user: true,
                  key: const Key('timeline-grid'),
                ),
              ),
            ]),
          ),
        ),
      );

      return Column(children: [
        header,
        if (hasAllDay) allDayRow,
        Expanded(child: body),
      ]);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    ref.watch(calendarHourHeightProvider);
    ref.watch(calendarShowNightProvider);
    if (widget.endless != null) {
      ref.watch(timelineHourHeightProvider);
      ref.watch(timelineColumnsProvider);
    }
    final settings = ref.watch(planningSettingsProvider).valueOrNull;
    // UX18: set again once the endless grid knows its height (the columns,
    // built after that, read it then).
    var scale = _scale();
    final now = ref.watch(nowProvider)();
    final nowMinute = now.hour * 60 + now.minute;
    final days = widget.days;
    final allDay = {
      for (final d in days)
        d: [
          for (final e in widget.byDay[d] ?? const <CalendarEntry>[])
            if (e.isAllDay) e
        ]
    };
    final hasAllDay = allDay.values.any((v) => v.isNotEmpty);
    final timed = {
      for (final list in widget.byDay.values)
        for (final e in list)
          if (!e.isAllDay) e.key: e
    }.values;

    Widget dayLabel(LocalDate d) {
      final isToday = d == widget.today;
      return InkWell(
        key: ValueKey('day-header-$d'),
        onTap: () => widget.onDay(d),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Semantics(
            header: true,
            button: true,
            child: Column(children: [
              // UX14 (ADR-0130): Saturday's and Sunday's colours.
              Text(weekdayShort(d.weekday),
                  style: theme.textTheme.labelSmall?.copyWith(color: weekdayColourOf(context, d.weekday))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: isToday
                    ? BoxDecoration(
                        color: theme.colorScheme.primary,
                        borderRadius: BorderRadius.circular(10))
                    : null,
                child: Text(d.day.toString(),
                    style: theme.textTheme.titleSmall?.copyWith(
                        color: isToday ? theme.colorScheme.onPrimary : weekdayColourOf(context, d.weekday))),
              ),
            ]),
          ),
        ),
      );
    }

    final header = days.length == 1
        ? const SizedBox.shrink()
        : Row(children: [
            const SizedBox(width: _gutter),
            for (final d in days) Expanded(child: dayLabel(d)),
          ]);

    final allDayRow = !hasAllDay
        ? const SizedBox.shrink()
        : Container(
            key: const Key('all-day-row'),
            decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: theme.dividerColor))),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(
                width: _gutter,
                child: Padding(
                  padding: const EdgeInsets.only(top: 6, left: 4),
                  child: Text(l.tlAllDay, style: theme.textTheme.labelSmall),
                ),
              ),
              for (final d in days)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final e in allDay[d]!.take(2)) widget.allDay(e),
                          if (allDay[d]!.length > 2)
                            TextButton(
                              onPressed: () => widget.onDay(d),
                              child:
                                  Text(l.calAllDayMore(allDay[d]!.length - 2)),
                            ),
                        ]),
                  ),
                ),
            ]),
          );

    final folds = scale.hidden;
    // UX18: the Timeline's grid labels 00:00 too (at the top).
    final firstHour = widget.endless != null ? 0 : 1;
    Widget gutterOf(GridScale scale) => SizedBox(
      key: const Key('hour-bar'),
      width: _gutter,
      height: scale.height,
      child: Stack(children: [
        for (var h = firstHour; h < 24; h++)
          if (!folds.any((f) => h * 60 > f.$1 && h * 60 < f.$2) &&
              !folds.any((f) => f.$2 == h * 60))
            Positioned(
              top: math.max(0.0, scale.yOf(h * 60) - 7),
              right: 6,
              child: Text(_hhmm(h * 60),
                  style: theme.textTheme.labelSmall
                      ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            ),
      ]),
    );

    Widget column(LocalDate d, int index) =>
        LayoutBuilder(builder: (context, box) {
          final w = box.maxWidth;
          final spans = <DaySpan>[];
          final byKey = <String, CalendarEntry>{};
          // By the DEVICE's date: an item elsewhere can fall on another day here.
          for (final e in timed) {
            final s = daySpan(e.key, e.deviceStart, e.deviceEnd, d);
            if (s != null) {
              spans.add(s);
              byKey[e.key] = e;
            }
          }
          final placed = placeSpans(spans);
          final canDrag = widget.canDrag;
          return DragTarget<_BlockDrag>(
            onWillAcceptWithDetails: (_) => true,
            onMove: (det) {
              final m = _dropMinute(d, det.offset);
              final next = m == null ? null : _DropPreview(d, m, det.data.minutes);
              if (next != _preview) setState(() => _preview = next);
            },
            onLeave: (_) {
              if (_preview?.day == d) setState(() => _preview = null);
            },
            onAcceptWithDetails: (det) {
              final m = _dropMinute(d, det.offset);
              setState(() => _preview = null);
              if (m == null) return;
              widget.onMove?.call(
                  det.data.entry, shiftOf(fromDay: det.data.day, fromMinute: det.data.minute, toDay: d, toMinute: m));
            },
            builder: (context, _, __) => SizedBox(
            key: _columnKeys.putIfAbsent(d, GlobalKey.new),
            height: scale.height,
            child: Stack(children: [
              Positioned.fill(
                child: GestureDetector(
                  key: ValueKey('grid-$d'),
                  behavior: HitTestBehavior.opaque,
                  onTapUp: (t) {
                    final fold = scale.foldAt(t.localPosition.dy);
                    if (fold != null) {
                      ref.read(calendarShowNightProvider.notifier).state = true;
                    } else {
                      widget.onSlot(d, scale.minuteAt(t.localPosition.dy));
                    }
                  },
                  child: CustomPaint(
                    painter: _GridPainter(scale,
                        line: theme.dividerColor,
                        fold: theme.colorScheme.surfaceContainerHigh,
                        today: d == widget.today
                            ? theme.colorScheme.primary.withValues(alpha: 0.04)
                            : null),
                  ),
                ),
              ),
              if (index == 0 && settings != null)
                for (final f in folds)
                  Positioned(
                    top: scale.yOf(f.$1),
                    height: scale.yOf(f.$2) - scale.yOf(f.$1),
                    left: 4,
                    right: 4,
                    child: IgnorePointer(
                      child: Center(
                        child: Text(
                          l.calNightFold(_hhmm(f.$1), _hhmm(f.$2)),
                          key: const Key('night-fold'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant),
                        ),
                      ),
                    ),
                  ),
              for (final p in placed)
                () {
                  final top = scale.yOf(p.span.start);
                  final height = (scale.yOf(p.span.end) - top - 1)
                      .clamp(8.0, double.infinity);
                  final entry = byKey[p.span.key]!;
                  final blockWidth = w / p.columns - 2;
                  var block = widget.block(entry, height);
                  if (canDrag != null && canDrag(entry)) {
                    block = _draggable(context, block,
                        _BlockDrag(entry, d, p.span.start, p.span.end - p.span.start), blockWidth, height);
                  }
                  return Positioned(
                    top: top,
                    height: height,
                    left: w * p.column / p.columns + 1,
                    width: blockWidth,
                    child: block,
                  );
                }(),
              // UX24 (ADR-0140): the spans an editor is choosing.
              if (widget.drafts case final dr?)
                for (var i = 0; i < dr.spans.length; i++)
                  if (dr.spans[i].day == d) _draftFrame(context, dr, i, scale, w),
              // UX17 (ADR-0133): the chosen span, with its handles.
              if (ref.watch(_selection) case final sel? when sel.day == d)
                () {
                  final e = sel.entry;
                  if (e == null) {
                    return _selectionFrame(context, sel, scale, left: 1, width: w - 2, handles: true);
                  }
                  final p = placed.where((p) => p.span.key == e.key).firstOrNull;
                  if (p == null) return const SizedBox.shrink();
                  return _selectionFrame(context, sel, scale,
                      left: w * p.column / p.columns + 1,
                      width: w / p.columns - 2,
                      handles: widget.canRetime?.call(e) ?? false);
                }(),
              if (_preview case final pv? when pv.day == d)
                () {
                  final top = scale.yOf(pv.minute);
                  final end = scale.yOf((pv.minute + pv.minutes).clamp(0, minutesPerDay));
                  return Positioned(
                    key: const Key('drop-preview'),
                    top: top,
                    height: (end - top).clamp(8.0, double.infinity),
                    left: 1,
                    right: 1,
                    child: IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withValues(alpha: 0.14),
                          border: Border.all(color: theme.colorScheme.primary, width: 2),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(2),
                          child: Text(_hhmm(pv.minute),
                              style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.primary)),
                        ),
                      ),
                    ),
                  );
                }(),
              if (d == widget.today)
                Positioned(
                  key: const Key('now-line'),
                  top: scale.yOf(nowMinute) - 1,
                  left: 0,
                  right: 0,
                  height: 2,
                  child: IgnorePointer(
                    child: Semantics(
                      label: [l.calNow, _hhmm(nowMinute)].join(' '),
                      child: Container(color: theme.colorScheme.error),
                    ),
                  ),
                ),
            ]),
            ),
          );
        });

    if (widget.endless case final endless?) {
      return _endless(context, endless,
          dayLabel: dayLabel,
          allDay: allDay,
          hasAllDay: hasAllDay,
          gutter: () => gutterOf(scale),
          column: column,
          rescale: () => scale = _scale());
    }

    return Column(children: [
      header,
      allDayRow,
      Expanded(
        child: Listener(
          key: _viewKey,
          onPointerDown: _onPointerDown,
          onPointerMove: _onPointerMove,
          onPointerUp: _onPointerUp,
          onPointerCancel: _onPointerUp,
          onPointerSignal: _onSignal,
          // UX22: as it opens, the hours shown fill the height down to the
          // bottom (behind the view switcher); zoomed, they scroll, with
          // room under the last one.
          child: LayoutBuilder(builder: (context, box) {
            final fitted = ref.watch(calendarHourHeightProvider) == null;
            final room = box.maxHeight;
            if (room.isFinite) {
              final folded = scale.hidden.fold(0, (n, f) => n + f.$2 - f.$1);
              final shown = (minutesPerDay - folded) / 60;
              final fit = math.max(8.0, (room - scale.hidden.length * scale.foldedHeight) / math.max(1.0, shown));
              _calendarFit = fit;
              if (ref.read(calendarFitHourHeightProvider) != fit) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) ref.read(calendarFitHourHeightProvider.notifier).state = fit;
                });
              }
              scale = _scale();
            }
            return SingleChildScrollView(
              key: const Key('calendar-grid'),
              controller: _scroll,
              padding: EdgeInsets.only(bottom: fitted ? 0 : _bottomClearance),
              child: SizedBox(
                // Fitted: exactly the room (the sum of the hours can run a
                // fraction of a pixel over it, and would then scroll).
                height: fitted && room.isFinite ? room : scale.height,
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  gutterOf(scale),
                  for (var i = 0; i < days.length; i++)
                    Expanded(
                      child: DecoratedBox(
                        decoration: BoxDecoration(border: Border(left: BorderSide(color: theme.dividerColor))),
                        child: column(days[i], i),
                      ),
                    ),
                ]),
              ),
            );
          }),
        ),
      ),
    ]);
  }
}

/// UX18: the Timeline grid's scrolling leaves Ctrl + the wheel to the zoom.
class _CtrlWheelZooms extends ScrollPhysics {
  const _CtrlWheelZooms({super.parent});

  @override
  _CtrlWheelZooms applyTo(ScrollPhysics? ancestor) => _CtrlWheelZooms(parent: buildParent(ancestor));

  @override
  bool shouldAcceptUserOffset(ScrollMetrics position) =>
      !HardwareKeyboard.instance.isControlPressed && super.shouldAcceptUserOffset(position);
}

class _GridPainter extends CustomPainter {
  _GridPainter(this.scale,
      {required this.line, required this.fold, this.today});
  final GridScale scale;
  final Color line;
  final Color fold;
  final Color? today;

  @override
  void paint(Canvas canvas, Size size) {
    if (today != null)
      canvas.drawRect(Offset.zero & size, Paint()..color = today!);
    final p = Paint()
      ..color = line
      ..strokeWidth = 0.5;
    for (var h = 0; h <= 24; h++) {
      final y = scale.yOf(h * 60);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
    }
    for (final (from, to) in scale.hidden) {
      canvas.drawRect(
          Rect.fromLTRB(0, scale.yOf(from), size.width, scale.yOf(to)),
          Paint()..color = fold);
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) =>
      old.scale.hourHeight != scale.hourHeight ||
      old.scale.hidden != scale.hidden ||
      old.today != today;
}

/// Twelve small months (U-D6): a day opens the day view, a month's name the
/// month view.
class YearView extends StatelessWidget {
  const YearView({
    super.key,
    required this.year,
    required this.counts,
    this.colours = const {},
    required this.first,
    required this.today,
    required this.onDay,
    required this.onMonth,
  });
  final int year;

  /// Items per day (for the marks).
  final Map<LocalDate, int> counts;

  /// UX15 (ADR-0131): the colours of each day's items, in order.
  final Map<LocalDate, List<Color>> colours;
  final Weekday first;
  final LocalDate today;
  final ValueChanged<LocalDate> onDay;
  final ValueChanged<int> onMonth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = context.l10n;
    final weekdays = [
      for (var i = 0; i < 7; i++) Weekday.values[(first.index + i) % 7]
    ];
    return LayoutBuilder(builder: (context, box) {
      final perRow = box.maxWidth >= 900 ? 4 : (box.maxWidth >= 600 ? 3 : 2);
      return GridView.count(
        key: const Key('calendar-year'),
        crossAxisCount: perRow,
        padding: const EdgeInsets.fromLTRB(8, 8, 8, _bottomClearance),
        childAspectRatio: perRow == 2 ? 0.78 : 0.9,
        children: [
          for (var m = 1; m <= 12; m++)
            Card(
              margin: const EdgeInsets.all(4),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Column(children: [
                  TextButton(
                    key: ValueKey('year-month-$m'),
                    style: TextButton.styleFrom(
                        minimumSize: const Size(0, 28),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                    onPressed: () => onMonth(m),
                    child: Text(DateFormat.MMMM().format(DateTime(year, m)),
                        style: theme.textTheme.titleSmall?.copyWith(
                            color: today.year == year && today.month == m
                                ? theme.colorScheme.primary
                                : null)),
                  ),
                  Row(children: [
                    for (final w in weekdays)
                      Expanded(
                        child: ExcludeSemantics(
                          child: Text(weekdayShort(w).substring(0, 1),
                              textAlign: TextAlign.center,
                              style: theme.textTheme.labelSmall?.copyWith(color: weekdayColourOf(context, w))),
                        ),
                      ),
                  ]),
                  for (final week in yearMonthGrid(year, m, first))
                    Expanded(
                      child: Row(children: [
                        for (final d in week)
                          Expanded(
                            child: d == null
                                ? const SizedBox.shrink()
                                : Semantics(
                                    button: true,
                                    label: l.calDayItems(
                                        formatDateLong(d, today: today),
                                        counts[d] ?? 0),
                                    excludeSemantics: true,
                                    child: InkWell(
                                      key: ValueKey('year-day-$d'),
                                      customBorder: const CircleBorder(),
                                      onTap: () => onDay(d),
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.all(2),
                                              decoration: d == today
                                                  ? BoxDecoration(
                                                      color: theme
                                                          .colorScheme.primary,
                                                      shape: BoxShape.circle)
                                                  : null,
                                              child: Text(d.day.toString(),
                                                  style: theme
                                                      .textTheme.labelSmall
                                                      ?.copyWith(
                                                          color: d == today
                                                              ? theme
                                                                  .colorScheme
                                                                  .onPrimary
                                                              : weekdayColourOf(context, d.weekday))),
                                            ),
                                            // UX15 (ADR-0131): its items' colours.
                                            if ((counts[d] ?? 0) > 0)
                                              DayDots(
                                                key: ValueKey('year-dots-$d'),
                                                colours: distinctColours(colours[d] ?? const []),
                                                size: 4,
                                                max: 3,
                                              ),
                                          ]),
                                      ),
                                    ),
                                  ),
                          ),
                      ]),
                    ),
                ]),
              ),
            ),
        ],
      );
    });
  }
}

/// UX15 (ADR-0131): [colours] once each, in order (a day of three red
/// tasks and a blue event: red, blue).
List<Color> distinctColours(List<Color> colours) {
  final seen = <int>{};
  return [for (final c in colours) if (seen.add(c.toARGB32())) c];
}

/// UX15 (ADR-0131): a day's items as dots of their colours: at most [max],
/// then a "+" when there are more.
class DayDots extends StatelessWidget {
  const DayDots({super.key, required this.colours, this.size = 6, this.max = 3, this.more = false});
  final List<Color> colours;
  final double size;
  final int max;

  /// More items than dots (a "+" after them).
  final bool more;

  @override
  Widget build(BuildContext context) {
    final shown = colours.take(max).toList();
    return Row(mainAxisSize: MainAxisSize.min, children: [
      for (final c in shown)
        Container(
          width: size,
          height: size,
          margin: EdgeInsets.symmetric(horizontal: size / 6),
          decoration: BoxDecoration(color: c, shape: BoxShape.circle),
        ),
      if (more || colours.length > max)
        Icon(Icons.add, key: const ValueKey('day-dots-more'), size: size * 2, color: Theme.of(context).colorScheme.onSurfaceVariant),
    ]);
  }
}

/// The view switcher at the bottom (dogfooding C3): four separate buttons,
/// each on its own translucent background so the content shows around and
/// through them; the selected one is a little stronger, and also bold and
/// marked for screen readers (never colour alone).
class CalendarModeSwitcher extends StatelessWidget {
  const CalendarModeSwitcher({super.key, required this.mode, required this.onChanged});
  final CalendarMode mode;
  final ValueChanged<CalendarMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    Widget button(CalendarMode m, String label) {
      final on = m == mode;
      return Semantics(
        button: true,
        selected: on,
        child: Material(
          key: ValueKey('calendar-mode-${m.name}'),
          color: on ? scheme.primaryContainer.withValues(alpha: 0.85) : scheme.surfaceContainerHigh.withValues(alpha: 0.55),
          shape: const StadiumBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: on ? null : () => onChanged(m),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Text(label,
                  style: text.labelLarge?.copyWith(
                      color: on ? scheme.onPrimaryContainer : scheme.onSurface,
                      fontWeight: on ? FontWeight.w700 : FontWeight.w500)),
            ),
          ),
        ),
      );
    }

    // Scales down rather than overflow on a narrow window with large text.
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width - 24),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          key: const Key('calendar-mode'),
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final (m, label) in [
              (CalendarMode.day, l.calDay),
              (CalendarMode.week, l.calWeek),
              (CalendarMode.month, l.calMonth),
              (CalendarMode.year, l.calYear),
            ]) ...[
              if (m != CalendarMode.day) const SizedBox(width: 8),
              button(m, label),
            ],
          ],
        ),
      ),
    );
  }
}