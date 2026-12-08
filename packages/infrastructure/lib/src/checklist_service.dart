// UX6 (ADR-0117): the checklists of a task's times: read (the task's list
// with this time's ticks, or the time's own list) and changed through the
// task's commands (checklist_rows.dart).
import 'dart:async';

import 'package:application/application.dart';
import 'package:drift/drift.dart';
import 'package:foundation/foundation.dart';
import 'package:uuid/uuid.dart';

import 'app_database.dart';
import 'checklist_rows.dart';
import 'profile_store.dart';
import 'task_command_handler.dart';

class DriftTaskChecklists implements TaskChecklists {
  DriftTaskChecklists(this.db, this.gateway) : _store = ProfileStore(db);
  final AppDatabase db;
  final CommandGateway gateway;
  final ProfileStore _store;
  final _handler = TaskCommandHandler();
  final _uuid = const Uuid();

  String _id(ChecklistTime t) => timeChecklistIdOf(t.taskId, originalDate: t.originalDate, extraId: t.extraId);

  Map<String, Object?> _where(ChecklistTime t) =>
      {'originalDate': t.originalDate?.toString(), if (t.extraId != null) 'extraId': t.extraId};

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

  Future<TimeChecklist> _read(ChecklistTime time) async {
    final task = await (db.select(db.tasks)..where((t) => t.id.equals(time.taskId))).getSingleOrNull();
    if (task == null) return const TimeChecklist(items: [], own: false);
    final row = await (db.select(db.timeChecklists)
          ..where((c) => c.id.equals(_id(time)) & c.workspaceId.equals(task.workspaceId) & c.deletedAt.isNull()))
        .getSingleOrNull();
    if (row?.items != null) return TimeChecklist(items: decodeChecklist(row!.items), own: true);
    final ticked = tickedOf(row?.ticked);
    return TimeChecklist(
      items: [for (final i in decodeChecklist(task.checklist)) i.copyWith(done: ticked.contains(i.id))],
      own: false,
    );
  }

  @override
  Stream<TimeChecklist> watch(ChecklistTime time) async* {
    yield await _read(time);
    yield* db
        .tableUpdates(TableUpdateQuery.onAllTables([db.tasks, db.timeChecklists]))
        .asyncMap((_) => _read(time));
  }

  @override
  Future<CommandResult> tick(ChecklistTime time, String itemId, {required bool done}) => _run(
      done ? 'TickTimeChecklist' : 'UntickTimeChecklist',
      time.taskId,
      {'op': 'setTimeTick', ..._where(time), 'itemId': itemId, 'done': done});

  @override
  Future<CommandResult> setOwn(ChecklistTime time, List<ChecklistItem>? items) {
    if (items == null) {
      return _run('FollowTaskChecklist', time.taskId, {'op': 'setTimeItems', ..._where(time), 'items': null});
    }
    final list = normalizeChecklist(items);
    final problem = checklistProblem(list);
    if (problem != null) return Future.value(CommandFailure(CommandFailureKind.validationFailed, reason: problem));
    return _run('SetTimeChecklist', time.taskId,
        {'op': 'setTimeItems', ..._where(time), 'items': [for (final i in list) i.toJson()]});
  }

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
