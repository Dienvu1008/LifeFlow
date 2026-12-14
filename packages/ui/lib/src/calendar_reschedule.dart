// P06d: dragging a block of the day or week grid to another time or day
// (the owner's request). The drop is a move on the device's wall clock: how
// many days and minutes the block moved. Every point of the item (its start,
// end and deadline, each in its own zone) moves by the same wall-clock shift,
// so its length, its zone and a date-only deadline stay what they were.
//
//   one time, no repeat   the schedule (task) or the event is rewritten
//   one time of a repeat  that time is moved (task and event), as "Move this time"
//   an extra time         the same, on the extra time (one that repeats: one time of it)
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foundation/foundation.dart';

import 'calendar_grid.dart' show minDrawnMinutes, minutesPerDay;
import 'calendar_layout.dart';
import 'providers.dart';
import 'task_actions.dart' show reportResult;

/// A move on the wall clock: [days] whole days (for a date-only point) and
/// [minutes] in all (for a timed one; it includes the days).
class Shift {
  const Shift({required this.days, required this.minutes});
  final int days;
  final int minutes;
  bool get isNone => minutes == 0;
  @override
  bool operator ==(Object o) => o is Shift && o.days == days && o.minutes == minutes;
  @override
  int get hashCode => Object.hash(days, minutes);
  @override
  String toString() => 'Shift($days d, $minutes min)';
}

/// The move from minute [fromMinute] of [fromDay] to minute [toMinute] of [toDay].
Shift shiftOf({required LocalDate fromDay, required int fromMinute, required LocalDate toDay, required int toMinute}) {
  final days = fromDay.daysUntil(toDay);
  return Shift(days: days, minutes: days * minutesPerDay + (toMinute - fromMinute));
}

int _floorDiv(int a, int b) => (a / b).floor();

/// [p] moved by [s]: a timed point by the minutes, a date-only one by the days.
SchedulePointInput shiftPoint(SchedulePointInput p, Shift s) {
  final t = p.time;
  if (t == null) return SchedulePointInput.date(p.date.addDays(s.days));
  final total = t.minuteOfDay + s.minutes;
  final days = _floorDiv(total, minutesPerDay);
  final minute = total - days * minutesPerDay;
  return SchedulePointInput.at(p.date.addDays(days), TimeOfDayValue(minute ~/ 60, minute % 60), p.zone!);
}

SchedulePointInput? _shift(SchedulePointInput? p, Shift s) => p == null ? null : shiftPoint(p, s);

/// A schedule moved by [s] (its repeat is kept as it is).
TaskScheduleInput shiftSchedule(TaskScheduleInput x, Shift s) => TaskScheduleInput(
      start: _shift(x.start, s),
      end: _shift(x.end, s),
      deadline: _shift(x.deadline, s),
      repeat: x.repeat,
    );

/// An event moved by [s].
EventInput shiftEvent(EventInput x, Shift s) => eventAt(x, shiftPoint(x.start, s), _shift(x.end, s));

/// [x] with another [start] and [end]; the rest as it was. UX17 (ADR-0133):
/// its place, notes, links and files too (a move used to leave them out).
EventInput eventAt(EventInput x, SchedulePointInput start, SchedulePointInput? end) => EventInput(
      title: x.title,
      start: start,
      end: end,
      location: x.location,
      calendarId: x.calendarId,
      repeat: x.repeat,
      listId: x.listId,
      place: x.place,
      links: x.links,
      files: x.files,
      notes: x.notes,
    );

/// Whether [e] can be dragged: a timed block of something that is not done
/// or cancelled, and, for a task, one with a start (a time of a repeat moves
/// by its start).
bool canDragEntry(CalendarEntry e) {
  if (e.isAllDay || e.isCancelled) return false;
  final t = e.task;
  if (t != null) {
    if (t.isDone) return false;
    if (t.isRepeating && t.start == null) return false;
  }
  return true;
}

/// Moves [e] by [shift] and reports the result. [shift] is not zero.
Future<void> rescheduleEntry(BuildContext context, WidgetRef ref, CalendarEntry e, Shift shift) async {
  if (shift.isNone) return;
  // UX25 (ADR-0141): a pinned document moves its pin.
  if (e.pin case final p?) {
    return _report(context, ref.read(documentServiceProvider).movePin(p.documentId, p.pinId, shiftPoint(p.start, shift), shiftPoint(p.end, shift)));
  }
  final t = e.task;
  final ev = e.event;
  final extras = ref.read(extraTimesProvider);
  if (t != null) {
    if (t.isExtra && t.isRepeating) {
      final to = shiftPoint(t.start!, shift);
      return _report(context, extras.changeTaskOccurrence(t.extraId!, t.originalDate, MoveThisOccurrence(to.date, toTime: to.time)));
    }
    if (t.isExtra) {
      final x = (await extras.of(ExtraTimeSubject.task, t.taskId)).where((x) => x.id == t.extraId).firstOrNull;
      if (x == null || !context.mounted) return;
      return _report(context, extras.change(x.id, ExtraTimeInput(start: shiftPoint(x.start, shift), end: _shift(x.end, shift))));
    }
    final scheduling = ref.read(taskSchedulingProvider);
    if (t.isRepeating) {
      final to = shiftPoint(t.start!, shift);
      return _report(context, scheduling.changeOccurrence(t.taskId, t.originalDate, MoveThisOccurrence(to.date, toTime: to.time)));
    }
    final old = await scheduling.scheduleOf(t.taskId);
    if (old == null || !context.mounted) return;
    return _report(context, scheduling.setSchedule(t.taskId, shiftSchedule(old, shift)));
  }
  if (ev == null) return;
  final events = ref.read(eventServiceProvider);
  if (ev.isExtra && ev.isRepeating) {
    final to = shiftPoint(ev.start, shift);
    return _report(context, extras.changeEventOccurrence(ev.extraId!, ev.originalDate, MoveEventOccurrence(to.date, toTime: to.time)));
  }
  if (ev.isExtra) {
    final x = (await extras.of(ExtraTimeSubject.event, ev.eventId)).where((x) => x.id == ev.extraId).firstOrNull;
    if (x == null || !context.mounted) return;
    return _report(context, extras.change(x.id, ExtraTimeInput(start: shiftPoint(x.start, shift), end: _shift(x.end, shift))));
  }
  if (ev.isRepeating) {
    final to = shiftPoint(ev.start, shift);
    return _report(context, events.changeOccurrence(ev.eventId, ev.originalDate, MoveEventOccurrence(to.date, toTime: to.time)));
  }
  final details = await events.details(ev.eventId);
  if (details == null || !context.mounted) return;
  return _report(context, events.update(ev.eventId, shiftEvent(details.input, shift)));
}

Future<void> _report(BuildContext context, Future<CommandResult> pending) async {
  await reportResult(context, pending);
}

/// UX17 (ADR-0133): [e] from minute [from] to minute [to] of its day on the
/// grid (its top or bottom edge dragged). The start and the end move each by
/// their own wall-clock shift. One time of a repeat (or of an extra time that
/// repeats) is changed for that time only: its own start and length.
Future<void> retimeEntry(BuildContext context, WidgetRef ref, CalendarEntry e, {required int from, required int to}) async {
  final oldFrom = e.deviceStart.time?.minuteOfDay;
  if (oldFrom == null || to <= from) return;
  final oldEnd = e.deviceEnd;
  final oldTo = oldEnd == null || oldEnd.date != e.deviceStart.date ? oldFrom + slotLength(e) : oldEnd.time!.minuteOfDay;
  final startShift = Shift(days: 0, minutes: from - oldFrom);
  final endShift = Shift(days: 0, minutes: to - oldTo);
  if (startShift.isNone && endShift.isNone) return;
  final minutes = to - from;
  SchedulePointInput endOf(SchedulePointInput start, SchedulePointInput? end) =>
      end == null || !end.isTimed ? shiftPoint(start, Shift(days: 0, minutes: minutes)) : shiftPoint(end, endShift);
  if (e.pin case final p?) {
    final s = shiftPoint(p.start, startShift);
    return _report(context, ref.read(documentServiceProvider).movePin(p.documentId, p.pinId, s, endOf(s, p.end)));
  }
  final t = e.task;
  final ev = e.event;
  final extras = ref.read(extraTimesProvider);
  if (t != null) {
    final start = shiftPoint(t.start!, startShift);
    if (t.isExtra && t.isRepeating) {
      return _report(context,
          extras.changeTaskOccurrence(t.extraId!, t.originalDate, MoveThisOccurrence(start.date, toTime: start.time, minutes: minutes)));
    }
    if (t.isExtra) {
      final x = (await extras.of(ExtraTimeSubject.task, t.taskId)).where((x) => x.id == t.extraId).firstOrNull;
      if (x == null || !context.mounted) return;
      final s = shiftPoint(x.start, startShift);
      return _report(context, extras.change(x.id, ExtraTimeInput(start: s, end: endOf(s, x.end))));
    }
    final scheduling = ref.read(taskSchedulingProvider);
    if (t.isRepeating) {
      return _report(context,
          scheduling.changeOccurrence(t.taskId, t.originalDate, MoveThisOccurrence(start.date, toTime: start.time, minutes: minutes)));
    }
    final old = await scheduling.scheduleOf(t.taskId);
    if (old == null || old.start == null || !context.mounted) return;
    final s = shiftPoint(old.start!, startShift);
    return _report(context,
        scheduling.setSchedule(t.taskId, TaskScheduleInput(start: s, end: endOf(s, old.end), deadline: old.deadline, repeat: old.repeat)));
  }
  if (ev == null) return;
  final events = ref.read(eventServiceProvider);
  final start = shiftPoint(ev.start, startShift);
  if (ev.isExtra && ev.isRepeating) {
    return _report(context,
        extras.changeEventOccurrence(ev.extraId!, ev.originalDate, MoveEventOccurrence(start.date, toTime: start.time, minutes: minutes)));
  }
  if (ev.isExtra) {
    final x = (await extras.of(ExtraTimeSubject.event, ev.eventId)).where((x) => x.id == ev.extraId).firstOrNull;
    if (x == null || !context.mounted) return;
    final s = shiftPoint(x.start, startShift);
    return _report(context, extras.change(x.id, ExtraTimeInput(start: s, end: endOf(s, x.end))));
  }
  if (ev.isRepeating) {
    return _report(context,
        events.changeOccurrence(ev.eventId, ev.originalDate, MoveEventOccurrence(start.date, toTime: start.time, minutes: minutes)));
  }
  final details = await events.details(ev.eventId);
  if (details == null || !context.mounted) return;
  final s = shiftPoint(details.input.start, startShift);
  return _report(context, events.update(ev.eventId, eventAt(details.input, s, endOf(s, details.input.end))));
}

/// The length a block without an end is drawn with (minutes).
int slotLength(CalendarEntry e) => minDrawnMinutes;

/// UX17: whether [e]'s edges can be dragged: it can be moved, and it starts
/// and ends on one day (on the device's clock).
bool canRetimeEntry(CalendarEntry e) {
  if (!canDragEntry(e)) return false;
  final end = e.deviceEnd;
  return end == null || end.date == e.deviceStart.date;
}