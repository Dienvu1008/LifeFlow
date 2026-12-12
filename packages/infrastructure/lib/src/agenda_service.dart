// P02 T4 (ADR-0030): scheduling commands and the agenda queries of tasks.
//
// Queries never store occurrences (FR-PLAN-09): candidate series are picked
// by their stored date range (plus series with an occurrence MOVED into the
// window), then expanded by the Time Kernel with the device's limits
// (owner decision D1, LF-INV-PLAN-010).
import 'dart:async';

import 'package:application/application.dart';
import 'package:drift/drift.dart';
import 'package:foundation/foundation.dart';
import 'package:time_kernel/time_kernel.dart' as tk;
import 'package:uuid/uuid.dart';

import 'app_database.dart';
import 'checklist_rows.dart' show seriesVariationIdOf, subtaskIdsOf, tickedOf, timeChecklistIdOf;
import 'profile_store.dart';
import 'schedule_inputs.dart';
import 'schedule_mapping.dart';
import 'task_command_handler.dart';

class DriftTaskScheduling implements TaskScheduling {
  DriftTaskScheduling(this.db, this.gateway) : _store = ProfileStore(db);
  final AppDatabase db;
  final CommandGateway gateway;
  final ProfileStore _store;
  final _handler = TaskCommandHandler();
  final _uuid = const Uuid();

  Future<CommandResult> _run(String type, String taskId, Map<String, Object?> payload) async {
    final profile = await _store.getActiveProfile();
    if (profile == null) {
      return const CommandFailure(CommandFailureKind.notFound, reason: 'no active profile');
    }
    final task = await (db.select(db.tasks)..where((t) => t.id.equals(taskId))).getSingleOrNull();
    if (task == null || task.deletedAt != null) {
      return const CommandFailure(CommandFailureKind.notFound, reason: 'task not found');
    }
    // P04b T8 (ADR-0060): the workspace and the actor of this command.
    final ctx = (await _store.commandContext())!;
    return gateway.execute(
      Command(
        operationId: _uuid.v7(),
        actor: ctx.actor,
        workspaceId: ctx.workspaceId,
        type: type,
        payload: {...payload, 'id': taskId},
        expectedVersion: Version(task.version),
        issuedAt: Instant.now(),
      ),
      _handler,
    );
  }

  @override
  Future<CommandResult> setSchedule(String taskId, TaskScheduleInput? schedule) async {
    if (schedule == null) return _run('ClearTaskSchedule', taskId, {'op': 'clearSchedule'});
    final error = scheduleInputError(schedule);
    if (error != null) {
      return CommandFailure(CommandFailureKind.validationFailed, reason: error);
    }
    final fields = scheduleFieldsJson('task', taskId, specOfInput(schedule), ruleOfInput(schedule.repeat));
    return _run('SetTaskSchedule', taskId, {'op': 'setSchedule', 'schedule': fields});
  }

  @override
  Future<CommandResult> changeOccurrence(String taskId, LocalDate originalDate, OccurrenceChange? change) =>
      switch (change) {
        null => _run('ClearOccurrenceChange', taskId, {'op': 'clearException', 'originalDate': '$originalDate'}),
        SkipThisOccurrence() => _run('SkipOccurrence', taskId,
            {'op': 'setException', 'originalDate': '$originalDate', 'kind': 'skip'}),
        MoveThisOccurrence(:final toDate, :final toTime, :final minutes) => _run('MoveOccurrence', taskId, {
            'op': 'setException',
            'originalDate': '$originalDate',
            'kind': 'move',
            'moveDate': '$toDate',
            'moveTime': toTime?.toString(),
            if (minutes != null) 'moveMinutes': minutes,
          }),
      };

  @override
  Future<CommandResult> setOccurrenceDone(String taskId, LocalDate originalDate, {required bool done}) =>
      _run(done ? 'CompleteOccurrence' : 'ReopenOccurrence', taskId,
          {'op': 'setOccurrenceDone', 'originalDate': '$originalDate', 'done': done});

  @override
  Future<TaskScheduleInput?> scheduleOf(String taskId) async {
    final row = await (db.select(db.schedules)
          ..where((s) => s.id.equals(scheduleIdOf('task', taskId)) & s.deletedAt.isNull()))
        .getSingleOrNull();
    if (row == null) return null;
    final (spec, rule) = readSchedule(row);
    return scheduleInputOf(spec, rule);
  }
}

/// The device clock and zone (the app supplies the zone from the platform).
class SystemDeviceTime implements DeviceTime {
  SystemDeviceTime(this._zone);
  final String Function() _zone;
  @override
  Instant now() => Instant.now();
  @override
  String zone() => _zone();
}

class DriftAgendaQueries implements AgendaQueries {
  DriftAgendaQueries(this.db, this.time, {tk.OccurrenceLimits Function()? limits, bool Function()? showArchived})
      : _store = ProfileStore(db),
        _limits = limits ?? (() => tk.OccurrenceLimits.standard),
        showArchived = showArchived ?? (() => false);
  final AppDatabase db;
  final DeviceTime time;
  final ProfileStore _store;
  final tk.OccurrenceLimits Function() _limits;

  /// P06b W6 (ADR-0094): whether archived tasks and events that are
  /// scheduled show on the Calendar and the Timeline (a setting; no).
  final bool Function() showArchived;

  LocalDate _today() => tk.dateAt(time.now(), time.zone());

  /// Today's date in the device zone: the same "today" the agenda uses, for
  /// the UI's date labels.
  LocalDate today() => _today();

  Stream<Agenda> _watch(Future<Agenda> Function() compute) async* {
    yield await compute();
    yield* db
        .tableUpdates(TableUpdateQuery.onAllTables(
            [db.tasks, db.schedules, db.occurrenceExceptions, db.occurrenceCompletions, db.extraTimes,
              // UX8: a place of one time shows on its item.
              db.timeChecklists, db.seriesVariations]))
        .asyncMap((_) => compute());
  }

  @override
  Stream<Agenda> watchToday() => _watch(() {
        final today = _today();
        return range(today, today, overdueBefore: today);
      });

  @override
  Stream<Agenda> watchUpcoming({int days = 14}) => _watch(() {
        final today = _today();
        return range(today.addDays(1), today.addDays(days));
      });

  @override
  Stream<Agenda> watchRange(LocalDate from, LocalDate to) => _watch(() => range(from, to));

  /// The agenda of [from]..[to]. With [overdueBefore], one-off tasks planned
  /// or due before that date and still open are added, marked overdue.
  Future<Agenda> range(LocalDate from, LocalDate to, {LocalDate? overdueBefore}) async {
    final profile = await _store.getActiveProfile();
    if (profile == null) return const Agenda([]);
    final ws = profile.activeWorkspaceId.value;
    final tasks = {
      for (final t in await (db.select(db.tasks)
            ..where((t) =>
                t.workspaceId.equals(ws) & t.deletedAt.isNull() & (showArchived() ? const Constant(true) : t.archivedAt.isNull())))
          .get())
        t.id: t,
    };

    // Series whose stored range can touch the window, plus series with an
    // occurrence moved into it (a move can leave the stored range).
    final f = '$from', t = '$to';
    final moved = await (db.select(db.occurrenceExceptions)
          ..where((e) =>
              e.subjectType.equals('task') & e.deletedAt.isNull() & e.kind.equals('move') &
              e.moveDate.isBetweenValues(f, t)))
        .get();
    final schedules = await (db.select(db.schedules)
          ..where((s) =>
              s.workspaceId.equals(ws) &
              s.subjectType.equals('task') &
              s.deletedAt.isNull() &
              ((s.firstDate.isSmallerOrEqualValue(t) &
                      (s.lastDate.isNull() | s.lastDate.isBiggerOrEqualValue(f))) |
                  s.subjectId.isIn(moved.map((m) => m.subjectId)) |
                  // Overdue one-offs end before the window.
                  (overdueBefore == null
                      ? const Constant(false)
                      : (s.frequency.isNull() & s.lastDate.isSmallerThanValue('$overdueBefore'))))))
        .get();

    final ids = schedules.map((s) => s.subjectId).toList();
    final exceptions = <String, List<tk.OccurrenceException>>{};
    for (final e in await (db.select(db.occurrenceExceptions)
          ..where((e) => e.subjectType.equals('task') & e.deletedAt.isNull() & e.subjectId.isIn(ids)))
        .get()) {
      exceptions.putIfAbsent(e.subjectId, () => []).add(exceptionOf(e));
    }
    final done = <String>{
      for (final c in await (db.select(db.occurrenceCompletions)
            ..where((c) => c.deletedAt.isNull() & c.taskId.isIn(ids)))
          .get())
        c.id,
    };

    final window = tk.DateWindow(from, to);
    final limits = _limits();
    final items = <AgendaItem>[];
    var truncated = false;
    for (final s in schedules) {
      final task = tasks[s.subjectId];
      if (task == null) continue; // trashed task: its schedule is not shown
      final (spec, rule) = readSchedule(s);
      final r = tk.occurrencesInWindow(
        seriesId: task.id,
        spec: spec,
        rule: rule,
        exceptions: exceptions[task.id] ?? const [],
        window: window,
        limits: limits,
      );
      truncated |= r.truncated;
      for (final o in r.occurrences) {
        items.add(_item(task, o, rule != null, done));
      }
      if (overdueBefore != null && rule == null && task.status != 'done') {
        final last = (spec.end ?? spec.start ?? spec.deadline)!.date;
        if (last.isBefore(overdueBefore)) {
          final o = tk.Occurrence(seriesId: task.id, originalDate: (spec.start ?? spec.end ?? spec.deadline)!.date, schedule: spec);
          items.add(_item(task, o, false, done, overdue: true));
        }
      }
    }
    // P06c (ADR-0096, ADR-0097): extra times of tasks, independent of the
    // task's rule; one may repeat on its own rule, with its own changes and ticks.
    final movedExtras = await (db.select(db.occurrenceExceptions)
          ..where((e) =>
              e.subjectType.equals('extraTime') & e.deletedAt.isNull() & e.kind.equals('move') &
              e.moveDate.isBetweenValues(f, t)))
        .get();
    final extras = await (db.select(db.extraTimes)
          ..where((x) =>
              x.workspaceId.equals(ws) &
              x.subjectType.equals('task') &
              x.deletedAt.isNull() &
              ((x.firstDate.isSmallerOrEqualValue(t) & (x.lastDate.isNull() | x.lastDate.isBiggerOrEqualValue(f))) |
                  x.id.isIn(movedExtras.map((m) => m.subjectId)))))
        .get();
    final extraIds = [for (final x in extras) x.id];
    final extraExceptions = <String, List<tk.OccurrenceException>>{};
    for (final e in await (db.select(db.occurrenceExceptions)
          ..where((e) => e.subjectType.equals('extraTime') & e.deletedAt.isNull() & e.subjectId.isIn(extraIds)))
        .get()) {
      extraExceptions.putIfAbsent(e.subjectId, () => []).add(exceptionOf(e));
    }
    final extraDone = <String>{
      for (final c in await (db.select(db.occurrenceCompletions)
            ..where((c) => c.deletedAt.isNull() & c.extraId.isIn(extraIds)))
          .get())
        c.id,
    };
    for (final x in extras) {
      final task = tasks[x.subjectId];
      if (task == null) continue;
      final (spec, rule) = readExtra(x);
      final r = tk.occurrencesInWindow(
        seriesId: x.id,
        spec: spec,
        rule: rule,
        exceptions: extraExceptions[x.id] ?? const [],
        window: window,
        limits: limits,
      );
      truncated |= r.truncated;
      for (final o in r.occurrences) {
        items.add(_item(task, o, rule != null, done,
            extraId: x.id,
            extraDone: rule == null ? x.doneAt != null : extraDone.contains(extraCompletionIdOf(x.id, o.originalDate))));
      }
    }
    _withTimeSets(items, await _timeSets(ws, {for (final i in items) i.taskId}));
    items.sort(_byTime);
    if (items.length > limits.maxOccurrences) {
      truncated = true;
      items.removeRange(limits.maxOccurrences, items.length);
    }
    return Agenda(items, truncated: truncated);
  }

  /// UX8 (ADR-0119), UX9 (ADR-0120): what one time or one repeat of
  /// [taskIds] sets (its place, its subtasks, the subtasks ticked for that
  /// time), by row id.
  Future<Map<String, _TimeSet>> _timeSets(String ws, Set<String> taskIds) async {
    final out = <String, _TimeSet>{};
    if (taskIds.isEmpty) return out;
    for (final r in await (db.select(db.timeChecklists)
          ..where((c) =>
              c.workspaceId.equals(ws) &
              c.deletedAt.isNull() &
              c.taskId.isIn(taskIds) &
              (c.place.isNotNull() | c.subtasks.isNotNull() | c.doneSubtasks.isNotNull())))
        .get()) {
      out[r.id] = (place: PlaceInput.decode(r.place), subtasks: subtaskIdsOf(r.subtasks), done: tickedOf(r.doneSubtasks));
    }
    for (final r in await (db.select(db.seriesVariations)
          ..where((c) =>
              c.workspaceId.equals(ws) & c.deletedAt.isNull() & c.taskId.isIn(taskIds) & (c.place.isNotNull() | c.subtasks.isNotNull())))
        .get()) {
      out[r.id] = (place: PlaceInput.decode(r.place), subtasks: subtaskIdsOf(r.subtasks), done: const <String>{});
    }
    return out;
  }

  /// Gives each item of a repeat (or of an extra time) what its time sets,
  /// else its repeat.
  static void _withTimeSets(List<AgendaItem> items, Map<String, _TimeSet> sets) {
    if (sets.isEmpty) return;
    for (var k = 0; k < items.length; k++) {
      final i = items[k];
      // UX10 (ADR-0121): a one-off task's one time too (keyed by its date); a
      // one-time extra time by its id alone.
      final one = sets[timeChecklistIdOf(i.taskId, originalDate: i.isExtra && !i.isRepeating ? null : i.originalDate, extraId: i.extraId)];
      final all = i.isRepeating ? sets[seriesVariationIdOf(i.taskId, extraId: i.extraId)] : null;
      if (one == null && all == null) continue;
      items[k] = i.withTime(
        place: one?.place ?? all?.place,
        subtaskIds: one?.subtasks ?? all?.subtasks,
        doneSubtasks: one?.done ?? const {},
      );
    }
  }
  AgendaItem _item(Task task, tk.Occurrence o, bool repeating, Set<String> done,
          {bool overdue = false, String? extraId, bool extraDone = false}) =>
      AgendaItem(
        extraId: extraId,
        taskId: task.id,
        title: task.title,
        originalDate: o.originalDate,
        start: inputOf(o.schedule.start),
        end: inputOf(o.schedule.end),
        deadline: inputOf(o.schedule.deadline),
        isRepeating: repeating,
        isDone: extraId != null
            ? extraDone || task.status == 'done'
            : repeating
                ? done.contains(completionIdOf(task.id, o.originalDate))
                : task.status == 'done',
        isMoved: o.isException,
        isOverdue: overdue,
        deviceStart: devicePointOf(o.schedule.start ?? o.schedule.end ?? o.schedule.deadline, time.zone()),
        deviceEnd: o.schedule.start == null ? null : devicePointOf(o.schedule.end, time.zone()),
      );

  static int _byTime(AgendaItem a, AgendaItem b) {
    if (a.isOverdue != b.isOverdue) return a.isOverdue ? -1 : 1;
    final c = a.date.compareTo(b.date);
    if (c != 0) return c;
    int minute(AgendaItem i) => (i.start ?? i.end)?.time?.minuteOfDay ?? -1;
    final m = minute(a).compareTo(minute(b));
    if (m != 0) return m;
    final n = a.title.compareTo(b.title);
    if (n != 0) return n;
    final k = a.taskId.compareTo(b.taskId);
    return k != 0 ? k : (a.extraId ?? '').compareTo(b.extraId ?? '');
  }
}

/// What one time or one repeat sets (UX8, UX9).
typedef _TimeSet = ({PlaceInput? place, List<String>? subtasks, Set<String> done});
