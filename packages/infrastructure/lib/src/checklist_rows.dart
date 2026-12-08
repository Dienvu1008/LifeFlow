// UX6 (ADR-0117): a task's checklist and the checklists of its times,
// checked before they are stored, and the commands of one time's list, run by
// TaskCommandHandler inside the gateway transaction:
//
//   setTimeTick  : payload id, originalDate?, extraId?, itemId, done
//   setTimeItems : payload id, originalDate?, extraId?, items? (null = the
//                  task's list again)
import 'dart:convert';

import 'package:application/application.dart';
import 'package:drift/drift.dart';
import 'package:foundation/foundation.dart';

import 'app_database.dart';
import 'extra_time_rows.dart';
import 'schedule_mapping.dart';
import 'schedule_rows.dart';

/// The longest stored checklist a restored or pulled row may carry (well
/// above what the rules let a command write, JSON escapes included).
const maxStoredChecklistLength = maxChecklistItems * (2 * maxChecklistItemLength + 100);

/// The longest stored list of ticked ids.
const maxStoredTickedLength = maxChecklistItems * (2 * maxChecklistIdLength + 3) + 2;

const timeChecklistOps = {'setTimeTick', 'setTimeItems'};

/// The id of the checklist row of a time: the id of its tick.
String timeChecklistIdOf(String taskId, {LocalDate? originalDate, String? extraId}) => extraId == null
    ? completionIdOf(taskId, originalDate!)
    : originalDate == null
        ? 'extra:$extraId'
        : extraCompletionIdOf(extraId, originalDate);

/// The checklist in [raw] (a payload's list of {id, text, done}) as stored
/// (JSON text), or null for none. Rejects what is not a checklist or breaks
/// its rules.
String? checklistOfPayload(Object? raw) {
  if (raw == null) return null;
  if (raw is! List) throw DomainRejection('bad checklist');
  final items = <ChecklistItem>[];
  for (final e in raw) {
    if (e is! Map || e['id'] is! String || e['text'] is! String || (e['done'] != null && e['done'] is! bool)) {
      throw DomainRejection('bad checklist');
    }
    items.add(ChecklistItem(e['id'] as String, e['text'] as String, done: e['done'] == true));
  }
  final normalized = normalizeChecklist(items);
  final problem = checklistProblem(normalized);
  if (problem != null) throw DomainRejection(problem);
  return encodeChecklist(normalized);
}

Set<String> _tickedOf(String? s) {
  if (s == null || s.isEmpty) return {};
  try {
    final v = jsonDecode(s);
    return v is List ? {for (final e in v) if (e is String) e} : {};
  } catch (_) {
    return {};
  }
}

String? _encodeTicked(Set<String> ids) => ids.isEmpty ? null : jsonEncode(ids.toList()..sort());

/// The ticked ids of a time that follows the task's list, read leniently.
Set<String> tickedOf(String? stored) => _tickedOf(stored);

Future<HandlerOutcome> applyTimeChecklistOp(AppDatabase db, Command cmd, Version newVersion, DateTime now) async {
  final op = cmd.payload['op'] as String;
  final taskId = cmd.payload['id'] as String;
  final task = await (db.select(db.tasks)..where((t) => t.id.equals(taskId))).getSingleOrNull();
  if (task == null || task.deletedAt != null) throw DomainRejection('task not found');

  // The time: one of the task's repeat, or of one of its extra times.
  final extraRaw = cmd.payload['extraId'];
  if (extraRaw != null && (extraRaw is! String || extraRaw.isEmpty)) throw DomainRejection('bad extra time');
  final extraId = extraRaw as String?;
  final LocalDate? date;
  if (extraId == null) {
    (_, date) = await ScheduleRows(db, cmd, 'task', taskId, task.ownerId, now).occurrence();
  } else {
    (_, date) = await ExtraTimeRows(db, cmd, 'task', taskId, task.ownerId, now).timeOf(extraId);
  }
  final id = timeChecklistIdOf(taskId, originalDate: date, extraId: extraId);
  final existing = await (db.select(db.timeChecklists)..where((c) => c.id.equals(id))).getSingleOrNull();
  final live = existing != null && existing.deletedAt == null ? existing : null;
  final own = live?.items == null ? null : decodeChecklist(live!.items);

  final String? items;
  final String? ticked;
  final Map<String, Object?> change;
  switch (op) {
    case 'setTimeTick':
      final itemId = cmd.payload['itemId'];
      final done = cmd.payload['done'];
      if (itemId is! String || done is! bool) throw DomainRejection('bad tick');
      if (own != null) {
        final at = own.indexWhere((i) => i.id == itemId);
        if (at < 0) throw DomainRejection('no such checklist item');
        if (own[at].done == done) throw DomainRejection(done ? 'already ticked' : 'not ticked');
        items = encodeChecklist([for (final i in own) i.id == itemId ? i.copyWith(done: done) : i]);
        ticked = null;
      } else {
        if (!decodeChecklist(task.checklist).any((i) => i.id == itemId)) throw DomainRejection('no such checklist item');
        final set = _tickedOf(live?.ticked);
        if (set.contains(itemId) == done) throw DomainRejection(done ? 'already ticked' : 'not ticked');
        done ? set.add(itemId) : set.remove(itemId);
        items = null;
        ticked = _encodeTicked(set);
      }
      change = {'item': itemId, 'done': done};
    case 'setTimeItems':
      final raw = cmd.payload['items'];
      if (raw == null) {
        // Back to the task's list: the ticks of the lines both have stay.
        if (own == null) throw DomainRejection('this time already follows the task\'s list');
        items = null;
        ticked = _encodeTicked({for (final i in own) if (i.done) i.id});
        change = {'own': false};
      } else {
        // A list of its own may be empty: nothing to do this time.
        items = checklistOfPayload(raw) ?? '[]';
        ticked = null;
        change = {'own': true};
      }
    default:
      throw DomainRejection('unknown op: $op');
  }

  final row = TimeChecklistRow(
    id: id,
    workspaceId: cmd.workspaceId,
    ownerId: task.ownerId,
    version: (existing?.version ?? 0) + 1,
    createdAt: existing?.createdAt ?? now,
    updatedAt: now,
    changedBy: cmd.actor.toString(),
    taskId: taskId,
    originalDate: date?.toString(),
    extraId: extraId,
    items: items,
    ticked: ticked,
  );
  await db.into(db.timeChecklists).insertOnConflictUpdate(row.toCompanion(false));
  await db.into(db.outbox).insert(OutboxCompanion.insert(
        operationId: cmd.operationId,
        entityId: id,
        entityType: 'timeChecklist',
        workspaceId: cmd.workspaceId,
        actorId: cmd.actor.toString(),
        operationType: existing == null ? 'create' : 'update',
        baseVersion: Value(existing?.version),
        payload: jsonEncode(row.toJson()),
        createdAt: now,
      ));
  // The task (aggregate) moves forward, as with its ticks.
  await (db.update(db.tasks)..where((t) => t.id.equals(taskId)))
      .write(TasksCompanion(version: Value(newVersion.value), updatedAt: Value(now)));
  return HandlerOutcome(
    entityId: taskId,
    operationType: 'update',
    changeSet: {'id': taskId, 'time': id, ...change},
    events: [DomainEvent('TimeChecklistChanged', {'id': taskId, 'time': id})],
  );
}
