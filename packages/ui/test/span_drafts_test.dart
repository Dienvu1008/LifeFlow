// UX24 (ADR-0140): spans on the grid to and from an item's times.
import 'package:application/application.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/span_drafts.dart';

const zone = 'Asia/Ho_Chi_Minh';
final d = LocalDate(2026, 11, 12);
SchedulePointInput at(LocalDate d, int h, [int m = 0]) => SchedulePointInput.at(d, TimeOfDayValue(h, m), zone);
ExtraTimeView x(String id, LocalDate day, int from, int to, {bool repeating = false}) => ExtraTimeView(
    id: id,
    subject: ExtraTimeSubject.task,
    subjectId: 't',
    start: at(day, from),
    end: at(day, to),
    repeat: repeating ? const RepeatInput(frequency: RepeatFrequency.weekly) : null);

void main() {
  test('an item\'s own time first, then its extra times by date; repeating and all-day ones are not spans', () {
    final spans = spansOfItem(start: at(d, 9), end: at(d, 10, 30), extras: [
      x('b', d.addDays(2), 14, 15),
      x('a', d.addDays(1), 8, 9),
      x('r', d, 18, 19, repeating: true),
    ]);
    expect(spans, [
      TimeSpan(d, 540, 630),
      TimeSpan(d.addDays(1), 480, 540, extraId: 'a'),
      TimeSpan(d.addDays(2), 840, 900, extraId: 'b'),
    ]);
    expect(spanOf(SchedulePointInput.date(d), null), isNull, reason: 'all day');
    expect(spanOf(at(d, 22), at(d.addDays(1), 1)), isNull, reason: 'over two days');
    expect(spanOf(at(d, 9), null), TimeSpan(d, 540, 600), reason: 'no end: an hour');
  });

  test('a span back to times: midnight is 23:59 (within its day)', () {
    final s = TimeSpan(d, 1380, 1440);
    expect(s.startIn(zone), at(d, 23));
    expect(s.endIn(zone), at(d, 23, 59));
  });

  test('a save: new spans added, moved ones changed, removed ones removed; repeating ones untouched', () {
    final before = [x('a', d, 8, 9), x('b', d, 14, 15), x('c', d, 16, 17), x('r', d, 18, 19, repeating: true)];
    final spans = [
      TimeSpan(d, 540, 600), // the item's own
      TimeSpan(d, 480, 540, extraId: 'a'), // as it was
      TimeSpan(d.addDays(1), 840, 900, extraId: 'b'), // moved a day
      TimeSpan(d, 1200, 1260), // new
    ];
    final plan = planExtraTimes(before, spans, zone);
    expect(plan.remove, ['c']);
    expect(plan.change.keys, ['b']);
    expect(plan.change['b']!.start, at(d.addDays(1), 14));
    expect([for (final a in plan.add) a.start], [at(d, 20)]);
    expect(planExtraTimes(before.take(2).toList(), spansOfItem(start: at(d, 9), end: at(d, 10), extras: before.take(2).toList()), zone).isEmpty,
        isTrue, reason: 'nothing moved, nothing written');
    // An extra time gone meanwhile (removed elsewhere): its span is added again, not changed.
    final gone = planExtraTimes(const [], [TimeSpan(d, 540, 600), TimeSpan(d, 480, 540, extraId: 'a')], zone);
    expect([for (final a in gone.add) a.start], [at(d, 8)]);
    expect(gone.change, isEmpty);
  });

  test('no own time: the first span is another time; a new span becomes its own time', () {
    final extras = [x('a', d, 8, 9)];
    final spans = spansOfItem(extras: extras);
    expect(ownSpanOf(spans), isNull);
    expect(planExtraTimes(extras, spans, zone).isEmpty, isTrue, reason: 'the extra time is not taken for its own');
    final more = withSpan(spans, TimeSpan(d, 600, 660));
    expect(ownSpanOf(more), TimeSpan(d, 600, 660));
    expect(more.last.extraId, 'a');
    expect(withSpan(more, TimeSpan(d, 700, 760)).last, TimeSpan(d, 700, 760), reason: 'with its own time: another time');
    final g = WhenGrid()..extras = extras;
    expect(g.plan(zone).isEmpty, isTrue, reason: 'never shown: nothing written');
    g.enter(null, null);
    g.spans = more;
    expect(g.own(zone).start, at(d, 10));
    expect(g.plan(zone).isEmpty, isTrue);
  });

  test('a resized span is a change', () {
    final plan = planExtraTimes([x('a', d, 8, 9)], [TimeSpan(d, 0, 60), TimeSpan(d, 480, 570, extraId: 'a')], zone);
    expect(plan.change['a']!.end, at(d, 9, 30));
    expect(plan.add, isEmpty);
  });
}
