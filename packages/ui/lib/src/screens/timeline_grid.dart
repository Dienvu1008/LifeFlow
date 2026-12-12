// UX18 (ADR-0134): the Timeline as a time grid ("Lưới thời gian"): the days
// side by side without end, the hours down the left, about three days across
// at first and the whole day in the height. It loads the Timeline's windows
// as the days scroll by; its items, the span chosen and the + behave as on
// the Calendar's week (UX17), with a span of its own.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foundation/foundation.dart';
import 'package:go_router/go_router.dart';

import '../calendar_layout.dart';
import '../calendar_reschedule.dart';
import '../providers.dart';
import '../timeline_model.dart';
import 'calendar_grid_view.dart';
import 'calendar_screen.dart';
import 'timeline_view.dart';

class TimelineGridView extends ConsumerStatefulWidget {
  const TimelineGridView({super.key});

  @override
  ConsumerState<TimelineGridView> createState() => _TimelineGridViewState();
}

class _TimelineGridViewState extends ConsumerState<TimelineGridView> {
  LocalDate? _anchor;
  int? _jump;
  bool? _skip;
  int _back = 1;
  int _ahead = 2;
  bool _growing = false;

  /// A new anchor (a jump, Today, a day of the month calendar) or another
  /// way of showing the days starts afresh there, without a span chosen.
  void _reset(LocalDate anchor, int jump, bool skip) {
    final first = _anchor == null;
    _anchor = anchor;
    _jump = jump;
    _skip = skip;
    _back = 1;
    _ahead = 2;
    if (!first) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) clearGridSelection(ref, timelineSelectionProvider);
      });
    }
  }

  /// Near an end: one more window there (one at a time).
  void _grow({required bool back}) {
    if (_growing || (back ? _back : _ahead) >= timelineMaxWindows) return;
    _growing = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        if (back) {
          _back++;
        } else {
          _ahead++;
        }
        _growing = false;
      });
    });
  }

  /// The app bar's month and its Today follow the days in view.
  void _shown(LocalDate first, LocalDate last) {
    final today = ref.read(todayProvider)();
    final m = (year: first.year, month: first.month);
    if (ref.read(timelineMonthProvider) != m) ref.read(timelineMonthProvider.notifier).state = m;
    final seen = !today.isBefore(first) && !today.isAfter(last);
    if (ref.read(timelineTodayInViewProvider) != seen) ref.read(timelineTodayInViewProvider.notifier).state = seen;
  }

  /// A day's date: that day in the Calendar.
  void _openDay(LocalDate d) {
    ref.read(calendarPositionProvider.notifier).state = (mode: CalendarMode.day, anchor: d);
    context.go('/calendar');
  }

  @override
  Widget build(BuildContext context) {
    final today = ref.watch(todayProvider)();
    final anchor = ref.watch(timelineAnchorProvider) ?? today;
    final jump = ref.watch(timelineJumpProvider);
    final skip = ref.watch(timelineSkipEmptyDaysProvider);
    if (anchor != _anchor || jump != _jump || skip != _skip) _reset(anchor, jump, skip);
    final first = ref.watch(planningSettingsProvider).valueOrNull?.firstDayOfWeek ?? Weekday.monday;
    final windows = [for (var i = -_back; i < _ahead; i++) timelineWindow(anchor, i)];
    final loaded = [
      for (final w in windows)
        if (ref.watch(calendarRangeProvider(w)).valueOrNull case final r?) r,
    ];
    final from = windows.first.from, to = windows.last.to;
    final items = CalendarGridItems(mergeRanges(loaded), from, to,
        today: today, first: first, selection: timelineSelectionProvider);
    final days = gridDays(from, to, items.byDay, skipEmpty: skip, anchor: anchor, today: today);
    final before = [for (final d in days.reversed) if (d.isBefore(anchor)) d];
    final after = [for (final d in days) if (!d.isBefore(anchor)) d];
    return TimeGridView(
      key: ValueKey('timeline-grid-$anchor-$jump-$skip'),
      days: days,
      byDay: items.byDay,
      today: today,
      block: items.block,
      allDay: items.chip,
      onSlot: (d, m) => chooseGridSlot(ref, timelineSelectionProvider, d, m),
      onDay: _openDay,
      canDrag: canDragEntry,
      onMove: (e, shift) => rescheduleEntry(context, ref, e, shift),
      canRetime: canRetimeEntry,
      onRetime: (e, from, to) => retimeEntry(context, ref, e, from: from, to: to),
      selection: timelineSelectionProvider,
      endless: EndlessDays(
        before: before,
        after: after,
        onNearStart: () => _grow(back: true),
        onNearEnd: () => _grow(back: false),
        onShown: _shown,
      ),
    );
  }
}
