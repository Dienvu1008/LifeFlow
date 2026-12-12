// Mapping between stored schedule rows and the Time Kernel types
// (P02 T3, ADR-0029). Dates are ISO text and times `HH:MM`; a timed point
// stores its zone. Rows are checked on the way in: an export file is
// untrusted (SR-14), so a malformed or invalid schedule is rejected, never
// half-read.
import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:foundation/foundation.dart';
import 'package:time_kernel/time_kernel.dart' as tk;

import 'app_database.dart';

/// Stored schedule rows that cannot be read.
class BadScheduleRow implements Exception {
  const BadScheduleRow(this.why);
  final String why;
  @override
  String toString() => 'BadScheduleRow($why)';
}

String scheduleIdOf(String subjectType, String subjectId) => '$subjectType:$subjectId';
String exceptionIdOf(String subjectType, String subjectId, LocalDate original) =>
    '$subjectType:$subjectId@$original';
String completionIdOf(String taskId, LocalDate original) => 'task:$taskId@$original';

LocalDate? _date(String? s) {
  if (s == null) return null;
  try {
    return LocalDate.parse(s);
  } catch (_) {
    throw BadScheduleRow('bad date "$s"');
  }
}

TimeOfDayValue? _time(String? s) {
  if (s == null) return null;
  try {
    return TimeOfDayValue.parse(s);
  } catch (_) {
    throw BadScheduleRow('bad time "$s"');
  }
}

tk.SchedulePoint? _point(String? date, String? time, String? zone) {
  final d = _date(date);
  if (d == null) {
    if (time != null || zone != null) throw const BadScheduleRow('time without a date');
    return null;
  }
  final t = _time(time);
  if (t == null) {
    if (zone != null) throw const BadScheduleRow('zone without a time');
    return tk.DatePoint(d);
  }
  if (zone == null) throw const BadScheduleRow('time without a zone');
  return tk.TimedPoint(ZonedWallClock(d, t, zone));
}

({String? date, String? time, String? zone}) _fields(tk.SchedulePoint? p) => switch (p) {
      null => (date: null, time: null, zone: null),
      tk.DatePoint(:final date) => (date: '$date', time: null, zone: null),
      tk.TimedPoint(:final wallClock) =>
        (date: '${wallClock.date}', time: '${wallClock.time}', zone: wallClock.zone),
    };

/// The schedule of a row. Throws [BadScheduleRow].
tk.ScheduleSpec specOf(Schedule r) => tk.ScheduleSpec(
      start: _point(r.startDate, r.startTime, r.startZone),
      end: _point(r.endDate, r.endTime, r.endZone),
      deadline: _point(r.deadlineDate, r.deadlineTime, r.deadlineZone),
    );

/// P06c E2 (ADR-0096): the time of an extra time (a start, maybe an end).
/// Throws [BadScheduleRow].
tk.ScheduleSpec specOfExtra(ExtraTime r) => tk.ScheduleSpec(
      start: _point(r.startDate, r.startTime, r.startZone),
      end: _point(r.endDate, r.endTime, r.endZone),
    );

/// P06c E3 (ADR-0097): the id of the tick of one time of a repeating extra time.
String extraCompletionIdOf(String extraId, LocalDate original) => 'extra:$extraId@$original';

/// The repeat rule of a row, or null. Throws [BadScheduleRow].
tk.RecurrenceRule? ruleOf(Schedule r) => _ruleOfColumns(
    r.frequency, r.interval, r.weekdays, r.endKind, r.endDateRule, r.endCount, r.monthEndRule, r.weekStart);

/// P06c E3 (ADR-0097): the repeat rule of an extra time, or null.
tk.RecurrenceRule? ruleOfExtra(ExtraTime r) => _ruleOfColumns(
    r.frequency, r.interval, r.weekdays, r.endKind, r.endDateRule, r.endCount, r.monthEndRule, r.weekStart);

tk.RecurrenceRule? _ruleOfColumns(String? f, int interval, String? w, String? endKind, String? endDateRule,
    int? endCount, String monthEndRule, int weekStartIso) {
  if (f == null) return null;
  final frequency = tk.Frequency.values.where((x) => x.name == f).firstOrNull ??
      (throw BadScheduleRow('bad frequency "$f"'));
  Set<Weekday>? days;
  if (w != null && w.isNotEmpty) {
    try {
      days = {for (final n in w.split(',')) Weekday.fromIso(int.parse(n))};
    } catch (_) {
      throw BadScheduleRow('bad weekdays "$w"');
    }
  }
  final tk.RecurrenceEnd end = switch (endKind) {
    null || 'never' => const tk.EndsNever(),
    'onDate' => tk.EndsOnDate(_date(endDateRule) ?? (throw const BadScheduleRow('end date missing'))),
    'afterCount' => tk.EndsAfterCount(endCount ?? (throw const BadScheduleRow('end count missing'))),
    final other => throw BadScheduleRow('bad end kind "$other"'),
  };
  final monthEnd = tk.MonthEndRule.values.where((x) => x.name == monthEndRule).firstOrNull ??
      (throw BadScheduleRow('bad month-end rule "$monthEndRule"'));
  final Weekday weekStart;
  try {
    weekStart = Weekday.fromIso(weekStartIso);
  } catch (_) {
    throw BadScheduleRow('bad week start $weekStartIso');
  }
  return tk.RecurrenceRule(
    frequency: frequency,
    interval: interval,
    byWeekday: days,
    end: end,
    monthEndRule: monthEnd,
    weekStart: weekStart,
  );
}

/// Reads and fully validates a stored schedule. Throws [BadScheduleRow].
(tk.ScheduleSpec, tk.RecurrenceRule?) readSchedule(Schedule r) {
  final spec = specOf(r);
  if (tk.validateSchedule(spec) case Err(:final error)) {
    throw BadScheduleRow('invalid schedule (${error.name})');
  }
  final rule = ruleOf(r);
  final anchor = (spec.start ?? spec.end ?? spec.deadline)!.date;
  if (rule != null) {
    if (tk.validateRule(rule, anchor) case Err(:final error)) {
      throw BadScheduleRow('invalid repeat (${error.name})');
    }
  }
  if (r.id != scheduleIdOf(r.subjectType, r.subjectId)) {
    throw const BadScheduleRow('schedule id does not match its subject');
  }
  final range = dateRangeOf(spec, rule);
  if (r.firstDate != '${range.first}' || r.lastDate != range.last?.toString()) {
    throw const BadScheduleRow('stored date range does not match the schedule');
  }
  return (spec, rule);
}

/// Reads and fully validates a stored extra time. Throws [BadScheduleRow].
(tk.ScheduleSpec, tk.RecurrenceRule?) readExtra(ExtraTime r) {
  final spec = specOfExtra(r);
  if (spec.start == null) throw const BadScheduleRow('an extra time needs a start');
  if (tk.validateSchedule(spec) case Err(:final error)) {
    throw BadScheduleRow('invalid time (${error.name})');
  }
  final rule = ruleOfExtra(r);
  if (rule != null) {
    if (tk.validateRule(rule, spec.start!.date) case Err(:final error)) {
      throw BadScheduleRow('invalid repeat (${error.name})');
    }
  }
  final range = dateRangeOf(spec, rule);
  if (r.firstDate != '${range.first}' || r.lastDate != range.last?.toString()) {
    throw const BadScheduleRow('stored date range does not match the extra time');
  }
  return (spec, rule);
}

/// First date of the series and its last possible date (null = open-ended),
/// stored for range pre-filtering. Moved occurrences are found through
/// their exception rows, not through this range.
({LocalDate first, LocalDate? last}) dateRangeOf(tk.ScheduleSpec spec, tk.RecurrenceRule? rule) {
  final first = (spec.start ?? spec.end ?? spec.deadline)!.date;
  final lastPoint = (spec.end ?? spec.start ?? spec.deadline)!.date;
  final span = first.daysUntil(lastPoint);
  if (rule == null) return (first: first, last: lastPoint);
  final lastRule = tk.lastRuleDate(spec, rule);
  return (first: first, last: lastRule?.addDays(span));
}

/// The columns of a schedule row for [spec] and [rule]; the caller adds the
/// syncable columns (id, workspace, owner, version, timestamps).
SchedulesCompanion scheduleFields(String subjectType, String subjectId,
    tk.ScheduleSpec spec, tk.RecurrenceRule? rule) {
  final s = _fields(spec.start), e = _fields(spec.end), d = _fields(spec.deadline);
  final range = dateRangeOf(spec, rule);
  final end = rule?.end;
  return SchedulesCompanion(
    id: Value(scheduleIdOf(subjectType, subjectId)),
    subjectType: Value(subjectType),
    subjectId: Value(subjectId),
    startDate: Value(s.date), startTime: Value(s.time), startZone: Value(s.zone),
    endDate: Value(e.date), endTime: Value(e.time), endZone: Value(e.zone),
    deadlineDate: Value(d.date), deadlineTime: Value(d.time), deadlineZone: Value(d.zone),
    firstDate: Value('${range.first}'),
    lastDate: Value(range.last?.toString()),
    frequency: Value(rule?.frequency.name),
    interval: Value(rule?.interval ?? 1),
    weekdays: Value(rule?.byWeekday == null
        ? null
        : ([for (final w in rule!.byWeekday!) w.isoNumber]..sort()).join(',')),
    endKind: Value(switch (end) {
      null => null,
      tk.EndsNever() => 'never',
      tk.EndsOnDate() => 'onDate',
      tk.EndsAfterCount() => 'afterCount',
    }),
    endDateRule: Value(end is tk.EndsOnDate ? '${end.date}' : null),
    endCount: Value(end is tk.EndsAfterCount ? end.count : null),
    monthEndRule: Value((rule?.monthEndRule ?? tk.MonthEndRule.skip).name),
    weekStart: Value((rule?.weekStart ?? Weekday.monday).isoNumber),
  );
}

/// The kernel exception of a stored row. Throws [BadScheduleRow].
tk.OccurrenceException exceptionOf(OccurrenceException r) {
  final original = _date(r.originalDate)!;
  if (r.id != exceptionIdOf(r.subjectType, r.subjectId, original)) {
    throw const BadScheduleRow('exception id does not match its subject and date');
  }
  final tk.ExceptionKind kind = switch (r.kind) {
    'skip' => const tk.SkipOccurrence(),
    'cancel' => const tk.CancelOccurrence(),
    'move' => tk.MoveOccurrence(
        _date(r.moveDate) ?? (throw const BadScheduleRow('move without a date')),
        toTime: _time(r.moveTime),
        minutes: moveMinutesOf(r.patch, timed: r.moveTime != null)),
    'edit' => tk.EditOccurrence(() {
        try {
          return (jsonDecode(r.patch ?? '{}') as Map).cast<String, Object?>();
        } catch (_) {
          throw const BadScheduleRow('bad edit patch');
        }
      }()),
    final other => throw BadScheduleRow('bad exception kind "$other"'),
  };
  return tk.OccurrenceException(original, kind);
}

/// The columns of an exception row; the caller adds the syncable columns.
OccurrenceExceptionsCompanion exceptionFields(
    String subjectType, String subjectId, tk.OccurrenceException e) {
  final k = e.kind;
  return OccurrenceExceptionsCompanion(
    id: Value(exceptionIdOf(subjectType, subjectId, e.originalDate)),
    subjectType: Value(subjectType),
    subjectId: Value(subjectId),
    originalDate: Value('${e.originalDate}'),
    kind: Value(switch (k) {
      tk.SkipOccurrence() => 'skip',
      tk.CancelOccurrence() => 'cancel',
      tk.MoveOccurrence() => 'move',
      tk.EditOccurrence() => 'edit',
    }),
    moveDate: Value(k is tk.MoveOccurrence ? '${k.toDate}' : null),
    moveTime: Value(k is tk.MoveOccurrence ? k.toTime?.toString() : null),
    patch: Value(switch (k) {
      tk.EditOccurrence(:final patch) => jsonEncode(patch),
      // UX17 (ADR-0133): a time's own length, in the move's patch.
      tk.MoveOccurrence(:final minutes?) => jsonEncode({'minutes': minutes}),
      _ => null,
    }),
  );
}

/// UX17 (ADR-0133): the longest a time of a repeat can be made on the grid.
const maxMoveMinutes = 7 * 24 * 60;

/// The own length (minutes) of a move, from its row's patch; null when it
/// keeps the series' length. Throws [BadScheduleRow] on a bad one.
int? moveMinutesOf(String? patch, {required bool timed}) {
  if (patch == null) return null;
  final Object? m;
  try {
    m = (jsonDecode(patch) as Map)['minutes'];
  } catch (_) {
    throw const BadScheduleRow('bad move patch');
  }
  if (m == null) return null;
  if (m is! int || m < 1 || m > maxMoveMinutes || !timed) throw const BadScheduleRow('bad move length');
  return m;
}

/// The schedule columns of [spec]/[rule] as JSON (the field names of
/// [Schedule.toJson]); used as a command payload.
Map<String, Object?> scheduleFieldsJson(
    String subjectType, String subjectId, tk.ScheduleSpec spec, tk.RecurrenceRule? rule) {
  final f = scheduleFields(subjectType, subjectId, spec, rule);
  return {
    'startDate': f.startDate.value, 'startTime': f.startTime.value, 'startZone': f.startZone.value,
    'endDate': f.endDate.value, 'endTime': f.endTime.value, 'endZone': f.endZone.value,
    'deadlineDate': f.deadlineDate.value, 'deadlineTime': f.deadlineTime.value,
    'deadlineZone': f.deadlineZone.value,
    'firstDate': f.firstDate.value, 'lastDate': f.lastDate.value,
    'frequency': f.frequency.value, 'interval': f.interval.value, 'weekdays': f.weekdays.value,
    'endKind': f.endKind.value, 'endDateRule': f.endDateRule.value, 'endCount': f.endCount.value,
    'monthEndRule': f.monthEndRule.value, 'weekStart': f.weekStart.value,
  };
}
