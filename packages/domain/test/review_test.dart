// P07 T1 (ADR-0107; LF-INV-VOCAB-003): the review schedule is a pure function of
// the log. Worked examples of the SM-2 variant, then property runs: the same
// log always gives the same state, whatever the order it arrived in; merging
// logs is commutative, associative and idempotent; nothing is ever lost.
import 'dart:math';
import 'package:domain/domain.dart';
import 'package:foundation/foundation.dart';
import 'package:test/test.dart';

final start = LocalDate(2026, 12, 1);

ReviewRecord rec(String id, LocalDate d, ReviewResult r) => ReviewRecord(id: id, date: d, result: r);

/// Reviews on the due day each time, with [answers].
ReviewState run(List<ReviewResult> answers, {LocalDate? from}) {
  var s = ReviewState.initial(from ?? start);
  for (final a in answers) {
    s = s.review(a, s.due);
  }
  return s;
}

void main() {
  const good = ReviewResult.good, again = ReviewResult.again, hard = ReviewResult.hard, easy = ReviewResult.easy;

  group('the schedule', () {
    test('a new card is due the day it was saved, with ease 2.500', () {
      final s = ReviewState.initial(start);
      expect((s.due, s.easeMilli, s.intervalDays, s.repetitions, s.lapses, s.reviews), (start, 2500, 0, 0, 0, 0));
      expect(s.lastReviewed, isNull);
      expect(s.isDue(start), isTrue);
      expect(s.isDue(start.addDays(-1)), isFalse);
    });

    test('good, good, good, good: 1, 3, 8 and 20 days, counted from the day of the review', () {
      var s = ReviewState.initial(start);
      s = s.review(good, start);
      expect((s.intervalDays, s.due), (1, LocalDate(2026, 12, 2)));
      s = s.review(good, LocalDate(2026, 12, 2));
      expect((s.intervalDays, s.due), (3, LocalDate(2026, 12, 5)));
      s = s.review(good, LocalDate(2026, 12, 5));
      expect((s.intervalDays, s.due), (8, LocalDate(2026, 12, 13)));
      s = s.review(good, LocalDate(2026, 12, 13));
      expect((s.intervalDays, s.due), (20, LocalDate(2027, 1, 2)));
      expect((s.repetitions, s.reviews, s.easeMilli, s.lastReviewed), (4, 4, 2500, LocalDate(2026, 12, 13)));
    });

    test('a late review counts from the day it was made, not from the old due date', () {
      final s = ReviewState.initial(start).review(good, start.addDays(10));
      expect(s.due, start.addDays(11));
    });

    test('again starts over, costs ease, and is a lapse only for a card that was remembered', () {
      final fresh = ReviewState.initial(start).review(again, start);
      expect((fresh.repetitions, fresh.lapses, fresh.intervalDays, fresh.easeMilli), (0, 0, 1, 2300));
      final learned = run([good, good, good]).review(again, LocalDate(2026, 12, 13));
      expect((learned.repetitions, learned.lapses, learned.intervalDays, learned.easeMilli), (0, 1, 1, 2300));
      expect(learned.reviews, 4);
    });

    test('hard grows slowly and costs ease', () {
      var s = ReviewState.initial(start).review(hard, start);
      expect((s.intervalDays, s.easeMilli, s.repetitions), (1, 2350, 1));
      s = run([good, good, good]).review(hard, LocalDate(2026, 12, 13));
      expect((s.intervalDays, s.easeMilli), (10, 2350), reason: '8 x 1.2 = 9.6, rounded');
    });

    test('easy jumps, and raises ease up to 3.500', () {
      var s = ReviewState.initial(start).review(easy, start);
      expect((s.intervalDays, s.easeMilli), (3, 2650));
      s = s.review(easy, s.due);
      expect((s.intervalDays, s.easeMilli), (6, 2800));
      s = s.review(easy, s.due);
      expect((s.intervalDays, s.easeMilli), (23, 2950), reason: '6 x 2.950 x 1.3');
      for (var i = 0; i < 10; i++) {
        s = s.review(easy, s.due);
      }
      expect(s.easeMilli, 3500);
    });

    test('hard and good always add at least a day, even when the rounding would not', () {
      // again, good, then hard on an interval of one day: 1 x 1.2 rounds to 1
      final s = ReviewState.initial(start).review(again, start).review(good, start.addDays(1));
      expect((s.intervalDays, s.repetitions), (1, 1));
      expect(s.review(hard, s.due).intervalDays, 2);
      // a card that is one day in with two repetitions (possible to build, not to reach): 1 x 1.3 rounds to 1
      final odd = ReviewState(due: start, easeMilli: 1300, intervalDays: 1, repetitions: 2, lapses: 0, reviews: 2);
      expect(odd.review(good, start).intervalDays, 2);
      expect(odd.review(easy, start).intervalDays, 2);
    });
    test('ease never goes under 1.300 and the interval stays within 1 and 3650 days', () {
      var s = ReviewState.initial(start);
      for (var i = 0; i < 20; i++) {
        s = s.review(again, s.due);
      }
      expect(s.easeMilli, 1300);
      var t = ReviewState.initial(start);
      for (var i = 0; i < 60; i++) {
        t = t.review(easy, t.due);
      }
      expect(t.intervalDays, 3650);
    });

    test('with the lowest ease the interval still grows by a day', () {
      var s = run([good, good]);
      for (var i = 0; i < 6; i++) {
        s = s.review(again, s.due).review(good, s.due.addDays(1)).review(good, s.due.addDays(2));
      }
      final before = s.intervalDays;
      final after = s.review(good, s.due);
      expect(after.intervalDays, greaterThan(before));
    });
  });

  group('the log', () {
    test('a card is its log read in order: day, then id', () {
      final log = [
        rec('b', LocalDate(2026, 12, 2), good),
        rec('a', start, good),
        rec('c', LocalDate(2026, 12, 5), good),
      ];
      final s = stateFromLog(start, log);
      expect(s, run([good, good, good]));
      expect(stateFromLog(start, log.reversed), s);
    });

    test('two records of one day are read by id', () {
      final a = rec('a', start, again), b = rec('b', start, good);
      expect(stateFromLog(start, [a, b]), stateFromLog(start, [b, a]));
      expect(stateFromLog(start, [a, b]).repetitions, 1, reason: 'again, then good');
    });

    test('an empty log is a new card', () {
      expect(stateFromLog(start, const []), ReviewState.initial(start));
    });

    test('the same review on two devices is one record', () {
      final r = rec('x', start, good);
      final merged = mergeReviewLogs([r], [r, r]);
      expect(merged, [r]);
      expect(stateFromLog(start, merged).reviews, 1);
    });

    test('the same id with different content keeps the smaller, whichever side it came from', () {
      final early = rec('x', start, again), late = rec('x', start.addDays(1), good);
      expect(mergeReviewLogs([early], [late]), [early]);
      expect(mergeReviewLogs([late], [early]), [early]);
      final sameDay = rec('x', start, easy);
      expect(mergeReviewLogs([early], [sameDay]), [early]);
      expect(mergeReviewLogs([sameDay], [early]), [early]);
    });
  });

  group('property runs', () {
    final rnd = Random(7);
    ReviewResult any() => ReviewResult.values[rnd.nextInt(4)];

    List<ReviewRecord> randomLog(String prefix, int n) =>
        [for (var i = 0; i < n; i++) rec('$prefix$i', start.addDays(rnd.nextInt(90)), any())];

    test('every state has a due date after the review, ease and interval in range, counts that add up', () {
      for (var k = 0; k < 300; k++) {
        var s = ReviewState.initial(start);
        for (var i = 0; i < 1 + rnd.nextInt(60); i++) {
          final on = start.addDays(rnd.nextInt(400));
          final r = any();
          final before = s;
          s = s.review(r, on);
          expect(s.due.isAfter(on), isTrue);
          expect(s.intervalDays, inInclusiveRange(1, maxIntervalDays));
          expect(s.easeMilli, inInclusiveRange(minEaseMilli, maxEaseMilli));
          expect(s.reviews, before.reviews + 1);
          expect(s.lastReviewed, on);
          expect(s.repetitions, r == ReviewResult.again ? 0 : before.repetitions + 1);
          expect(s.lapses, before.lapses + (r == ReviewResult.again && before.repetitions > 0 ? 1 : 0));
        }
      }
    });

    test('the state does not depend on the order the records arrived in', () {
      for (var k = 0; k < 200; k++) {
        final log = randomLog('r', 1 + rnd.nextInt(40));
        final expected = stateFromLog(start, log);
        for (var j = 0; j < 5; j++) {
          expect(stateFromLog(start, (List.of(log)..shuffle(rnd))), expected);
        }
      }
    });

    test('merging logs is commutative, associative and idempotent, and loses nothing', () {
      for (var k = 0; k < 200; k++) {
        final a = randomLog('a', rnd.nextInt(20)), b = randomLog('b', rnd.nextInt(20)), c = randomLog('c', rnd.nextInt(20));
        // some records are the same review seen on both devices
        final shared = [if (a.isNotEmpty) a.first];
        final x = [...a, ...shared], y = [...b, ...shared];
        expect(mergeReviewLogs(x, y), mergeReviewLogs(y, x));
        expect(mergeReviewLogs(mergeReviewLogs(x, y), c), mergeReviewLogs(x, mergeReviewLogs(y, c)));
        expect(mergeReviewLogs(x, x), mergeReviewLogs(x, const []));
        final m = mergeReviewLogs(x, y);
        expect({for (final r in m) r.id}, {for (final r in [...x, ...y]) r.id}, reason: 'no review lost');
        expect(m.length, m.map((r) => r.id).toSet().length);
      }
    });

    test('two devices that reviewed offline agree after they exchange logs, in any order', () {
      for (var k = 0; k < 200; k++) {
        final onA = randomLog('a', rnd.nextInt(15)), onB = randomLog('b', rnd.nextInt(15));
        final seenByA = mergeReviewLogs(onA, onB), seenByB = mergeReviewLogs(onB, onA);
        expect(stateFromLog(start, seenByA), stateFromLog(start, seenByB));
        expect(stateFromLog(start, seenByA).reviews, onA.length + onB.length);
      }
    });

    test('the schedule is a function of dates alone: a time zone cannot move it', () {
      // LocalDate has no time of day and no zone; the same days give the same state.
      final a = stateFromLog(LocalDate(2026, 3, 8), [rec('1', LocalDate(2026, 3, 8), good), rec('2', LocalDate(2026, 3, 9), good)]);
      final b = stateFromLog(LocalDate(2026, 3, 8), [rec('2', LocalDate(2026, 3, 9), good), rec('1', LocalDate(2026, 3, 8), good)]);
      expect(a, b);
      expect(a.due, LocalDate(2026, 3, 12), reason: 'across the spring change of clocks, in days');
    });
  });
}