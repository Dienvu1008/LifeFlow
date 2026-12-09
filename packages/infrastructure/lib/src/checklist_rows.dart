// UX6 (ADR-0117): a task's checklist and the checklists of its times,
// checked before they are stored, and the commands of one time's list, run by
// TaskCommandHandler inside the gateway transaction:
//
//   setTimeTick  : payload id, originalDate?, extraId?, itemId, done
//   setTimeItems : payload id, originalDate?, extraId?, layer?, items? (null =
//                  the list before again)
//   setSubtaskTick : payload id, originalDate?, extraId?, subtaskId, done;
//                  UX9 (ADR-0120): a subtask ticked for this time only
//   setTimeField : payload id, originalDate?, extraId?, layer, field (notes |
//                  place | subtasks), value? (null = as the layer before);
//                  UX8 (ADR-0119)
// layer: 'occurrence' (this time; the default) or 'series' (every time of
// its repeat: the task's rule, or one repeating extra time).
import 'dart:convert';

import 'package:application/application.dart';
import 'package:drift/drift.dart';
import 'package:foundation/foundation.dart';

import 'app_database.dart';
import 'execution_rows.dart' show maxTaskNotesLength;
import 'extra_time_rows.dart';
import 'place_rows.dart';
import 'schedule_mapping.dart';
import 'schedule_rows.dart';

/// The longest stored checklist a restored or pulled row may carry (well
/// above what the rules let a command write, JSON escapes included).
const maxStoredChecklistLength = maxChecklistItems * (2 * maxChecklistItemLength + 100);

/// The longest stored list of ticked ids.
const maxStoredTickedLength = maxChecklistItems * (2 * maxChecklistIdLength + 3) + 2;

const timeChecklistOps = {'setTimeTick', 'setTimeItems', 'setTimeField', 'setSubtaskTick'};

/// UX8 (ADR-0119): the id of the variation row of one repeat of a task.
String seriesVariationIdOf(String taskId, {String? extraId}) =>
    extraId == null ? 'series:task:$taskId' : 'series:extra:$extraId';

/// The longest stored notes, place and subtasks of a time or a repeat.
const maxStoredTimeNotesLength = 2 * maxTaskNotesLength;
const maxStoredTimePlaceLength = maxStoredPlaceLength;
const maxTimeSubtasks = 100;
const maxStoredTimeSubtasksLength = maxTimeSubtasks * 80 + 2;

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

/// UX8 (ADR-0119): the subtask ids of a list (the task's own live subtasks
/// only, once each), as stored.
Future<String> subtasksOfPayload(AppDatabase db, String taskId, Object? raw) async {
  if (raw is! List || raw.any((e) => e is! String)) throw DomainRejection('bad subtasks');
  final ids = raw.cast<String>();
  if (ids.length > maxTimeSubtasks || ids.toSet().length != ids.length) throw DomainRejection('bad subtasks');
  final live = {
    for (final t in await (db.select(db.tasks)..where((t) => t.parentTaskId.equals(taskId) & t.deletedAt.isNull())).get()) t.id
  };
  if (!ids.every(live.contains)) throw DomainRejection('only the task\'s own subtasks');
  return jsonEncode(ids);
}

/// UX9: [id] is a live task below [taskId] (at most four levels down).
Future<bool> _isBelow(AppDatabase db, String taskId, String id) async {
  String? at = id;
  for (var depth = 0; depth < 5 && at != null; depth++) {
    final row = await (db.select(db.tasks)..where((t) => t.id.equals(at!))).getSingleOrNull();
    if (row == null || row.deletedAt != null) return false;
    if (row.parentTaskId == taskId) return true;
    at = row.parentTaskId;
  }
  return false;
}

/// A stored list of subtask ids, read leniently (null: none set).
List<String>? subtaskIdsOf(String? stored) {
  if (stored == null) return null;
  try {
    final v = jsonDecode(stored);
    return v is List ? [for (final e in v) if (e is String) e] : null;
  } catch (_) {
    return null;
  }
}

String? _notesOf(Object? raw) {
  if (raw == null) return null;
  if (raw is! String) throw DomainRejection('bad notes');
  final t = raw.trim(); // '' = no notes for this time
  if (t.length > maxTaskNotesLength) throw DomainRejection('the notes are too long');
  return t;
}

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
  // UX10 (ADR-0121): a task that does not repeat has its one time too, but
  // no repeat.
  var repeats = true;
  if (extraId == null) {
    final Schedule s;
    (s, date) = await ScheduleRows(db, cmd, 'task', taskId, task.ownerId, now).occurrence(oneOff: true);
    repeats = s.frequency != null;
  } else {
    (_, date) = await ExtraTimeRows(db, cmd, 'task', taskId, task.ownerId, now).timeOf(extraId);
  }
  final series = switch (cmd.payload['layer'] ?? 'occurrence') {
    'occurrence' => false,
    'series' => true,
    _ => throw DomainRejection('bad layer'),
  };
  // A one-time extra time is its own and only time: it has no repeat.
  if (series && (date == null || !repeats)) throw DomainRejection('this time does not repeat');
  if (series && (op == 'setTimeTick' || op == 'setSubtaskTick')) throw DomainRejection('a tick is of one time');

  final id = timeChecklistIdOf(taskId, originalDate: date, extraId: extraId);
  final sid = seriesVariationIdOf(taskId, extraId: extraId);
  final existing = await (db.select(db.timeChecklists)..where((c) => c.id.equals(id))).getSingleOrNull();
  final live = existing != null && existing.deletedAt == null ? existing : null;
  final sExisting = date == null || !repeats ? null : await (db.select(db.seriesVariations)..where((c) => c.id.equals(sid))).getSingleOrNull();
  final sLive = sExisting != null && sExisting.deletedAt == null ? sExisting : null;
  final own = live?.items == null ? null : decodeChecklist(live!.items);

  // What this time's row (or the repeat's) holds after the command.
  var items = live?.items, ticked = live?.ticked, notes = live?.notes, place = live?.place, subtasks = live?.subtasks;
  var doneSubtasks = live?.doneSubtasks;
  var sItems = sLive?.items, sNotes = sLive?.notes, sPlace = sLive?.place, sSubtasks = sLive?.subtasks;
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
        // The repeat's list, else the task's.
        final base = decodeChecklist(sItems ?? task.checklist);
        if (!base.any((i) => i.id == itemId)) throw DomainRejection('no such checklist item');
        final set = _tickedOf(ticked);
        if (set.contains(itemId) == done) throw DomainRejection(done ? 'already ticked' : 'not ticked');
        done ? set.add(itemId) : set.remove(itemId);
        ticked = _encodeTicked(set);
      }
      change = {'item': itemId, 'done': done};
    case 'setSubtaskTick':
      // UX9 (ADR-0120): one below the task, at any level, ticked for this time.
      final subId = cmd.payload['subtaskId'];
      final done = cmd.payload['done'];
      if (subId is! String || done is! bool) throw DomainRejection('bad tick');
      if (!await _isBelow(db, taskId, subId)) throw DomainRejection('only a subtask of the task');
      final set = _tickedOf(doneSubtasks);
      if (set.contains(subId) == done) throw DomainRejection(done ? 'already ticked' : 'not ticked');
      done ? set.add(subId) : set.remove(subId);
      doneSubtasks = _encodeTicked(set);
      change = {'subtask': subId, 'done': done};
    case 'setTimeItems':
      final raw = cmd.payload['items'];
      if (series) {
        if (raw == null && sItems == null) throw DomainRejection('every time already has the task\'s list');
        sItems = raw == null ? null : (checklistOfPayload(raw) ?? '[]');
      } else if (raw == null) {
        // Back to the list before: the ticks of the lines both have stay.
        if (own == null) throw DomainRejection('this time already follows the task\'s list');
        items = null;
        ticked = _encodeTicked({for (final i in own) if (i.done) i.id});
      } else {
        // A list of its own may be empty: nothing to do this time.
        items = checklistOfPayload(raw) ?? '[]';
        ticked = null;
      }
      change = {'own': raw != null, if (series) 'series': true};
    case 'setTimeField':
      final field = cmd.payload['field'];
      final raw = cmd.payload['value'];
      final String? value = switch (field) {
        'notes' => _notesOf(raw),
        'place' => raw == null ? null : placeOfPayload({'place': raw}),
        'subtasks' => raw == null ? null : await subtasksOfPayload(db, taskId, raw),
        _ => throw DomainRejection('bad field'),
      };
      final before = switch (field) {
        'notes' => series ? sNotes : notes,
        'place' => series ? sPlace : place,
        _ => series ? sSubtasks : subtasks,
      };
      if (before == value) throw DomainRejection('nothing changes');
      switch ((field, series)) {
        case ('notes', true):
          sNotes = value;
        case ('notes', false):
          notes = value;
        case ('place', true):
          sPlace = value;
        case ('place', false):
          place = value;
        case (_, true):
          sSubtasks = value;
        case (_, false):
          subtasks = value;
      }
      change = {'field': field, 'set': value != null, if (series) 'series': true};
    default:
      throw DomainRejection('unknown op: $op');
  }

  Future<void> outbox(String kind, String rowId, int? base, Object row) => db.into(db.outbox).insert(OutboxCompanion.insert(
        operationId: cmd.operationId,
        entityId: rowId,
        entityType: kind,
        workspaceId: cmd.workspaceId,
        actorId: cmd.actor.toString(),
        operationType: base == null ? 'create' : 'update',
        baseVersion: Value(base),
        payload: jsonEncode(row),
        createdAt: now,
      ));
  if (series) {
    final row = SeriesVariationRow(
      id: sid,
      workspaceId: cmd.workspaceId,
      ownerId: task.ownerId,
      version: (sExisting?.version ?? 0) + 1,
      createdAt: sExisting?.createdAt ?? now,
      updatedAt: now,
      changedBy: cmd.actor.toString(),
      taskId: taskId,
      extraId: extraId,
      notes: sNotes,
      place: sPlace,
      items: sItems,
      subtasks: sSubtasks,
    );
    await db.into(db.seriesVariations).insertOnConflictUpdate(row.toCompanion(false));
    await outbox('seriesVariation', sid, sExisting?.version, row.toJson());
  } else {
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
      notes: notes,
      place: place,
      subtasks: subtasks,
      doneSubtasks: doneSubtasks,
    );
    await db.into(db.timeChecklists).insertOnConflictUpdate(row.toCompanion(false));
    await outbox('timeChecklist', id, existing?.version, row.toJson());
  }
  // The task (aggregate) moves forward, as with its ticks.
  await (db.update(db.tasks)..where((t) => t.id.equals(taskId)))
      .write(TasksCompanion(version: Value(newVersion.value), updatedAt: Value(now)));
  final time = series ? sid : id;
  return HandlerOutcome(
    entityId: taskId,
    operationType: 'update',
    changeSet: {'id': taskId, 'time': time, ...change},
    events: [DomainEvent('TimeChecklistChanged', {'id': taskId, 'time': time})],
  );
}
