// P02 T6b: what the calendar views show where. Plain functions over the
// calendar range (no widgets), so they are easy to test.
import 'package:intl/intl.dart' show DateFormat;
import 'package:application/application.dart';
import 'package:foundation/foundation.dart';

import 'schedule_text.dart';

/// P03 UX U5: a year view too (U-D6).
enum CalendarMode { day, week, month, year }

/// The first day of the week containing [d], with weeks starting on [first]
/// (owner decision D3).
LocalDate weekStartOf(LocalDate d, Weekday first) => d.addDays(-((d.weekday.index - first.index + 7) % 7));

/// The dates a view shows: one day, one week, or the six weeks of a month
/// grid (always 42 days, so the grid never changes height).
({LocalDate from, LocalDate to}) rangeOf(CalendarMode mode, LocalDate anchor, Weekday first) {
  switch (mode) {
    case CalendarMode.day:
      return (from: anchor, to: anchor);
    case CalendarMode.week:
      final s = weekStartOf(anchor, first);
      return (from: s, to: s.addDays(6));
    case CalendarMode.month:
      final s = weekStartOf(LocalDate(anchor.year, anchor.month, 1), first);
      return (from: s, to: s.addDays(41));
    case CalendarMode.year:
      return (from: LocalDate(anchor.year, 1, 1), to: LocalDate(anchor.year, 12, 31));
  }
}

/// The anchor one period earlier ([by] = -1) or later (+1).
LocalDate stepAnchor(CalendarMode mode, LocalDate anchor, int by) => switch (mode) {
      CalendarMode.day => anchor.addDays(by),
      CalendarMode.week => anchor.addDays(7 * by),
      CalendarMode.month => LocalDate(anchor.year, anchor.month, 1).addMonthsClamped(by),
      CalendarMode.year => LocalDate(anchor.year + by, 1, 1),
    };

String _fmt(String pattern, LocalDate d) => DateFormat(pattern).format(DateTime(d.year, d.month, d.day));

/// What the app bar says about the period shown, the date first (UX1): "Fri 04
/// Dec", "30 Nov – 06 Dec", "December", "2026". The year is added only when it
/// is not the year of [today]: "Fri 04 Dec 2027". A week across the new year
/// names both years. Names follow the language of the app.
String periodTitle(CalendarMode mode, LocalDate anchor, Weekday first, {required LocalDate today}) {
  final other = anchor.year != today.year;
  switch (mode) {
    case CalendarMode.day:
      return _fmt(other ? 'EEE dd MMM y' : 'EEE dd MMM', anchor);
    case CalendarMode.week:
      final r = rangeOf(mode, anchor, first);
      final a = r.from, b = r.to;
      if (a.year != b.year) return '${_fmt('dd MMM y', a)} – ${_fmt('dd MMM y', b)}';
      final year = a.year == today.year ? '' : ' ${a.year}';
      if (a.month != b.month) return '${_fmt('dd MMM', a)} – ${_fmt('dd MMM', b)}$year';
      return '${_fmt('dd', a)} – ${_fmt('dd MMM', b)}$year';
    case CalendarMode.month:
      return _fmt(other ? 'MMMM y' : 'MMMM', anchor);
    case CalendarMode.year:
      return '${anchor.year}';
  }
}/// One thing on a calendar day: an event occurrence or a task occurrence
/// (D6: a task stays a task, shown with its own row and actions).
class CalendarEntry {
  CalendarEntry.event(EventItem this.event)
      : task = null,
        pin = null,
        key = eventOccurrenceKey(event.eventId, event.originalDate, extraId: event.extraId),
        title = event.title,
        start = event.start,
        end = event.end;

  CalendarEntry.task(AgendaItem this.task)
      : event = null,
        pin = null,
        key = taskOccurrenceKey(task.taskId, task.originalDate, extraId: task.extraId),
        title = task.title,
        start = task.start ?? task.end ?? task.deadline!,
        end = task.start == null ? null : task.end;

  /// UX25 (ADR-0141): a document pinned to a time.
  CalendarEntry.pin(DocumentPinItem this.pin)
      : event = null,
        task = null,
        key = pinKeyOf(pin.pinId),
        title = pin.title,
        start = pin.start,
        end = pin.end;

  final EventItem? event;
  final AgendaItem? task;
  final DocumentPinItem? pin;

  /// The same key as in [ConflictView].
  final String key;
  final String title;
  final SchedulePointInput start;
  final SchedulePointInput? end;

  bool get isAllDay => !start.isTimed;
  bool get isCancelled => event?.isCancelled ?? false;

  /// The start and end on the DEVICE's wall clock (resolved by the Time
  /// Kernel); without them (a fake, or an old row), the item's own.
  SchedulePointInput get deviceStart => event?.deviceStart ?? task?.deviceStart ?? pin?.deviceStart ?? start;
  SchedulePointInput? get deviceEnd => (event?.deviceStart ?? task?.deviceStart ?? pin?.deviceStart) != null
      ? (event?.deviceEnd ?? task?.deviceEnd ?? pin?.deviceEnd)
      : end;

  /// The last day it is on: an end at midnight belongs to the day before.
  LocalDate get lastDay {
    final e = end;
    if (e == null || !e.date.isAfter(start.date)) return start.date;
    if (e.isTimed && e.time!.minuteOfDay == 0) return e.date.addDays(-1);
    return e.date;
  }
}

/// Entries per day of [from]..[to]; an item spanning days is on each of
/// them. Per day: all-day first, then by start time, then title.
Map<LocalDate, List<CalendarEntry>> entriesByDay(CalendarRange range, LocalDate from, LocalDate to) {
  final out = <LocalDate, List<CalendarEntry>>{};
  void add(CalendarEntry e) {
    var d = e.start.date.isBefore(from) ? from : e.start.date;
    final last = e.lastDay.isAfter(to) ? to : e.lastDay;
    for (; !d.isAfter(last); d = d.addDays(1)) {
      out.putIfAbsent(d, () => []).add(e);
    }
  }

  for (final e in range.events) {
    add(CalendarEntry.event(e));
  }
  for (final t in range.tasks) {
    if (t.start == null && t.end == null && t.deadline == null) continue;
    add(CalendarEntry.task(t));
  }
  for (final p in range.pins) {
    add(CalendarEntry.pin(p));
  }
  for (final list in out.values) {
    list.sort((a, b) {
      if (a.isAllDay != b.isAllDay) return a.isAllDay ? -1 : 1;
      final m = (a.start.time?.minuteOfDay ?? -1).compareTo(b.start.time?.minuteOfDay ?? -1);
      if (m != 0) return m;
      final t = a.title.compareTo(b.title);
      return t != 0 ? t : a.key.compareTo(b.key);
    });
  }
  return out;
}

/// UX25 (ADR-0141): the key of a pin's entry.
String pinKeyOf(String pinId) => 'pin:$pinId';

/// For each entry key, the titles of the entries it overlaps (D7).
Map<String, List<String>> conflictTitles(CalendarRange range) {
  final titles = <String, String>{
    for (final e in range.events) eventOccurrenceKey(e.eventId, e.originalDate, extraId: e.extraId): e.title,
    for (final t in range.tasks) taskOccurrenceKey(t.taskId, t.originalDate, extraId: t.extraId): t.title,
  };
  final out = <String, List<String>>{};
  for (final c in range.conflicts) {
    out.putIfAbsent(c.first, () => []).add(titles[c.second] ?? '?');
    out.putIfAbsent(c.second, () => []).add(titles[c.first] ?? '?');
  }
  return out;
}

/// "09:00–10:30", "All day", "From 22:00" (spans days), on the device's
/// clock. UX12 (ADR-0128): no zone; [withZone] (a time's sheet): the item's
/// own time too when its zone shows another.
String entryTime(CalendarEntry e, {required String deviceZone, bool withZone = false}) {
  final s = e.deviceStart, end = e.deviceEnd;
  if (!s.isTimed) return 'All day';
  final from = deviceTimeText(e.start, s, withZone: withZone);
  if (end == null || !end.isTimed) return from;
  if (end.date == s.date) return '$from–${end.time}';
  return 'From $from';
}
