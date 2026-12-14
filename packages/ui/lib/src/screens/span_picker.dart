// UX24 (ADR-0140): an item's times on the time grid. In its editor, the
// spans being chosen (the first its own time, the others other times) over
// what else is planned, faded, so the free time shows; its repeating times
// show in its colour and move one at a time, as on the Calendar. On its page
// (task, event), its times only, as a grid or a list.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foundation/foundation.dart';

import '../calendar_grid.dart' show minutesPerDay, slotMinutes;
import '../calendar_layout.dart';
import '../calendar_reschedule.dart';
import '../l10n.dart';
import '../providers.dart';
import '../schedule_text.dart';
import '../span_drafts.dart';
import '../timeline_model.dart';
import 'calendar_grid_view.dart';
import 'calendar_screen.dart' show CalendarGridItems;
import 'time_page.dart' show openEventTimePage, openTaskTimePage;

/// The span picked on an item's grid (none is ever kept: a tap adds a span).
final itemGridSelectionProvider = StateProvider<GridSelection?>((ref) => null);

/// Which item a grid is about: a task or an event.
class GridItem {
  const GridItem.task(String this.taskId) : eventId = null;
  const GridItem.event(String this.eventId) : taskId = null;
  final String? taskId;
  final String? eventId;

  bool owns(CalendarEntry e) =>
      (taskId != null && e.task?.taskId == taskId) || (eventId != null && e.event?.eventId == eventId);

  /// Whether [e] (one of its times) repeats: the rule's, or a repeating
  /// extra time's.
  static bool repeats(CalendarEntry e) => e.task?.isRepeating ?? e.event?.isRepeating ?? false;
}

/// The Timeline's windows around [anchor], merged; more on either side as
/// the days scroll by.
class ItemRangeGrid extends ConsumerStatefulWidget {
  const ItemRangeGrid({
    super.key,
    required this.item,
    required this.anchor,
    required this.height,
    this.showOthers = false,
    this.hideOwn,
    this.drafts,
    this.onSlot,
    this.movable = false,
  });
  final GridItem item;
  final LocalDate anchor;
  final double height;

  /// Everything else planned, faded (the editor's grid).
  final bool showOthers;

  /// Its own times shown as spans instead (not as blocks).
  final bool Function(CalendarEntry e)? hideOwn;
  final GridDrafts? drafts;
  final void Function(LocalDate day, int minute)? onSlot;

  /// Its times can be dragged to another time (one time of a repeat moves
  /// alone), as on the Calendar.
  final bool movable;

  @override
  ConsumerState<ItemRangeGrid> createState() => _ItemRangeGridState();
}

class _ItemRangeGridState extends ConsumerState<ItemRangeGrid> {
  int _back = 1;
  int _ahead = 2;
  bool _growing = false;

  void _grow({required bool back}) {
    if (_growing || (back ? _back : _ahead) >= timelineMaxWindows) return;
    _growing = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        back ? _back++ : _ahead++;
        _growing = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final today = ref.watch(todayProvider)();
    final first = ref.watch(planningSettingsProvider).valueOrNull?.firstDayOfWeek ?? Weekday.monday;
    final anchor = widget.anchor;
    final windows = [for (var i = -_back; i < _ahead; i++) timelineWindow(anchor, i)];
    final loaded = [
      for (final w in windows)
        if (ref.watch(calendarRangeProvider(w)).valueOrNull case final r?) r,
    ];
    final from = windows.first.from, to = windows.last.to;
    final items = CalendarGridItems(mergeRanges(loaded), from, to, today: today, first: first, selection: itemGridSelectionProvider);
    bool shown(CalendarEntry e) => widget.item.owns(e) ? !(widget.hideOwn?.call(e) ?? false) : widget.showOthers;
    final byDay = {
      for (final MapEntry(:key, :value) in items.byDay.entries) key: [for (final e in value) if (shown(e)) e],
    };
    final days = gridDays(from, to, byDay, skipEmpty: false, anchor: anchor, today: today);
    final theme = Theme.of(context);
    Widget faded(CalendarEntry e, double h) => IgnorePointer(
          child: Container(
            key: ValueKey('busy-${e.key}'),
            padding: const EdgeInsets.fromLTRB(4, 1, 2, 1),
            decoration: BoxDecoration(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(4),
              border: Border(left: BorderSide(color: theme.colorScheme.outline, width: 2)),
            ),
            child: Text(e.title,
                maxLines: h < 30 ? 1 : 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ),
        );
    return SizedBox(
      key: const Key('item-grid'),
      height: widget.height,
      child: TimeGridView(
        key: ValueKey('item-grid-$anchor'),
        days: days,
        byDay: byDay,
        today: today,
        block: (e, h) => widget.item.owns(e) ? items.block(e, h) : faded(e, h),
        allDay: (e) => widget.item.owns(e) ? items.chip(e) : faded(e, 24),
        onSlot: (d, m) => widget.onSlot?.call(d, m),
        onDay: (_) {},
        canDrag: widget.movable ? (e) => widget.item.owns(e) && canDragEntry(e) : null,
        onMove: (e, shift) => rescheduleEntry(context, ref, e, shift),
        selection: itemGridSelectionProvider,
        drafts: widget.drafts,
        endless: EndlessDays(
          before: [for (final d in days.reversed) if (d.isBefore(anchor)) d],
          after: [for (final d in days) if (!d.isBefore(anchor)) d],
          onNearStart: () => _grow(back: true),
          onNearEnd: () => _grow(back: false),
        ),
      ),
    );
  }
}

/// UX24: the editor's grid: [spans] chosen over what else is planned. A tap
/// on a free time adds a span of an hour (the first one is the item's own
/// time); a span's chip above chooses it (its dots then change it) or
/// removes it.
class SpanPicker extends ConsumerStatefulWidget {
  const SpanPicker({
    super.key,
    required this.item,
    required this.spans,
    required this.onChanged,
    this.ownDate,
    this.height = 440,
  });
  final GridItem item;
  final List<TimeSpan> spans;
  final ValueChanged<List<TimeSpan>> onChanged;

  /// The date of its own time as stored: that time of a repeat is the first
  /// span, not a block too.
  final LocalDate? ownDate;
  final double height;

  @override
  ConsumerState<SpanPicker> createState() => _SpanPickerState();
}

class _SpanPickerState extends ConsumerState<SpanPicker> {
  int? _active;
  late final LocalDate _anchor = widget.spans.firstOrNull?.day ?? ref.read(todayProvider)();

  void _set(List<TimeSpan> spans, int? active) {
    setState(() => _active = active);
    widget.onChanged(spans);
  }

  /// Its times that are spans here: one time (its own, or another time that
  /// does not repeat), and its repeat's time on the stored date.
  bool _hidden(CalendarEntry e) {
    if (!GridItem.repeats(e)) return true;
    final isExtra = e.task?.isExtra ?? e.event?.isExtra ?? false;
    final original = e.task?.originalDate ?? e.event?.originalDate;
    return !isExtra && original == widget.ownDate;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final today = ref.watch(todayProvider)();
    final spans = widget.spans;
    final active = _active != null && _active! < spans.length ? _active : null;
    return Column(key: const Key('span-picker'), crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
        child: Text(l.gridSpansHint, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
      ),
      if (spans.isNotEmpty)
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
          child: Wrap(spacing: 6, runSpacing: 4, children: [
            for (var i = 0; i < spans.length; i++)
              () {
                final when = '${formatDate(spans[i].day, today: today)} ${spanTimes(spans[i])}';
                return InputChip(
                  key: ValueKey('span-chip-$i'),
                  label: Text(l.spanLabel(i + 1, when)),
                  selected: active == i,
                  onSelected: (_) => setState(() => _active = active == i ? null : i),
                  onDeleted: () => _set([...spans]..removeAt(i), null),
                  deleteButtonTooltipMessage: l.spanRemove(when),
                );
              }(),
          ]),
        ),
      ItemRangeGrid(
        item: widget.item,
        anchor: _anchor,
        height: widget.height,
        showOthers: true,
        movable: true,
        hideOwn: _hidden,
        onSlot: (d, m) {
          final end = (m + 60).clamp(m + slotMinutes, minutesPerDay);
          final next = withSpan(spans, TimeSpan(d, m, end));
          _set(next, ownSpanOf(spans) == null ? 0 : next.length - 1);
        },
        drafts: GridDrafts(
          spans: spans,
          active: active,
          onTap: (i) => setState(() => _active = i),
          onResize: (i, s, e) => widget.onChanged([...spans]..[i] = spans[i].withTimes(s, e)),
        ),
      ),
    ]);
  }
}

/// UX24 (ADR-0140): on its page, an item's times: a grid (first) or a list
/// of what is planned from today on; a tap on one opens that time's page.
class ItemTimesSection extends ConsumerStatefulWidget {
  const ItemTimesSection({super.key, required this.item, this.height = 420});
  final GridItem item;
  final double height;

  @override
  ConsumerState<ItemTimesSection> createState() => _ItemTimesSectionState();
}

class _ItemTimesSectionState extends ConsumerState<ItemTimesSection> {
  var _list = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final today = ref.watch(todayProvider)();
    return Column(key: const Key('item-times'), crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
        child: Row(children: [
          Expanded(child: Text(l.itemTimes, style: theme.textTheme.titleSmall)),
          SegmentedButton<bool>(
            key: const Key('item-times-view'),
            showSelectedIcon: false,
            segments: [
              ButtonSegment(value: false, label: Text(l.itemTimesGrid), icon: const Icon(Icons.calendar_view_week_outlined)),
              ButtonSegment(value: true, label: Text(l.itemTimesList), icon: const Icon(Icons.view_agenda_outlined)),
            ],
            selected: {_list},
            onSelectionChanged: (s) => setState(() => _list = s.first),
          ),
        ]),
      ),
      if (_list)
        _ItemTimesList(item: widget.item, today: today)
      else
        ItemRangeGrid(item: widget.item, anchor: today, height: widget.height),
    ]);
  }
}

class _ItemTimesList extends ConsumerWidget {
  const _ItemTimesList({required this.item, required this.today});
  final GridItem item;
  final LocalDate today;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final zone = ref.watch(deviceZoneProvider);
    // From today on, the next windows (as the Timeline loads them).
    final windows = [for (var i = 0; i < 4; i++) timelineWindow(today, i)];
    final loaded = [
      for (final w in windows)
        if (ref.watch(calendarRangeProvider(w)).valueOrNull case final r?) r,
    ];
    final range = mergeRanges(loaded);
    final entries = [
      for (final e in range.events) if (item.eventId == e.eventId) CalendarEntry.event(e),
      for (final t in range.tasks)
        if (item.taskId == t.taskId && (t.start != null || t.end != null || t.deadline != null)) CalendarEntry.task(t),
    ]..sort((a, b) {
        final d = a.deviceStart.date.compareTo(b.deviceStart.date);
        return d != 0 ? d : (a.deviceStart.time?.minuteOfDay ?? -1).compareTo(b.deviceStart.time?.minuteOfDay ?? -1);
      });
    if (entries.isEmpty) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: Text(l.itemTimesNone, key: const Key('item-times-none')),
      );
    }
    return Column(children: [
      for (final e in entries)
        ListTile(
          key: ValueKey('item-time-${e.key}'),
          dense: true,
          leading: Icon(e.event != null ? Icons.event_outlined : Icons.schedule),
          title: Text(formatDate(e.deviceStart.date, today: today)),
          subtitle: Text(entryTime(e, deviceZone: zone)),
          onTap: () => e.task != null ? openTaskTimePage(context, e.task!) : openEventTimePage(context, e.event!),
        ),
    ]);
  }
}
