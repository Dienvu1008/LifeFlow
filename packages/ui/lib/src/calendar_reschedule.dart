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

import 'calendar_grid.dart' show minutesPerDay;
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
EventInput shiftEvent(EventInput x, Shift s) => EventInput(
      title: x.title,
      start: shiftPoint(x.start, s),
      end: _shift(x.end, s),
      location: x.location,
      calendarId: x.calendarId,
      repeat: x.repeat,
      listId: x.listId,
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
