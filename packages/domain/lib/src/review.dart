// P07 T1 (ADR-0107; vocabulary-learning.md §3, LF-INV-VOCAB-003): the review
// schedule, a pure function of the review log and the dates. No clock, no
// randomness, no floating point: ease is held in thousandths and every step is
// integer arithmetic, so every device and every platform gets the same dates.
//
// The scheduler is a documented SM-2 variant:
//
//   new card     due the day it was saved; ease 2.500; no repetitions
//   again        repetitions 0, a lapse if it had any, ease -0.200 (at least 1.300),
//                due the next day
//   hard         ease -0.150, interval ×1.2 (at least a day more), repetitions +1
//   good         the first time 1 day, the second 3 days, then interval × ease
//                (at least a day more), repetitions +1
//   easy         ease +0.150 (at most 3.500), the first time 3 days, the second
//                6, then interval × ease × 1.3 (with ease at least 1.450 this is
//                always more than a day more), repetitions +1
//   always       the interval is 1…3650 days; it counts from the day of the
//                review, not from the old due date
import 'package:foundation/foundation.dart';

/// How well the person remembered.
enum ReviewResult { again, hard, good, easy }

const initialEaseMilli = 2500;
const minEaseMilli = 1300;
const maxEaseMilli = 3500;
const maxIntervalDays = 3650;

int _scale(int days, int milli) => (days * milli + 500) ~/ 1000;

/// A review that happened: an id (the operation's, so the same review is one
/// record on every device), the day and the answer.
class ReviewRecord {
  const ReviewRecord({required this.id, required this.date, required this.result});

  final String id;
  final LocalDate date;
  final ReviewResult result;

  @override
  bool operator ==(Object other) =>
      other is ReviewRecord && other.id == id && other.date == date && other.result == result;

  @override
  int get hashCode => Object.hash(id, date, result);

  @override
  String toString() => '$id $date ${result.name}';
}

/// Where a card stands: derived from its log, never edited by hand.
class ReviewState {
  const ReviewState({
    required this.due,
    required this.easeMilli,
    required this.intervalDays,
    required this.repetitions,
    required this.lapses,
    required this.reviews,
    this.lastReviewed,
  });

  /// A card saved on [addedOn]: due that day.
  factory ReviewState.initial(LocalDate addedOn) => ReviewState(
        due: addedOn,
        easeMilli: initialEaseMilli,
        intervalDays: 0,
        repetitions: 0,
        lapses: 0,
        reviews: 0,
      );

  final LocalDate due;
  final int easeMilli;
  final int intervalDays;

  /// Answers in a row that were not "again".
  final int repetitions;

  /// Times "again" was answered to a card that had been remembered.
  final int lapses;

  /// All the reviews ever made of the card.
  final int reviews;
  final LocalDate? lastReviewed;

  /// Whether the card is to be reviewed on [today].
  bool isDue(LocalDate today) => !due.isAfter(today);

  /// The state after the answer [result] given on [on].
  ReviewState review(ReviewResult result, LocalDate on) {
    var ease = easeMilli;
    var reps = repetitions;
    var lapse = lapses;
    int days;
    switch (result) {
      case ReviewResult.again:
        if (reps > 0) lapse++;
        reps = 0;
        ease = _max(minEaseMilli, ease - 200);
        days = 1;
      case ReviewResult.hard:
        ease = _max(minEaseMilli, ease - 150);
        days = reps == 0 ? 1 : _max(intervalDays + 1, _scale(intervalDays, 1200));
        reps++;
      case ReviewResult.good:
        days = reps == 0
            ? 1
            : reps == 1
                ? 3
                : _max(intervalDays + 1, _scale(intervalDays, ease));
        reps++;
      case ReviewResult.easy:
        ease = _min(maxEaseMilli, ease + 150);
        days = reps == 0
            ? 3
            : reps == 1
                ? 6
                : _scale(intervalDays, ease * 13 ~/ 10);
        reps++;
    }
    days = days.clamp(1, maxIntervalDays);
    return ReviewState(
      due: on.addDays(days),
      easeMilli: ease,
      intervalDays: days,
      repetitions: reps,
      lapses: lapse,
      reviews: reviews + 1,
      lastReviewed: on,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is ReviewState &&
      other.due == due &&
      other.easeMilli == easeMilli &&
      other.intervalDays == intervalDays &&
      other.repetitions == repetitions &&
      other.lapses == lapses &&
      other.reviews == reviews &&
      other.lastReviewed == lastReviewed;

  @override
  int get hashCode => Object.hash(due, easeMilli, intervalDays, repetitions, lapses, reviews, lastReviewed);

  @override
  String toString() => 'due $due, ease $easeMilli, $intervalDays d, $repetitions in a row, $lapses lapses, $reviews reviews';
}

int _max(int a, int b) => a > b ? a : b;
int _min(int a, int b) => a < b ? a : b;

/// The order the log is read in: by day, then by id. The same on every device.
int compareRecords(ReviewRecord a, ReviewRecord b) {
  final byDay = a.date.compareTo(b.date);
  return byDay != 0 ? byDay : a.id.compareTo(b.id);
}

/// The card's state after every record of [log], read in order, from a card
/// saved on [addedOn]. A record dated before [addedOn] is still read (the clock
/// of another device may differ); the order is the log's, not the arrival's.
ReviewState stateFromLog(LocalDate addedOn, Iterable<ReviewRecord> log) {
  final ordered = mergeReviewLogs(log, const []);
  var state = ReviewState.initial(addedOn);
  for (final r in ordered) {
    state = state.review(r.result, r.date);
  }
  return state;
}

/// The union of two logs: one record per id, in the log's order. Merging is
/// commutative, associative and idempotent, so devices that reviewed offline
/// agree after a sync, and no review is ever lost (the sync rule "never regress
/// a learned item"). If the same id came with different content, the smaller
/// (day, answer) is kept, so that the choice does not depend on the order.
List<ReviewRecord> mergeReviewLogs(Iterable<ReviewRecord> a, Iterable<ReviewRecord> b) {
  final byId = <String, ReviewRecord>{};
  for (final r in [...a, ...b]) {
    final seen = byId[r.id];
    if (seen == null) {
      byId[r.id] = r;
      continue;
    }
    final order = r.date.compareTo(seen.date);
    if (order < 0 || (order == 0 && r.result.index < seen.result.index)) byId[r.id] = r;
  }
  return byId.values.toList()..sort(compareRecords);
}