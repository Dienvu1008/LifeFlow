// UX2 (ADR-0109): focus statistics summed up from the counted sessions.
//   periods   today, today and the 6 days before, all time; 14 days, the
//             oldest first, a day without focus at zero
//   tasks     by task, the most focused first; focus without a task is its own
//             row; a task that is no longer there still counts, as "gone"
//   a task    total, average, first and last day, the 10 newest sessions
import 'package:application/application.dart';
import 'package:foundation/foundation.dart';
import 'package:test/test.dart';

final today = LocalDate(2026, 12, 4);
var _n = 0;

FocusEntry e(LocalDate day, int minutes, {String? task, int hour = 9}) {
  final start = Instant(DateTime.utc(day.year, day.month, day.day, hour));
  return FocusEntry(
    sessionId: 's${_n++}',
    taskId: task,
    day: day,
    start: start,
    end: Instant(start.utc.add(Duration(minutes: minutes))),
    focused: Duration(minutes: minutes),
  );
}

void main() {
  test('nothing counted: zeros everywhere, 14 empty days, no task', () {
    final s = FocusStatsView.of(const [], today, const {});
    expect((s.today, s.week, s.all), (const FocusTotal(), const FocusTotal(), const FocusTotal()));
    expect(s.days, hasLength(14));
    expect(s.days.first.day, today.addDays(-13));
    expect(s.days.last.day, today);
    expect(s.days.every((d) => d.total.sessions == 0), isTrue);
    expect(s.byTask, isEmpty);
    expect(const FocusTotal().average, Duration.zero);
  });

  test('today, the last 7 days and all time', () {
    final s = FocusStatsView.of([
      e(today, 25),
      e(today, 50, hour: 14),
      e(today.addDays(-6), 30), // the 7th day back counts in the week
      e(today.addDays(-7), 40), // the 8th does not
      e(today.addDays(-100), 60),
      e(today.addDays(1), 10), // a day after today (another device's clock): all time only
    ], today, const {});
    expect(s.today, const FocusTotal(sessions: 2, focused: Duration(minutes: 75)));
    expect(s.week, const FocusTotal(sessions: 3, focused: Duration(minutes: 105)));
    expect(s.all, const FocusTotal(sessions: 6, focused: Duration(minutes: 215)));
    expect(s.today.average, const Duration(seconds: 37 * 60 + 30));
  });

  test('the 14 days: each day its own total, in order, the 15th day back and after today left out', () {
    final s = FocusStatsView.of([
      e(today, 25),
      e(today, 5),
      e(today.addDays(-13), 20),
      e(today.addDays(-14), 99),
      e(today.addDays(1), 99),
    ], today, const {});
    expect([for (final d in s.days) d.total.focused.inMinutes], [20, for (var i = 0; i < 12; i++) 0, 30]);
    expect(s.days.last.total.sessions, 2);
  });

  test('by task, the most focused first; focus without a task is its own row; a gone task still counts', () {
    final s = FocusStatsView.of([
      e(today, 25, task: 'a'),
      e(today.addDays(-2), 25, task: 'a'),
      e(today, 90, task: 'b'),
      e(today.addDays(-1), 30),
      e(today.addDays(-3), 15, task: 'gone'),
    ], today, const {'a': 'Write the report', 'b': 'Study'});
    expect([for (final t in s.byTask) t.taskId], ['b', 'a', null, 'gone']);
    final a = s.byTask[1];
    expect((a.title, a.gone, a.total.sessions, a.total.focused, a.lastDay), ('Write the report', false, 2, const Duration(minutes: 50), today));
    final none = s.byTask[2];
    expect((none.title, none.gone, none.total.focused), (null, false, const Duration(minutes: 30)));
    final gone = s.byTask[3];
    expect((gone.title, gone.gone, gone.lastDay), (null, true, today.addDays(-3)));
  });

  test('equal times: the most recent first, then by id, so the order is always the same', () {
    final s = FocusStatsView.of([
      e(today.addDays(-5), 20, task: 'x'),
      e(today, 20, task: 'y'),
      e(today.addDays(-5), 20, task: 'w'),
    ], today, const {'x': 'X', 'y': 'Y', 'w': 'W'});
    expect([for (final t in s.byTask) t.taskId], ['y', 'w', 'x']);
  });

  test('a task: total, average, first and last day, the newest sessions first, at most 10', () {
    final entries = [for (var i = 0; i < 12; i++) e(today.addDays(-i), 10 + i, task: 'a')];
    final v = TaskFocusView.of(entries);
    expect(v.total, FocusTotal(sessions: 12, focused: Duration(minutes: [for (var i = 0; i < 12; i++) 10 + i].reduce((x, y) => x + y))));
    expect(v.total.average, const Duration(seconds: 15 * 60 + 30));
    expect((v.firstDay, v.lastDay), (today.addDays(-11), today));
    expect(v.recent, hasLength(10));
    expect(v.recent.first.day, today);
    expect(v.recent.last.day, today.addDays(-9));
    final shuffled = TaskFocusView.of([entries[5], entries[11], entries[0], entries[7]]);
    expect((shuffled.firstDay, shuffled.lastDay), (today.addDays(-11), today), reason: 'whatever the order they come in');
    expect(TaskFocusView.of(const []).total, const FocusTotal());
    expect(TaskFocusView.none.recent, isEmpty);
    expect(TaskFocusView.none.lastDay, isNull);
  });

  test('two sessions of one day on a task: the later one first', () {
    final early = e(today, 10, task: 'a', hour: 8), late = e(today, 10, task: 'a', hour: 16);
    expect(TaskFocusView.of([early, late]).recent.first.sessionId, late.sessionId);
    expect(TaskFocusView.of([late, early]).recent.first.sessionId, late.sessionId);
  });
}
