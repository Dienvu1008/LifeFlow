// UX6 (ADR-0117), UX8 (ADR-0119): what one time of a task has, each layer
// over the one before: the task; every time of its repeat (the task's rule,
// or one repeating extra time: a series variation); this one time (its row).
// Read here; changed through the task's commands (checklist_rows.dart).
import 'dart:async';

import 'package:application/application.dart';
import 'package:drift/drift.dart';
import 'package:foundation/foundation.dart';
import 'package:uuid/uuid.dart';

import 'app_database.dart';
import 'checklist_rows.dart';
import 'profile_store.dart';
import 'task_command_handler.dart';

/// UX8: a value set at a layer (non-null), else the one before.
TimeValue<T?> layered<T>(T? occurrence, T? series, T? task) {
  if (occurrence != null) return TimeValue(occurrence, TimeLayer.occurrence);
  if (series != null) return TimeValue(series, TimeLayer.series);
  return TimeValue(task, TimeLayer.task);
}

class DriftTaskChecklists implements TaskChecklists {
  DriftTaskChecklists(this.db, this.gateway) : _store = ProfileStore(db);
  final AppDatabase db;
  final CommandGateway gateway;
  final ProfileStore _store;
  final _handler = TaskCommandHandler();
  final _uuid = const Uuid();

  String _id(ChecklistTime t) => timeChecklistIdOf(t.taskId, originalDate: t.originalDate, extraId: t.extraId);

  Map<String, Object?> _where(ChecklistTime t, [TimeLayer layer = TimeLayer.occurrence]) => {
        'originalDate': t.originalDate?.toString(),
        if (t.extraId != null) 'extraId': t.extraId,
        'layer': layer == TimeLayer.series ? 'series' : 'occurrence',
      };

  Future<CommandResult> _run(String type, String taskId, Map<String, Object?> payload) async {
    final task = await (db.select(db.tasks)..where((t) => t.id.equals(taskId))).getSingleOrNull();
    final ctx = await _store.commandContext();
    if (task == null || task.deletedAt != null || ctx == null || task.workspaceId != ctx.workspaceId) {
      return const CommandFailure(CommandFailureKind.notFound, reason: 'task not found');
    }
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

  CommandResult? _badLayer(ChecklistTime time, TimeLayer layer) {
    if (layer == TimeLayer.task) {
      return const CommandFailure(CommandFailureKind.validationFailed, reason: 'the task is changed with TaskService');
    }
    if (layer == TimeLayer.series && !time.hasSeries) {
      return const CommandFailure(CommandFailureKind.validationFailed, reason: 'this time does not repeat');
    }
    return null;
  }

  Future<TimeDetails> _read(ChecklistTime time, TimeLayer at) async {
    const none = TimeDetails(
      notes: TimeValue(null, TimeLayer.task),
      place: TimeValue(null, TimeLayer.task),
      subtasks: TimeValue(null, TimeLayer.task),
      checklist: TimeChecklist(items: [], from: TimeLayer.task),
    );
    final task = await (db.select(db.tasks)..where((t) => t.id.equals(time.taskId))).getSingleOrNull();
    if (task == null) return none;
    final ws = task.workspaceId;
    final row = at == TimeLayer.occurrence
        ? await (db.select(db.timeChecklists)
              ..where((c) => c.id.equals(_id(time)) & c.workspaceId.equals(ws) & c.deletedAt.isNull()))
            .getSingleOrNull()
        : null;
    final s = time.hasSeries && at != TimeLayer.task
        ? await (db.select(db.seriesVariations)
              ..where((c) =>
                  c.id.equals(seriesVariationIdOf(time.taskId, extraId: time.extraId)) &
                  c.workspaceId.equals(ws) &
                  c.deletedAt.isNull()))
            .getSingleOrNull()
        : null;

    final TimeChecklist checklist;
    if (row?.items != null) {
      checklist = TimeChecklist(items: decodeChecklist(row!.items), from: TimeLayer.occurrence);
    } else {
      final base = s?.items != null ? decodeChecklist(s!.items) : decodeChecklist(task.checklist);
      // Ticks are of one time: seen from the repeat no time's row is read,
      // so nothing is ticked.
      final ticked = tickedOf(row?.ticked);
      checklist = TimeChecklist(
        // UX10 (ADR-0121): the one time of a task that does not repeat shows
        // the task's own ticks.
        items: [for (final i in base) time.ownTicks ? i.copyWith(done: ticked.contains(i.id)) : i],
        from: s?.items != null ? TimeLayer.series : TimeLayer.task,
      );
    }
    final p = layered(PlaceInput.decode(row?.place), PlaceInput.decode(s?.place), PlaceInput.decode(task.place));
    final st = layered(subtaskIdsOf(row?.subtasks), subtaskIdsOf(s?.subtasks), null);
    return TimeDetails(
      notes: layered(row?.notes, s?.notes, task.notes),
      place: p,
      subtasks: st,
      checklist: checklist,
      doneSubtasks: tickedOf(row?.doneSubtasks),
    );
  }

  @override
  Stream<TimeChecklist> watch(ChecklistTime time) => watchDetails(time).map((d) => d.checklist);

  @override
  Stream<TimeDetails> watchDetails(ChecklistTime time, {TimeLayer at = TimeLayer.occurrence}) async* {
    yield await _read(time, at);
    yield* db
        .tableUpdates(TableUpdateQuery.onAllTables([db.tasks, db.timeChecklists, db.seriesVariations]))
        .asyncMap((_) => _read(time, at));
  }

  @override
  Future<CommandResult> tick(ChecklistTime time, String itemId, {required bool done}) => _run(
      done ? 'TickTimeChecklist' : 'UntickTimeChecklist',
      time.taskId,
      {'op': 'setTimeTick', ..._where(time), 'itemId': itemId, 'done': done});

  @override
  Future<CommandResult> setOwn(ChecklistTime time, List<ChecklistItem>? items, {TimeLayer layer = TimeLayer.occurrence}) {
    final bad = _badLayer(time, layer);
    if (bad != null) return Future.value(bad);
    if (items == null) {
      return _run('FollowTaskChecklist', time.taskId, {'op': 'setTimeItems', ..._where(time, layer), 'items': null});
    }
    final list = normalizeChecklist(items);
    final problem = checklistProblem(list);
    if (problem != null) return Future.value(CommandFailure(CommandFailureKind.validationFailed, reason: problem));
    return _run('SetTimeChecklist', time.taskId,
        {'op': 'setTimeItems', ..._where(time, layer), 'items': [for (final i in list) i.toJson()]});
  }

  Future<CommandResult> _field(ChecklistTime time, TimeLayer layer, String field, Object? value) {
    final bad = _badLayer(time, layer);
    if (bad != null) return Future.value(bad);
    return _run('SetTimeVariation', time.taskId, {'op': 'setTimeField', ..._where(time, layer), 'field': field, 'value': value});
  }

  @override
  Future<CommandResult> setNotes(ChecklistTime time, TimeLayer layer, String? notes) => _field(time, layer, 'notes', notes);

  @override
  Future<CommandResult> setPlace(ChecklistTime time, TimeLayer layer, PlaceInput? place) {
    final p = place?.normalized();
    final problem = p?.problem;
    if (problem != null) return Future.value(CommandFailure(CommandFailureKind.validationFailed, reason: problem));
    return _field(time, layer, 'place', p?.toJson());
  }

  @override
  Future<CommandResult> setSubtasks(ChecklistTime time, TimeLayer layer, List<String>? subtaskIds) =>
      _field(time, layer, 'subtasks', subtaskIds);

  @override
  Future<CommandResult> tickSubtask(ChecklistTime time, String subtaskId, {required bool done}) => _run(
      done ? 'TickSubtaskForTime' : 'UntickSubtaskForTime',
      time.taskId,
      {'op': 'setSubtaskTick', ..._where(time), 'subtaskId': subtaskId, 'done': done});

  @override
  Future<List<EarlierChecklist>> earlier(String taskId, {ChecklistTime? except, int limit = 20}) async {
    final ctx = await _store.commandContext();
    if (ctx == null) return const [];
    final skip = except == null ? null : _id(except);
    final rows = await (db.select(db.timeChecklists)
          ..where((c) =>
              c.taskId.equals(taskId) &
              c.workspaceId.equals(ctx.workspaceId) &
              c.deletedAt.isNull() &
              c.items.isNotNull() &
              (skip == null ? const Constant(true) : c.id.equals(skip).not()))
          ..orderBy([
            (c) => OrderingTerm(expression: c.originalDate, mode: OrderingMode.desc, nulls: NullsOrder.last),
            (c) => OrderingTerm.desc(c.updatedAt),
          ])
          ..limit(limit))
        .get();
    return [
      for (final r in rows)
        if (_timeOf(r) case final time?)
          EarlierChecklist(time: time, items: [for (final i in decodeChecklist(r.items)) i.copyWith(done: false)]),
    ];
  }

  ChecklistTime? _timeOf(TimeChecklistRow r) {
    LocalDate? date;
    try {
      date = r.originalDate == null ? null : LocalDate.parse(r.originalDate!);
    } catch (_) {
      date = null;
    }
    if (r.extraId != null) return ChecklistTime.ofExtra(r.taskId, r.extraId!, originalDate: date);
    return date == null ? null : ChecklistTime.ofRule(r.taskId, date);
  }
}
