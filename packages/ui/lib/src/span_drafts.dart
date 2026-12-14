// UX24 (ADR-0140): times chosen on a time grid in an editor. The first span
// is the item's own time (its start and end); each one after it is another
// time (an extra time, P06c). Spans are on the device's clock and within a
// day. Saving turns them back into the item's start and end, and into the
// extra times to add, change and remove. Repeating extra times are never
// spans (they have a rule of their own); they are left as they are.
import 'package:application/application.dart';
import 'package:foundation/foundation.dart';

import 'calendar_grid.dart' show minutesPerDay, slotMinutes;

/// One span on the grid: [start] to [end] minutes of [day]. [extraId]: the
/// extra time it stands for; null for the item's own time or a new one.
class TimeSpan {
  const TimeSpan(this.day, this.start, this.end, {this.extraId});
  final LocalDate day;
  final int start;
  final int end;
  final String? extraId;

  TimeSpan withTimes(int start, int end) => TimeSpan(day, start, end, extraId: extraId);

  SchedulePointInput startIn(String zone) => SchedulePointInput.at(day, _time(start), zone);

  /// The end; midnight is 23:59 (a span stays within its day).
  SchedulePointInput endIn(String zone) => SchedulePointInput.at(day, _time(end >= minutesPerDay ? minutesPerDay - 1 : end), zone);

  @override
  bool operator ==(Object o) => o is TimeSpan && o.day == day && o.start == start && o.end == end && o.extraId == extraId;
  @override
  int get hashCode => Object.hash(day, start, end, extraId);
  @override
  String toString() => 'TimeSpan($day $start-$end${extraId == null ? '' : ' #$extraId'})';
}

TimeOfDayValue _time(int m) => TimeOfDayValue(m ~/ 60, m % 60);

/// How long a span is when the item has a start and no end.
const spanWithoutEnd = 60;

/// The span of [start]..[end] (timed, on one day), or null.
TimeSpan? spanOf(SchedulePointInput? start, SchedulePointInput? end, {String? extraId}) {
  final s = start;
  if (s == null || !s.isTimed) return null;
  final from = s.time!.minuteOfDay;
  final e = end;
  if (e == null) return TimeSpan(s.date, from, (from + spanWithoutEnd).clamp(from + slotMinutes, minutesPerDay), extraId: extraId);
  if (!e.isTimed || e.date != s.date) return null;
  final to = e.time!.minuteOfDay;
  return to <= from ? null : TimeSpan(s.date, from, to, extraId: extraId);
}

/// The spans of an item: its own time first (when it is one span), then its
/// extra times that do not repeat and are one span each, by their start.
List<TimeSpan> spansOfItem({SchedulePointInput? start, SchedulePointInput? end, List<ExtraTimeView> extras = const []}) {
  final own = spanOf(start, end);
  final others = [
    for (final x in extras)
      if (!x.isRepeating)
        if (spanOf(x.start, x.end, extraId: x.id) case final s?) s,
  ]..sort((a, b) {
      final d = a.day.compareTo(b.day);
      return d != 0 ? d : a.start.compareTo(b.start);
    });
  return [if (own != null) own, ...others];
}

/// The item's own time among [spans]: the first, unless it stands for an
/// extra time (the item has none of its own then).
TimeSpan? ownSpanOf(List<TimeSpan> spans) => spans.firstOrNull?.extraId == null ? spans.firstOrNull : null;

/// [spans] with a new span [s]: its own time when it has none (first), else
/// another time (last).
List<TimeSpan> withSpan(List<TimeSpan> spans, TimeSpan s) => ownSpanOf(spans) == null ? [s, ...spans] : [...spans, s];

/// The editor's times on the grid: the spans and the extra times they came
/// from; [used] once the grid was shown (only then are extra times saved).
class WhenGrid {
  List<ExtraTimeView> extras = const [];
  List<TimeSpan> spans = const [];
  bool used = false;

  /// The grid shown: the spans of [start]..[end] and the extra times.
  void enter(SchedulePointInput? start, SchedulePointInput? end) {
    spans = spansOfItem(start: start, end: end, extras: extras);
    used = true;
  }

  /// The item's own start and end as the grid has them (null: none).
  ({SchedulePointInput? start, SchedulePointInput? end}) own(String zone) {
    final s = ownSpanOf(spans);
    return (start: s?.startIn(zone), end: s?.endIn(zone));
  }

  ExtraTimesPlan plan(String zone) => used ? planExtraTimes(extras, spans, zone) : const ExtraTimesPlan();
}

/// The extra times a save writes: [add] new ones, [change] moved ones (by
/// id), [remove] the ones taken off the grid.
class ExtraTimesPlan {
  const ExtraTimesPlan({this.add = const [], this.change = const {}, this.remove = const []});
  final List<ExtraTimeInput> add;
  final Map<String, ExtraTimeInput> change;
  final List<String> remove;
  bool get isEmpty => add.isEmpty && change.isEmpty && remove.isEmpty;
}

/// From the extra times [before] (as stored) to the spans after the first
/// of [spans], in [zone]. Extra times the grid does not show (repeating, or
/// over more than a day) are never touched.
ExtraTimesPlan planExtraTimes(List<ExtraTimeView> before, List<TimeSpan> spans, String zone) {
  final shown = {
    for (final x in before)
      if (!x.isRepeating && spanOf(x.start, x.end, extraId: x.id) != null) x.id: spanOf(x.start, x.end, extraId: x.id)!,
  };
  final after = spans.skip(ownSpanOf(spans) == null ? 0 : 1).toList();
  ExtraTimeInput input(TimeSpan s) => ExtraTimeInput(start: s.startIn(zone), end: s.endIn(zone));
  return ExtraTimesPlan(
    add: [for (final s in after) if (s.extraId == null || !shown.containsKey(s.extraId)) input(s)],
    change: {
      for (final s in after)
        if (s.extraId case final id?)
          if (shown[id] case final old? when old.day != s.day || old.start != s.start || old.end != s.end) id: input(s),
    },
    remove: [for (final id in shown.keys) if (!after.any((s) => s.extraId == id)) id],
  );
}

/// Writes [plan] for the item [subjectId]; the first failure, or null.
Future<CommandFailure?> applyExtraTimes(ExtraTimes extras, ExtraTimeSubject subject, String subjectId, ExtraTimesPlan plan) async {
  for (final id in plan.remove) {
    if (await extras.remove(id) case final CommandFailure f) return f;
  }
  for (final MapEntry(:key, :value) in plan.change.entries) {
    if (await extras.change(key, value) case final CommandFailure f) return f;
  }
  for (final x in plan.add) {
    if (await extras.add(subject, subjectId, x) case final CommandFailure f) return f;
  }
  return null;
}
