// P03 T3 (ADR-0038): focus sessions as the UI and the app see them
// (execution-measurement.md §3, owner decisions D1–D5). The read model uses
// `foundation` types only (FF-ARCH-04); the derived times come from the
// domain rules, never from a widget (AP-12).
import 'package:domain/domain.dart' as d;
import 'package:foundation/foundation.dart';

import 'command.dart';

enum FocusSessionMode { pomodoro, stopwatch }

enum FocusSessionStatus { running, paused, ended, cancelled, unrecoverable }

/// The default pomodoro interval (D3).
const defaultPomodoroInterval = d.defaultPomodoro;

/// The longest pomodoro interval accepted.
const maxPomodoroInterval = d.maxPomodoro;

/// One focus session. Times are UTC instants, stored to the whole second.
class FocusSessionView {
  const FocusSessionView({
    required this.id,
    required this.mode,
    required this.status,
    required this.startedAt,
    this.taskId,
    this.taskTitle,
    this.occurrenceDate,
    this.planned,
    this.pausedTotal = Duration.zero,
    this.pausedAt,
    this.endedAt,
  });

  final String id;
  final FocusSessionMode mode;
  final FocusSessionStatus status;
  final Instant startedAt;
  final String? taskId;

  /// The task's title when the task still exists.
  final String? taskTitle;
  final LocalDate? occurrenceDate;

  /// Pomodoro only.
  final Duration? planned;

  /// Time paused in pauses that have ended.
  final Duration pausedTotal;

  /// When the current pause began (paused only).
  final Instant? pausedAt;
  final Instant? endedAt;

  bool get isActive => status == FocusSessionStatus.running || status == FocusSessionStatus.paused;

  d.FocusSession get _domain => d.FocusSession(
        id: id,
        mode: d.FocusMode.values.byName(mode.name),
        startedAt: startedAt,
        state: d.FocusState.values.byName(status.name),
        taskId: taskId,
        occurrenceDate: occurrenceDate,
        planned: planned,
        pausedTotal: pausedTotal,
        pausedAt: pausedAt,
        endedAt: endedAt,
      );

  /// Time focused up to [now], without the pauses (LF-INV-EXEC-002).
  Duration focusTimeAt(Instant now) => d.FocusSessionMachine.focusTime(_domain, now);

  /// Pomodoro: time left at [now], never negative.
  Duration? remainingAt(Instant now) => d.FocusSessionMachine.remaining(_domain, now);

  /// Pomodoro: when the interval is over, counting the pauses so far.
  Instant? plannedEndAt(Instant now) => d.FocusSessionMachine.plannedEnd(_domain, now);

  @override
  String toString() => 'FocusSessionView($id, ${mode.name}, ${status.name})';
}

/// What was found when the profile opened (D1).
sealed class FocusLaunch {
  const FocusLaunch();
}

/// No session was running or paused.
class NoActiveFocus extends FocusLaunch {
  const NoActiveFocus();
}

/// A running or paused session continues as it was.
class FocusResumed extends FocusLaunch {
  const FocusResumed(this.session);
  final FocusSessionView session;
}

/// A running pomodoro whose planned end passed while the app was closed.
/// The user chooses with [FocusService.resolveOverdue].
class FocusOverdue extends FocusLaunch {
  const FocusOverdue(this.session, this.plannedEnd);
  final FocusSessionView session;
  final Instant plannedEnd;
}

/// The stored session could not be trusted. It is kept as unrecoverable
/// and shown, never dropped (LF-INV-EXEC-003).
class FocusUnrecoverable extends FocusLaunch {
  const FocusUnrecoverable(this.session, this.reason);
  final FocusSessionView session;
  final String reason;
}

/// The choices for an overdue pomodoro (D1). The default is
/// [countToPlannedEnd].
enum OverdueChoice { countToPlannedEnd, countToNow, discard }

/// Focus commands. Every change is one command on the session (audit,
/// outbox, events); failures are returned, never thrown.
abstract interface class FocusService {
  /// Starts a session. Only one session can be running or paused (D2).
  /// A pomodoro needs [planned] (0 < planned ≤ 4 h); a stopwatch has none.
  /// [occurrenceDate] (the original date) is for a repeating task.
  Future<CommandResult> start({
    required FocusSessionMode mode,
    Duration? planned,
    String? taskId,
    LocalDate? occurrenceDate,
  });

  Future<CommandResult> pause(String id);

  Future<CommandResult> resume(String id);

  /// Ends now. With [count], the session leaves its one execution record
  /// (D5, LF-INV-EXEC-004). The task is never completed by a session.
  Future<CommandResult> end(String id, {required bool count});

  /// Stops without a record.
  Future<CommandResult> cancel(String id);

  /// Brings back the active session when the profile opens (D1). A session
  /// that cannot be trusted is marked unrecoverable here.
  Future<FocusLaunch> recoverOnLaunch();

  /// Settles an overdue pomodoro ([FocusOverdue]).
  Future<CommandResult> resolveOverdue(String id, OverdueChoice choice);
}

abstract interface class FocusQueries {
  /// The running or paused session, or null.
  Stream<FocusSessionView?> watchActive();

  /// Sessions kept as unrecoverable, newest first.
  Future<List<FocusSessionView>> unrecoverable();

  /// UX2 (ADR-0109): what was focused, for the Focus destination: today, the
  /// last 7 days, all time, each of the last 14 days, and by task. Sent again
  /// whenever a session is counted or a task changes.
  Stream<FocusStatsView> watchStats(LocalDate today);

  /// UX2: what was focused on one task, for its page.
  Stream<TaskFocusView> watchTaskFocus(String taskId);

}

// ---- statistics (UX2, ADR-0109) ------------------------------------------------

/// A session that was counted: what its execution record says.
class FocusEntry {
  const FocusEntry({required this.sessionId, required this.day, required this.start, required this.end, required this.focused, this.taskId});

  final String sessionId;

  /// null: focus without a task.
  final String? taskId;

  /// The day it counts for: the day it started, on this device.
  final LocalDate day;
  final Instant start;
  final Instant end;

  /// Without the pauses.
  final Duration focused;
}

/// A number of sessions and the time focused in them.
class FocusTotal {
  const FocusTotal({this.sessions = 0, this.focused = Duration.zero});

  final int sessions;
  final Duration focused;

  /// The time of a session on average; zero with no session.
  Duration get average => sessions == 0 ? Duration.zero : Duration(milliseconds: focused.inMilliseconds ~/ sessions);

  FocusTotal plus(Duration d) => FocusTotal(sessions: sessions + 1, focused: focused + d);

  @override
  bool operator ==(Object other) => other is FocusTotal && other.sessions == sessions && other.focused == focused;

  @override
  int get hashCode => Object.hash(sessions, focused);

  @override
  String toString() => '$sessions x $focused';
}

/// The time focused on one task, or without a task ([taskId] null).
class FocusTaskTotal {
  const FocusTaskTotal({required this.taskId, required this.total, required this.lastDay, this.title, this.gone = false});

  final String? taskId;

  /// The task's title, when it is still there to be named.
  final String? title;

  /// The task is no longer there (deleted for good); its sessions still count.
  final bool gone;
  final FocusTotal total;
  final LocalDate lastDay;
}

class FocusDayTotal {
  const FocusDayTotal(this.day, this.total);

  final LocalDate day;
  final FocusTotal total;
}

/// The days of the Focus destination's chart.
const focusStatsDays = 14;

/// The sessions kept on a task's page.
const taskFocusRecent = 10;

/// What the Focus destination shows.
class FocusStatsView {
  const FocusStatsView({required this.today, required this.week, required this.all, required this.days, required this.byTask});

  /// [entries] summed up as of [today]. [titles]: the task's title by its id,
  /// for the tasks that are still there; a task absent from it is gone.
  factory FocusStatsView.of(List<FocusEntry> entries, LocalDate today, Map<String, String> titles) {
    var day = const FocusTotal(), week = const FocusTotal(), all = const FocusTotal();
    final weekFrom = today.addDays(-6), daysFrom = today.addDays(-(focusStatsDays - 1));
    final perDay = <LocalDate, FocusTotal>{};
    final perTask = <String?, FocusTotal>{};
    final lastOf = <String?, LocalDate>{};
    for (final e in entries) {
      all = all.plus(e.focused);
      if (e.day == today) day = day.plus(e.focused);
      if (!e.day.isBefore(weekFrom) && !e.day.isAfter(today)) week = week.plus(e.focused);
      // Every day is summed; the chart below reads only its 14.
      perDay[e.day] = (perDay[e.day] ?? const FocusTotal()).plus(e.focused);
      perTask[e.taskId] = (perTask[e.taskId] ?? const FocusTotal()).plus(e.focused);
      final last = lastOf[e.taskId];
      if (last == null || e.day.isAfter(last)) lastOf[e.taskId] = e.day;
    }
    final byTask = [
      for (final MapEntry(key: id, value: total) in perTask.entries)
        FocusTaskTotal(
          taskId: id,
          title: id == null ? null : titles[id],
          gone: id != null && !titles.containsKey(id),
          total: total,
          lastDay: lastOf[id]!,
        )
    ]..sort((a, b) {
        final byTime = b.total.focused.compareTo(a.total.focused);
        if (byTime != 0) return byTime;
        final byLast = b.lastDay.compareTo(a.lastDay);
        return byLast != 0 ? byLast : (a.taskId ?? '').compareTo(b.taskId ?? '');
      });
    return FocusStatsView(
      today: day,
      week: week,
      all: all,
      days: [for (var i = 0; i < focusStatsDays; i++) FocusDayTotal(daysFrom.addDays(i), perDay[daysFrom.addDays(i)] ?? const FocusTotal())],
      byTask: byTask,
    );
  }

  /// Today only.
  final FocusTotal today;

  /// Today and the 6 days before.
  final FocusTotal week;
  final FocusTotal all;

  /// The last [focusStatsDays] days, the oldest first, today last; a day
  /// without focus is there at zero.
  final List<FocusDayTotal> days;

  /// The most focused first.
  final List<FocusTaskTotal> byTask;
}

/// What a task's page shows.
class TaskFocusView {
  const TaskFocusView({required this.total, this.firstDay, this.lastDay, this.recent = const []});

  /// [entries] of one task.
  factory TaskFocusView.of(List<FocusEntry> entries) {
    var total = const FocusTotal();
    LocalDate? first, last;
    for (final e in entries) {
      total = total.plus(e.focused);
      if (first == null || e.day.isBefore(first)) first = e.day;
      if (last == null || e.day.isAfter(last)) last = e.day;
    }
    final recent = [...entries]..sort((a, b) {
        final byStart = b.start.utc.compareTo(a.start.utc);
        return byStart != 0 ? byStart : b.sessionId.compareTo(a.sessionId);
      });
    return TaskFocusView(total: total, firstDay: first, lastDay: last, recent: recent.take(taskFocusRecent).toList());
  }

  static const none = TaskFocusView(total: FocusTotal());

  final FocusTotal total;
  final LocalDate? firstDay;
  final LocalDate? lastDay;

  /// The newest first, at most [taskFocusRecent].
  final List<FocusEntry> recent;
}