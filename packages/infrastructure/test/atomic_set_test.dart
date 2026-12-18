@Tags(['ff-arch-06'])
library;

// FF-ARCH-06 (LF-INV-GOV-003, GS-06/07): EVERY mutation command handler writes
// the atomic set (aggregate + audit + outbox + event log + dedupe) in ONE
// transaction. Table-driven over every handler operation, with fault
// injection after the handler ran: a failure must leave nothing behind.
//
// HANDLER REGISTRY: tools/fitness/ff_arch_06_09.dart fails CI if a class
// implementing CommandHandler under lib/ is missing from the list below, so a
// new handler cannot skip this test.
//   handlers covered: TaskCommandHandler, ProfileCommandHandler,
//                     ProfileRestoreHandler, EventCommandHandler,
//                     CalendarCommandHandler, FocusCommandHandler,
//                     MeasurementCommandHandler, PeriodCloseHandler,
//                     GoalCommandHandler, ListCommandHandler,
//                     WorkspaceSettingsCommandHandler, SyncApplyHandler,
//                     SyncSetupHandler, SyncReviewHandler,
//                     SpaceMoveHandler, MemberCardHandler,
//                     DocumentCommandHandler, AiSessionHandler,
//                     AiProposalHandler, AiApprovedChangeHandler,
//                     ShelfCommandHandler
import 'package:application/application.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:test/test.dart';
import 'package:time_kernel/time_kernel.dart' as tk;

/// Runs the real handler, then fails: simulates a crash after the handler
/// wrote the aggregate but before the transaction committed.
class _FailAfterApply implements CommandHandler {
  _FailAfterApply(this.inner);
  final CommandHandler inner;
  @override
  String get entityType => inner.entityType;
  @override
  Future<Version?> currentVersion(TxContext tx, Command cmd) =>
      inner.currentVersion(tx, cmd);
  @override
  Future<HandlerOutcome> apply(TxContext tx, Command cmd, Version v) async {
    await inner.apply(tx, cmd, v);
    throw StateError('injected failure after apply');
  }
}

void main() {
  late AppDatabase db;
  late DriftCommandGateway gw;
  late String profileId;
  late String wsId;
  late String emptyExport; // the profile before any task: restoring it trashes them
  var n = 0;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db));
    final p = await ProfileStore(db).ensureFirstProfile();
    profileId = p.profileId.value;
    wsId = p.activeWorkspaceId.value;
    emptyExport = await ProfileExport.build(db);
    n = 0;
  });
  tearDown(() => db.close());

  Future<int> count(Iterable<Future<List<Object?>>> parts) async {
    var total = 0;
    for (final p in parts) {
      total += (await p).length;
    }
    return total;
  }

  Future<List<int>> governance(String? opId) async {
    Future<int> c(Future<List<Object?>> f) async => (await f).length;
    return [
      await c(opId == null
          ? db.select(db.auditLog).get()
          : (db.select(db.auditLog)..where((r) => r.operationId.equals(opId))).get()),
      await c(opId == null
          ? db.select(db.outbox).get()
          : (db.select(db.outbox)..where((r) => r.operationId.equals(opId))).get()),
      await c(opId == null
          ? db.select(db.eventLog).get()
          : (db.select(db.eventLog)..where((r) => r.operationId.equals(opId))).get()),
      await c(opId == null
          ? db.select(db.opDedupe).get()
          : (db.select(db.opDedupe)..where((r) => r.operationId.equals(opId))).get()),
    ];
  }

  /// The version of every record, by "kind|id".
  Future<Map<String, int>> versions() async => {
        for (final k in recordKinds)
          for (final r in await k.readAll(db)) '${k.name}|${r['id']}': r['version'] as int,
      };

  Future<String> aggregates() async => [
        for (final r in await db.select(db.tasks).get()) r.toJson(),
        for (final r in await db.select(db.profiles).get()) r.toJson(),
        for (final r in await db.select(db.restoreSnapshots).get()) r.toJson(),
        for (final k in recordKinds) ...await k.readAll(db),
      ].toString();

  final eventSchedule = scheduleFieldsJson('event', 'e1',
      tk.ScheduleSpec(
          start: tk.TimedPoint(ZonedWallClock(LocalDate(2026, 11, 9), TimeOfDayValue(9, 0), 'UTC')),
          end: tk.TimedPoint(ZonedWallClock(LocalDate(2026, 11, 9), TimeOfDayValue(10, 0), 'UTC'))),
      const tk.RecurrenceRule(frequency: tk.Frequency.weekly));

  final weeklySchedule = scheduleFieldsJson('task', 't1',
      tk.ScheduleSpec(start: tk.DatePoint(LocalDate(2026, 11, 9))),
      const tk.RecurrenceRule(frequency: tk.Frequency.weekly));

  // P06c E1 (ADR-0095): one extra time, as a schedule's columns.
  Map<String, Object?> extraTime(String subject, String id) => scheduleFieldsJson(subject, id,
      tk.ScheduleSpec(
          start: tk.TimedPoint(ZonedWallClock(LocalDate(2026, 11, 10), TimeOfDayValue(13, 0), 'UTC')),
          end: tk.TimedPoint(ZonedWallClock(LocalDate(2026, 11, 10), TimeOfDayValue(14, 0), 'UTC'))),
      null);
  // P06c E3 (ADR-0097): an extra time that repeats weekly (Tuesdays, 10 Nov on).
  Map<String, Object?> repeatingExtra(String subject, String id) => scheduleFieldsJson(subject, id,
      tk.ScheduleSpec(
          start: tk.TimedPoint(ZonedWallClock(LocalDate(2026, 11, 10), TimeOfDayValue(13, 0), 'UTC')),
          end: tk.TimedPoint(ZonedWallClock(LocalDate(2026, 11, 10), TimeOfDayValue(14, 0), 'UTC'))),
      const tk.RecurrenceRule(frequency: tk.Frequency.weekly));
  Future<int> versionOf(String table, String id) async => switch (table) {
        'task' => (await (db.select(db.tasks)..where((t) => t.id.equals(id))).getSingle()).version,
        'event' => (await (db.select(db.events)..where((t) => t.id.equals(id))).getSingle()).version,
        'calendar' => (await (db.select(db.calendars)..where((t) => t.id.equals(id))).getSingle()).version,
        'focusSession' => (await (db.select(db.focusSessions)..where((t) => t.id.equals(id))).getSingle()).version,
        'goal' => (await (db.select(db.goals)..where((t) => t.id.equals(id))).getSingle()).version,
        'document' => (await (db.select(db.documents)..where((t) => t.id.equals(id))).getSingle()).version,
        'aiSession' => (await (db.select(db.aiSessions)..where((t) => t.id.equals(id))).getSingle()).version,
        'aiProposal' => (await (db.select(db.aiProposals)..where((t) => t.id.equals(id))).getSingle()).version,
        'taskList' => (await (db.select(db.taskLists)..where((t) => t.id.equals(id))).getSingle()).version,
        'documentFolder' => (await (db.select(db.documentFolders)..where((t) => t.id.equals(id))).getSingle()).version,
        'sketch' => (await (db.select(db.sketchDocuments)..where((t) => t.id.equals(id))).getSingle()).version,
        'workspaceSettings' => (await (db.select(db.workspaceSettings)..where((t) => t.id.equals(id))).getSingle()).version,
        _ => (await (db.select(db.profiles)..where((t) => t.id.equals(id))).getSingle()).version,
      };

  /// One handler operation: how to build its command.
  final taskHandler = TaskCommandHandler();
  const moveTaskHandler = SpaceMoveHandler('task');
  const moveDocHandler = SpaceMoveHandler('document');
  const cardHandler = MemberCardHandler();
  const profileHandler = ProfileCommandHandler();
  const restoreHandler = ProfileRestoreHandler();
  const eventHandler = EventCommandHandler();
  const calendarHandler = CalendarCommandHandler();
  const focusHandler = FocusCommandHandler();
  const listHandler = ListCommandHandler();
  const folderHandler = DocumentFolderCommandHandler();
  // S5-2 (ADR-0150): a sketch's entry and content; its file is in the store.
  final sketchDocHandler = DocumentCommandHandler(sketchFileExists: (_) async => true);
  final sketchHandler = SketchCommandHandler(fileExists: (_) async => true);
  final skchA = 'sha256:${'a' * 64}';
  final skchB = 'sha256:${'b' * 64}';
  final skchC = 'sha256:${'c' * 64}';
  final skchD = 'sha256:${'d' * 64}';
  const measurementHandler = MeasurementCommandHandler();
  const closeHandler = PeriodCloseHandler();
  const goalHandler = GoalCommandHandler();
  const docHandler = DocumentCommandHandler();
  final docBody = DocumentBody([DocBlock('b1', BlockType.paragraph, runs: [TextRun('Hello')])]).encode();
  const settingsHandler = WorkspaceSettingsCommandHandler();
  const syncHandler = SyncApplyHandler();
  const setupHandler = SyncSetupHandler();
  const reviewHandler = SyncReviewHandler();
  // P06 T3 (ADR-0082): the assistant's history, and an approved change (the
  // versions it holds are t1's when the proposal is made, below).
  const aiSessionHandler = AiSessionHandler();
  // P06b W6 (ADR-0094): archive, restore from the trash, delete for good.
  const shelfTask = ShelfCommandHandler('task');
  const shelfList = ShelfCommandHandler('taskList');
  const shelfEvent = ShelfCommandHandler('event');
  const shelfDoc = ShelfCommandHandler('document');
  const aiProposalHandler = AiProposalHandler();
  final aiVersions = <RecordRef, int>{};
  final approvedHandler = AiApprovedChangeHandler(taskHandler, proposalId: 'ap1', changeId: 'c1', versions: aiVersions);
  String aiChanges() => encodeAiChanges([
        for (final (id, type, args) in [
          ('c1', 'RenameTask', {'id': 't1', 'title': 'A3'}),
          ('c2', 'SetTaskNotes', {'id': 't1', 'notes': 'Call first'}),
        ])
          AiChangeRecord(ProposedChange(id: id, commandType: type, arguments: args, versions: aiVersions, summary: id)),
      ]);
  // P04 T3: a pulled task, as the sync engine applies it.
  Map<String, Object?> pulledTask() => {
        'id': 'ts1', 'workspaceId': wsId, 'ownerId': profileId, 'version': 3,
        'createdAt': 1794000000000, 'updatedAt': 1794000000000, 'deletedAt': null, 'deletedBy': null,
        'title': 'From another device', 'status': 'todo', 'isImportant': false, 'taskListId': null,
        'parentTaskId': null, 'sortOrder': 0, 'targetType': null, 'targetMin': null, 'targetMax': null,
        'unit': null, 'completionPolicy': 'manual', 'targetAggregation': 'sum', 'isHabit': false,
        'trackedSince': null, 'tags': '[]', 'notes': null, 'colorIndex': null, 'orderKey': 'a5',
      };

  // P04b T8: a shared space of the store, and a command of its member.
  const sharedWs = '30000000-0000-4000-8000-0000000000aa';
  Command memberCommand(String type, Map<String, Object?> payload, {String? opId}) => Command(
        operationId: opId ?? 'op-${n++}',
        actor: const ActorRef(ActorKind.member, 'acc'),
        workspaceId: sharedWs,
        type: type,
        payload: payload,
        issuedAt: Instant.now(),
      );

  Command command(String type, Map<String, Object?> payload,
          {String? opId, Version? expected, String? workspace}) =>
      Command(
        operationId: opId ?? 'op-${n++}',
        actor: ActorRef(ActorKind.owner, profileId),
        workspaceId: workspace ?? wsId,
        type: type,
        payload: payload,
        expectedVersion: expected,
        issuedAt: Instant.now(),
      );

  // Each step: [label, handler, entity table, entity id, builder(version)].
  // Steps run in order against one database; every one is run twice: first
  // with an injected failure (must leave nothing), then for real (must write
  // the full set).
  late List<(String, CommandHandler, String, String, Command Function(Version?, String))> steps;
  setUp(() {
    steps = [
      ('task.create', taskHandler, 'task', 't1',
          (v, op) => command('CreateTask', {'op': 'create', 'id': 't1', 'title': 'A'}, opId: op, expected: v)),
      ('task.create(sub)', taskHandler, 'task', 't2',
          (v, op) => command('CreateTask', {'op': 'create', 'id': 't2', 'title': 'B', 'parentId': 't1'}, opId: op, expected: v)),
      ('task.rename', taskHandler, 'task', 't1',
          (v, op) => command('RenameTask', {'op': 'rename', 'id': 't1', 'title': 'A2'}, opId: op, expected: v)),
      ('task.reparent', taskHandler, 'task', 't2',
          (v, op) => command('ReparentTask', {'op': 'reparent', 'id': 't2', 'newParentId': null}, opId: op, expected: v)),
      ('task.complete', taskHandler, 'task', 't1',
          (v, op) => command('CompleteTaskOnly', {'op': 'complete', 'id': 't1', 'cascade': 'parentOnly'}, opId: op, expected: v)),
      ('task.reopen', taskHandler, 'task', 't1',
          (v, op) => command('ReopenTask', {'op': 'reopen', 'id': 't1'}, opId: op, expected: v)),
      ('task.create(sub2)', taskHandler, 'task', 't3',
          (v, op) => command('CreateTask', {'op': 'create', 'id': 't3', 'title': 'C', 'parentId': 't1'}, opId: op, expected: v)),
      ('task.complete(all)', taskHandler, 'task', 't1',
          (v, op) => command('CompleteTaskWithDescendants', {'op': 'complete', 'id': 't1', 'cascade': 'all'}, opId: op, expected: v)),
      // P02 T4: schedule ops on t1 (weekly from 2026-11-09).
      ('task.setSchedule', taskHandler, 'task', 't1',
          (v, op) => command('SetTaskSchedule', {'op': 'setSchedule', 'id': 't1', 'schedule': weeklySchedule}, opId: op, expected: v)),
      ('task.setException', taskHandler, 'task', 't1',
          (v, op) => command('SkipOccurrence', {'op': 'setException', 'id': 't1', 'originalDate': '2026-11-16', 'kind': 'skip'}, opId: op, expected: v)),
      ('task.clearException', taskHandler, 'task', 't1',
          (v, op) => command('ClearOccurrenceChange', {'op': 'clearException', 'id': 't1', 'originalDate': '2026-11-16'}, opId: op, expected: v)),
      ('task.setOccurrenceDone', taskHandler, 'task', 't1',
          (v, op) => command('CompleteOccurrence', {'op': 'setOccurrenceDone', 'id': 't1', 'originalDate': '2026-11-23', 'done': true}, opId: op, expected: v)),
      // P03 T4: habit, target, completion, measurements and a closed period
      // (t1 repeats weekly from Monday 2026-11-09).
      ('task.setHabit', taskHandler, 'task', 't1',
          (v, op) => command('SetTaskHabit', {'op': 'setHabit', 'id': 't1', 'isHabit': true, 'today': '2026-11-11'}, opId: op, expected: v)),
      ('task.setTarget', taskHandler, 'task', 't1',
          (v, op) => command('SetTaskTarget', {'op': 'setTarget', 'id': 't1', 'target': {'type': 'atLeast', 'min': 3, 'unit': 'times'}, 'today': '2026-11-11'}, opId: op, expected: v)),
      ('task.setCompletion', taskHandler, 'task', 't1',
          (v, op) => command('SetTaskCompletion', {'op': 'setCompletion', 'id': 't1', 'policy': 'automatic'}, opId: op, expected: v)),
      ('measurement.record', measurementHandler, 'measurement', 'm1',
          (v, op) => command('RecordMeasurement', {'op': 'record', 'id': 'm1', 'taskId': 't1', 'value': 2, 'date': '2026-11-10', 'today': '2026-11-11'}, opId: op, expected: v)),
      ('measurement.correct', measurementHandler, 'measurement', 'm2',
          (v, op) => command('CorrectMeasurement', {'op': 'correct', 'id': 'm2', 'supersedesId': 'm1', 'value': 4, 'today': '2026-11-11'}, opId: op, expected: v)),
      ('period.close', closeHandler, 'periodResult', 'task:t1@2026-11-09#period',
          (v, op) => command('ClosePeriod', {'op': 'close', 'id': 'task:t1@2026-11-09#period', 'taskId': 't1', 'today': '2026-11-20'}, opId: op, expected: v)),
      ('measurement.record(closed)', measurementHandler, 'measurement', 'm3',
          (v, op) => command('RecordMeasurement', {'op': 'record', 'id': 'm3', 'taskId': 't1', 'value': 1, 'date': '2026-11-12', 'today': '2026-11-20', 'confirmClosed': true}, opId: op, expected: v)),
      ('task.setCompletion(manual)', taskHandler, 'task', 't1',
          (v, op) => command('SetTaskCompletion', {'op': 'setCompletion', 'id': 't1', 'policy': 'manual'}, opId: op, expected: v)),
      // P02 T7: reminders (two, then one: writes and a tombstone).
      ('task.setReminders', taskHandler, 'task', 't1',
          (v, op) => command('SetTaskReminders', {'op': 'setReminders', 'id': 't1', 'reminders': [{'before': 10}, {'before': 60}]}, opId: op, expected: v)),
      ('task.setReminders(shrink)', taskHandler, 'task', 't1',
          (v, op) => command('SetTaskReminders', {'op': 'setReminders', 'id': 't1', 'reminders': [{'at': 1794000000000}]}, opId: op, expected: v)),
      ('task.clearSchedule', taskHandler, 'task', 't1',
          (v, op) => command('ClearTaskSchedule', {'op': 'clearSchedule', 'id': 't1'}, opId: op, expected: v)),
      // P02 T5: calendars and events.
      ('calendar.create', calendarHandler, 'calendar', 'c1',
          (v, op) => command('CreateCalendar', {'op': 'create', 'id': 'c1', 'name': 'Work'}, opId: op, expected: v)),
      ('calendar.update', calendarHandler, 'calendar', 'c1',
          (v, op) => command('UpdateCalendar', {'op': 'update', 'id': 'c1', 'name': 'Office'}, opId: op, expected: v)),
      ('event.create', eventHandler, 'event', 'e1',
          (v, op) => command('CreateEvent', {'op': 'create', 'id': 'e1', 'title': 'Meet', 'calendarId': 'c1', 'schedule': eventSchedule}, opId: op, expected: v)),
      ('event.update', eventHandler, 'event', 'e1',
          (v, op) => command('UpdateEvent', {'op': 'update', 'id': 'e1', 'title': 'Meet 2', 'calendarId': 'c1', 'schedule': eventSchedule}, opId: op, expected: v)),
      ('event.setException', eventHandler, 'event', 'e1',
          (v, op) => command('CancelEventOccurrence', {'op': 'setException', 'id': 'e1', 'originalDate': '2026-11-16', 'kind': 'cancel'}, opId: op, expected: v)),
      ('event.clearException', eventHandler, 'event', 'e1',
          (v, op) => command('ClearEventOccurrenceChange', {'op': 'clearException', 'id': 'e1', 'originalDate': '2026-11-16'}, opId: op, expected: v)),
      ('event.setReminders', eventHandler, 'event', 'e1',
          (v, op) => command('SetEventReminders', {'op': 'setReminders', 'id': 'e1', 'reminders': [{'before': 15}]}, opId: op, expected: v)),
      ('event.setCancelled', eventHandler, 'event', 'e1',
          (v, op) => command('CancelEvent', {'op': 'setCancelled', 'id': 'e1', 'cancelled': true}, opId: op, expected: v)),
      ('event.trash', eventHandler, 'event', 'e1',
          (v, op) => command('TrashEvent', {'op': 'trash', 'id': 'e1'}, opId: op, expected: v)),
      ('event.restore', eventHandler, 'event', 'e1',
          (v, op) => command('RestoreEvent', {'op': 'restore', 'id': 'e1'}, opId: op, expected: v)),
      // P03 T5: goals, milestones and links (t1 and e1 are live here).
      ('goal.create', goalHandler, 'goal', 'g1',
          (v, op) => command('CreateProject', {'op': 'create', 'id': 'g1', 'kind': 'project', 'title': 'Move', 'startDate': '2026-11-01'}, opId: op, expected: v)),
      ('goal.update', goalHandler, 'goal', 'g1',
          (v, op) => command('UpdateGoal', {'op': 'update', 'id': 'g1', 'title': 'Move house', 'targetDate': '2026-12-31'}, opId: op, expected: v)),
      ('goal.addMilestone', goalHandler, 'goal', 'g1',
          (v, op) => command('AddMilestone', {'op': 'addMilestone', 'id': 'g1', 'milestoneId': 'ms1', 'title': 'Pack'}, opId: op, expected: v)),
      ('goal.updateMilestone', goalHandler, 'goal', 'g1',
          (v, op) => command('UpdateMilestone', {'op': 'updateMilestone', 'id': 'g1', 'milestoneId': 'ms1', 'title': 'Pack all'}, opId: op, expected: v)),
      ('goal.setMilestoneDone', goalHandler, 'goal', 'g1',
          (v, op) => command('CompleteMilestone', {'op': 'setMilestoneDone', 'id': 'g1', 'milestoneId': 'ms1', 'done': true}, opId: op, expected: v)),
      ('goal.link(task)', goalHandler, 'goal', 'g1',
          (v, op) => command('LinkToGoal', {'op': 'link', 'id': 'g1', 'itemType': 'task', 'itemId': 't1'}, opId: op, expected: v)),
      ('goal.link(event)', goalHandler, 'goal', 'g1',
          (v, op) => command('LinkToGoal', {'op': 'link', 'id': 'g1', 'itemType': 'event', 'itemId': 'e1'}, opId: op, expected: v)),
      ('goal.unlink', goalHandler, 'goal', 'g1',
          (v, op) => command('UnlinkFromGoal', {'op': 'unlink', 'id': 'g1', 'itemType': 'event', 'itemId': 'e1'}, opId: op, expected: v)),
      ('goal.removeMilestone', goalHandler, 'goal', 'g1',
          (v, op) => command('RemoveMilestone', {'op': 'removeMilestone', 'id': 'g1', 'milestoneId': 'ms1'}, opId: op, expected: v)),
      ('goal.setStatus', goalHandler, 'goal', 'g1',
          (v, op) => command('SetGoalStatus', {'op': 'setStatus', 'id': 'g1', 'status': 'archived'}, opId: op, expected: v)),
      ('goal.trash', goalHandler, 'goal', 'g1',
          (v, op) => command('TrashGoal', {'op': 'trash', 'id': 'g1'}, opId: op, expected: v)),
      ('goal.restore', goalHandler, 'goal', 'g1',
          (v, op) => command('RestoreGoal', {'op': 'restore', 'id': 'g1'}, opId: op, expected: v)),
      // P05a T3 (ADR-0068): documents, their revisions and links (t1 live).
      ('document.create', docHandler, 'document', 'd1',
          (v, op) => command('CreateDocument',
              {'op': 'create', 'id': 'd1', 'title': 'Notes', 'revisionId': 'dr1', 'firstBlockId': 'b1'}, opId: op, expected: v)),
      ('documentSub.create', docHandler, 'document', 'd2',
          (v, op) => command('CreateDocument',
              {'op': 'create', 'id': 'd2', 'title': 'Sub', 'parentId': 'd1', 'revisionId': 'dr2', 'firstBlockId': 'b1'},
              opId: op, expected: v)),
      ('document.save', docHandler, 'document', 'd1',
          (v, op) => command('SaveDocument',
              {'op': 'save', 'id': 'd1', 'revisionId': 'dr3', 'title': 'Notes', 'body': docBody, 'deviceId': 'dev'},
              opId: op, expected: v)),
      ('document.restoreRevision', docHandler, 'document', 'd1',
          (v, op) => command('RestoreDocumentRevision',
              {'op': 'restoreRevision', 'id': 'd1', 'revisionId': 'dr4', 'fromRevisionId': 'dr1'}, opId: op, expected: v)),
      ('document.move', docHandler, 'document', 'd2',
          (v, op) => command('MoveDocument', {'op': 'move', 'id': 'd2', 'parentId': null, 'afterId': null}, opId: op, expected: v)),
      ('document.link', docHandler, 'document', 'd1',
          (v, op) => command('LinkDocument', {'op': 'link', 'id': 'd1', 'itemType': 'task', 'itemId': 't1'}, opId: op, expected: v)),
      ('document.unlink', docHandler, 'document', 'd1',
          (v, op) => command('UnlinkDocument', {'op': 'unlink', 'id': 'd1', 'itemType': 'task', 'itemId': 't1'}, opId: op, expected: v)),
      ('document.move(under)', docHandler, 'document', 'd2',
          (v, op) => command('MoveDocument', {'op': 'move', 'id': 'd2', 'parentId': 'd1'}, opId: op, expected: v)),
      ('document.trash', docHandler, 'document', 'd1',
          (v, op) => command('TrashDocument', {'op': 'trash', 'id': 'd1'}, opId: op, expected: v)),
      ('document.restore', docHandler, 'document', 'd1',
          (v, op) => command('RestoreDocument', {'op': 'restore', 'id': 'd1'}, opId: op, expected: v)),
      // S5-2 (ADR-0150): a sketch: its entry, its content and first revision in
      // one command; saves and a restore of a revision; trashed and back.
      ('sketch.create', sketchDocHandler, 'document', 'sk1',
          (v, op) => command('CreateDocument', {
                'op': 'create', 'id': 'sk1', 'title': 'Plan', 'revisionId': 'dr-sk1', 'firstBlockId': 'b1',
                'sketch': {'file': {'hash': skchA, 'size': 10}, 'revisionId': 'sr1'},
              }, opId: op, expected: v)),
      ('sketch.save', sketchHandler, 'sketch', 'sk1',
          (v, op) => command('SaveSketch', {
                'op': 'save', 'id': 'sk1', 'revisionId': 'sr2', 'file': {'hash': skchB, 'size': 11}, 'reason': 'autosave', 'deviceId': 'dev',
              }, opId: op, expected: v)),
      ('sketch.restoreRevision', sketchHandler, 'sketch', 'sk1',
          (v, op) => command('RestoreSketchRevision',
              {'op': 'restoreRevision', 'id': 'sk1', 'revisionId': 'sr3', 'fromRevisionId': 'sr1'}, opId: op, expected: v)),
      // S5-3b (ADR-0152): two more autosaves, then the history is trimmed to the latest one.
      ('sketch.save(autosave 2)', sketchHandler, 'sketch', 'sk1',
          (v, op) => command('SaveSketch', {
                'op': 'save', 'id': 'sk1', 'revisionId': 'sr4', 'file': {'hash': skchC, 'size': 12}, 'reason': 'autosave',
              }, opId: op, expected: v)),
      ('sketch.save(autosave 3)', sketchHandler, 'sketch', 'sk1',
          (v, op) => command('SaveSketch', {
                'op': 'save', 'id': 'sk1', 'revisionId': 'sr5', 'file': {'hash': skchD, 'size': 13}, 'reason': 'autosave',
              }, opId: op, expected: v)),
      ('sketch.prune', sketchHandler, 'sketch', 'sk1',
          (v, op) => command('PruneSketchHistory', {'op': 'prune', 'id': 'sk1', 'keep': 1, 'maxAgeDays': 30}, opId: op, expected: v)),
      ('sketch.trash', docHandler, 'document', 'sk1',
          (v, op) => command('TrashDocument', {'op': 'trash', 'id': 'sk1'}, opId: op, expected: v)),
      ('sketch.restore', docHandler, 'document', 'sk1',
          (v, op) => command('RestoreDocument', {'op': 'restore', 'id': 'sk1'}, opId: op, expected: v)),
      // P06 T3 (ADR-0082): a session, a message, a proposal on t1, a change
      // dismissed, one approved (the task renamed and the proposal marked in
      // one commit), the session trashed with its history and back.
      ('aiSession.create', aiSessionHandler, 'aiSession', 'as1',
          (v, op) => command('StartAiSession', {'op': 'create', 'id': 'as1', 'title': 'Plan', 'purpose': 'planDay'},
              opId: op, expected: v)),
      ('aiSession.rename', aiSessionHandler, 'aiSession', 'as1',
          (v, op) => command('RenameAiSession', {'op': 'rename', 'id': 'as1', 'title': 'Plan Monday'}, opId: op, expected: v)),
      ('aiSession.addMessage', aiSessionHandler, 'aiSession', 'as1',
          (v, op) => command('AddAiMessage',
              {'op': 'addMessage', 'id': 'as1', 'messageId': 'am1', 'role': 'person', 'text': 'Plan my day'},
              opId: op, expected: v)),
      ('aiSession.addProposal', aiSessionHandler, 'aiSession', 'as1',
          (v, op) => command('AddAiProposal', {
                'op': 'addProposal', 'id': 'as1', 'proposalId': 'ap1', 'messageId': 'am1', 'model': 'qwen3.5-2b',
                'site': 'device', 'changes': aiChanges(),
              }, opId: op, expected: v)),
      ('aiProposal.record', aiProposalHandler, 'aiProposal', 'ap1',
          (v, op) => command('RecordAiChange', {'op': 'record', 'id': 'ap1', 'changeId': 'c2', 'status': 'dismissed'},
              opId: op, expected: v)),
      ('aiChange.approve', approvedHandler, 'task', 't1',
          (v, op) => command('RenameTask', {'op': 'rename', 'id': 't1', 'title': 'A3'}, opId: op, expected: v)),
      ('aiSession.trash', aiSessionHandler, 'aiSession', 'as1',
          (v, op) => command('TrashAiSession', {'op': 'trash', 'id': 'as1'}, opId: op, expected: v)),
      ('aiSession.restore', aiSessionHandler, 'aiSession', 'as1',
          (v, op) => command('RestoreAiSession', {'op': 'restore', 'id': 'as1'}, opId: op, expected: v)),
      // P03 T3: focus sessions (s3 is made untrustworthy before it is marked).
      ('focus.start', focusHandler, 'focusSession', 's1',
          (v, op) => command('StartFocusSession', {'op': 'start', 'id': 's1', 'mode': 'stopwatch'}, opId: op, expected: v)),
      ('focus.pause', focusHandler, 'focusSession', 's1',
          (v, op) => command('PauseFocusSession', {'op': 'pause', 'id': 's1'}, opId: op, expected: v)),
      ('focus.resume', focusHandler, 'focusSession', 's1',
          (v, op) => command('ResumeFocusSession', {'op': 'resume', 'id': 's1'}, opId: op, expected: v)),
      ('focus.end(count)', focusHandler, 'focusSession', 's1',
          (v, op) => command('EndFocusSession', {'op': 'end', 'id': 's1', 'count': true}, opId: op, expected: v)),
      ('focus.start(pomodoro)', focusHandler, 'focusSession', 's2',
          (v, op) => command('StartFocusSession', {'op': 'start', 'id': 's2', 'mode': 'pomodoro', 'plannedMs': 1500000}, opId: op, expected: v)),
      ('focus.cancel', focusHandler, 'focusSession', 's2',
          (v, op) => command('CancelFocusSession', {'op': 'cancel', 'id': 's2'}, opId: op, expected: v)),
      ('focus.start(s3)', focusHandler, 'focusSession', 's3',
          (v, op) => command('StartFocusSession', {'op': 'start', 'id': 's3', 'mode': 'stopwatch'}, opId: op, expected: v)),
      ('focus.markUnrecoverable', focusHandler, 'focusSession', 's3',
          (v, op) => command('MarkFocusSessionUnrecoverable', {'op': 'markUnrecoverable', 'id': 's3', 'cause': 'untrusted'}, opId: op, expected: v)),
      // P04 T3: a page of pulled changes, applied as one command.
      ('sync.apply', syncHandler, 'syncBatch', wsId,
          (v, op) => command(syncApplyAction, {
                'op': 'apply', 'id': wsId, 'cursor': 7,
                'changes': [{'kind': 'task', 'mode': 'remote', 'row': pulledTask(), 'serverId': 'f' * 64}],
                'reviews': [{'kind': 'task', 'recordId': 'ts1', 'field': 'notes', 'kept': 'a', 'other': 'b', 'reason': 'changedOnBoth'}],
              }, opId: op, expected: v)),
      // P03 UX U2: lists, moves and colours (t2 is top-level, e1 live).
      ('list.create', listHandler, 'taskList', 'l1',
          (v, op) => command('CreateList', {'op': 'create', 'id': 'l1', 'title': 'Work', 'colorIndex': 1}, opId: op, expected: v)),
      ('list2.create', listHandler, 'taskList', 'l2',
          (v, op) => command('CreateList', {'op': 'create', 'id': 'l2', 'title': 'Home'}, opId: op, expected: v)),
      // UX28 (ADR-0144): a folder of documents, and one with a document in it to the trash.
      ('folder.create', folderHandler, 'documentFolder', 'df1',
          (v, op) => command('CreateDocumentFolder', {'op': 'create', 'id': 'df1', 'title': 'Work'}, opId: op, expected: v)),
      ('folder.rename', folderHandler, 'documentFolder', 'df1',
          (v, op) => command('RenameDocumentFolder', {'op': 'rename', 'id': 'df1', 'title': 'Job'}, opId: op, expected: v)),
      ('folder.trash', folderHandler, 'documentFolder', 'df1',
          (v, op) => command('TrashDocumentFolder', {'op': 'trash', 'id': 'df1'}, opId: op, expected: v)),
      ('folder.restore', folderHandler, 'documentFolder', 'df1',
          (v, op) => command('RestoreDocumentFolder', {'op': 'restore', 'id': 'df1'}, opId: op, expected: v)),
      ('list.rename', listHandler, 'taskList', 'l1',
          (v, op) => command('RenameList', {'op': 'rename', 'id': 'l1', 'title': 'Office'}, opId: op, expected: v)),
      ('list.setColor', listHandler, 'taskList', 'l1',
          (v, op) => command('SetListColor', {'op': 'setColor', 'id': 'l1', 'colorIndex': 4}, opId: op, expected: v)),
      ('list.move', listHandler, 'taskList', 'l2',
          (v, op) => command('MoveList', {'op': 'move', 'id': 'l2', 'afterId': null}, opId: op, expected: v)),
      ('task.move', taskHandler, 'task', 't2',
          (v, op) => command('MoveTask', {'op': 'move', 'id': 't2', 'listId': 'l1'}, opId: op, expected: v)),
      ('task.setNotes', taskHandler, 'task', 't2',
          (v, op) => command('SetTaskNotes', {'op': 'setNotes', 'id': 't2', 'notes': 'Bring the forms'}, opId: op, expected: v)),
      ('task.setColor', taskHandler, 'task', 't2',
          (v, op) => command('SetTaskColor', {'op': 'setColor', 'id': 't2', 'colorIndex': 9}, opId: op, expected: v)),
      ('event.move', eventHandler, 'event', 'e1',
          (v, op) => command('MoveEvent', {'op': 'move', 'id': 'e1', 'listId': 'l1', 'afterId': 't2'}, opId: op, expected: v)),
      ('event.setColor', eventHandler, 'event', 'e1',
          (v, op) => command('SetEventColor', {'op': 'setColor', 'id': 'e1', 'colorIndex': 0}, opId: op, expected: v)),
      ('list.trash', listHandler, 'taskList', 'l1',
          (v, op) => command('TrashList', {'op': 'trash', 'id': 'l1'}, opId: op, expected: v)),
      ('list.restore', listHandler, 'taskList', 'l1',
          (v, op) => command('RestoreList', {'op': 'restore', 'id': 'l1'}, opId: op, expected: v)),
      ('calendar.trash', calendarHandler, 'calendar', 'c1',
          (v, op) => command('TrashCalendar', {'op': 'trash', 'id': 'c1'}, opId: op, expected: v)),
      ('task.trash', taskHandler, 'task', 't2',
          (v, op) => command('TrashTask', {'op': 'trash', 'id': 't2'}, opId: op, expected: v)),
      ('task.trash(all)', taskHandler, 'task', 't1',
          (v, op) => command('TrashTaskWithSubtasks', {'op': 'trash', 'id': 't1', 'cascade': 'all'}, opId: op, expected: v)),
      ('profile.restore', restoreHandler, 'profile', profileId,
          (v, op) => command('RestoreProfile', {'op': 'restore', 'id': profileId, 'text': emptyExport, 'mode': 'overwrite'}, opId: op, expected: v)),
      ('profile.undoRestore', restoreHandler, 'profile', profileId,
          (v, op) => command('UndoRestoreProfile', {'op': 'undo', 'id': profileId}, opId: op, expected: v)),
      ('profile.bind', profileHandler, 'profile', profileId,
          (v, op) => command('BindAccount', {'op': 'bind', 'id': profileId, 'accountId': 'acc', 'provider': 'github', 'hasData': false, 'moveData': true}, opId: op, expected: v)),
      ('profile.signOut', profileHandler, 'profile', profileId,
          (v, op) => command('SignOut', {'op': 'signOut', 'id': profileId}, opId: op, expected: v)),
      ('profile.resume', profileHandler, 'profile', profileId,
          (v, op) => command('ResumeSession', {'op': 'resume', 'id': profileId, 'accountId': 'acc'}, opId: op, expected: v)),
      // P04b T8 (ADR-0060): showing a shared space of the store, a member's
      // command there ("changed by" in the same commit), and back.
      ('profile.switchSpace', profileHandler, 'profile', profileId,
          (v, op) => command('ShowSpace', {'op': 'switchSpace', 'id': profileId, 'workspaceId': sharedWs}, opId: op, expected: v)),
      ('task.create(member)', taskHandler, 'task', 'tm1',
          (v, op) => memberCommand('CreateTask', {'op': 'create', 'id': 'tm1', 'title': 'Ours'}, opId: op)),
      // P04b T12 (ADR-0064): the owner names the space; a task is assigned;
      // a personal task with its subtask moves in and back out (B3).
      ('spaceSettings.create', settingsHandler, 'workspaceSettings', sharedWs,
          (v, op) => memberCommand('NameSpace', {'op': 'setName', 'id': sharedWs, 'name': 'Family'}, opId: op)),
      // P04b T13 (ADR-0065): a member's name in the space.
      ('memberCard.create', cardHandler, 'memberCard', '$sharedWs:acc',
          (v, op) => memberCommand('NameMember',
              {'op': 'setName', 'id': '$sharedWs:acc', 'accountId': 'acc', 'name': 'Dien'}, opId: op)),
      ('task.assign', taskHandler, 'task', 'tm1',
          (v, op) => memberCommand('AssignTask', {'op': 'assign', 'id': 'tm1', 'assigneeId': 'acc'}, opId: op)),
      ('task.create(movable)', taskHandler, 'task', 'tmv',
          (v, op) => command('CreateTask', {'op': 'create', 'id': 'tmv', 'title': 'Move me'}, opId: op, expected: v)),
      ('task.create(movable sub)', taskHandler, 'task', 'tmv2',
          (v, op) => command('CreateTask', {'op': 'create', 'id': 'tmv2', 'title': 'And me', 'parentId': 'tmv'}, opId: op, expected: v)),
      ('space.moveIn', moveTaskHandler, 'task', 'tmv',
          (v, op) => memberCommand('MoveIntoSpace',
              {'op': 'move', 'id': 'tmv', 'from': wsId, 'expect': ['task:tmv:1', 'task:tmv2:1']}, opId: op)),
      ('space.moveOut', moveTaskHandler, 'task', 'tmv',
          (v, op) => command('MoveOutOfSpace',
              {'op': 'move', 'id': 'tmv', 'from': sharedWs, 'expect': ['task:tmv:2', 'task:tmv2:2']}, opId: op, expected: v)),
      // P05a T5 (ADR-0070): a document moves in and out with its history.
      ('document(movable).create', docHandler, 'document', 'dmv',
          (v, op) => command('CreateDocument',
              {'op': 'create', 'id': 'dmv', 'title': 'Move me', 'revisionId': 'drmv', 'firstBlockId': 'b1'}, opId: op, expected: v)),
      ('space.moveIn(document)', moveDocHandler, 'document', 'dmv',
          (v, op) => memberCommand('MoveIntoSpace',
              {'op': 'move', 'id': 'dmv', 'from': wsId, 'expect': ['document:dmv:1', 'documentRevision:drmv:1']}, opId: op)),
      ('space.moveOut(document)', moveDocHandler, 'document', 'dmv',
          (v, op) => command('MoveOutOfSpace',
              {'op': 'move', 'id': 'dmv', 'from': sharedWs, 'expect': ['document:dmv:2', 'documentRevision:drmv:2']},
              opId: op, expected: v)),
      ('profile.switchSpace(back)', profileHandler, 'profile', profileId,
          (v, op) => command('ShowSpace', {'op': 'switchSpace', 'id': profileId, 'workspaceId': wsId}, opId: op, expected: v)),
      // P03 UX U6 (U-D13); a setting of the workspace since P04 T1.
      ('workspaceSettings.create', settingsHandler, 'workspaceSettings', wsId,
          (v, op) => command('SetManualResults', {'op': 'setManualResults', 'id': wsId, 'value': 'tick'}, opId: op, expected: v)),
      ('workspaceSettings.setManualResults', settingsHandler, 'workspaceSettings', wsId,
          (v, op) => command('SetManualResults', {'op': 'setManualResults', 'id': wsId, 'value': 'target'}, opId: op, expected: v)),
      // P04 T5 (ADR-0058): closing "Changes to review" items on the
      // settings record: keeping, and taking the other value back.
      ('syncReview.keep', reviewHandler, 'syncReview', 'rv-keep',
          (v, op) => command(resolveSyncReviewAction, {'op': 'resolve', 'id': 'rv-keep', 'take': 'kept'}, opId: op, expected: v)),
      ('syncReview.takeOther', reviewHandler, 'syncReview', 'rv-other',
          (v, op) => command(resolveSyncReviewAction, {'op': 'resolve', 'id': 'rv-other', 'take': 'other'}, opId: op, expected: v)),
      // S5-4a (ADR-0157): a sketch changed on both devices: the review item
      // and the conflict copy of the drawing that gave way, in one commit;
      // then that drawing taken back, with its restore revision.
      ('sync.apply(sketch conflict)', syncHandler, 'syncBatch', wsId,
          (v, op) => command(syncApplyAction, {
                'op': 'apply', 'id': wsId, 'cursor': 8,
                'changes': const [],
                'reviews': [
                  {'kind': 'sketch', 'recordId': 'sk1', 'field': '*', 'kept': {'skch': skchD, 'skchSize': 13, 'assets': '[]'},
                   'other': {'skch': skchA, 'skchSize': 10, 'assets': '[]'}, 'reason': 'changedOnBoth'},
                ],
              }, opId: op, expected: v)),
      ('syncReview.takeOther(sketch)', reviewHandler, 'syncReview', 'rv-sketch',
          (v, op) => command(resolveSyncReviewAction, {'op': 'resolve', 'id': 'rv-sketch', 'take': 'other'}, opId: op, expected: v)),
      // P04 T4 (ADR-0057): turning sync off and on, joining the account's
      // workspace and undoing it (sync is on since 'sync.apply'). Last: the
      // join moves the workspace.
      ('syncSetup.turnOff', setupHandler, 'syncSetup', wsId,
          (v, op) => command(turnSyncOffAction, {'op': 'turnOff', 'id': wsId}, opId: op, expected: v)),
      ('syncSetup.turnOn', setupHandler, 'syncSetup', wsId,
          (v, op) => command(turnSyncOnAction, {'op': 'turnOn', 'id': wsId, 'deviceId': 'dev'}, opId: op, expected: v)),
      ('syncSetup.turnOff(2)', setupHandler, 'syncSetup', wsId,
          (v, op) => command(turnSyncOffAction, {'op': 'turnOff', 'id': wsId}, opId: op, expected: v)),
      ('syncSetup.join', setupHandler, 'syncSetup', wsId,
          (v, op) => command(joinSyncAction,
              {'op': 'join', 'id': wsId, 'accountWorkspaceId': 'w-acc', 'deviceId': 'dev', 'mode': 'merge'},
              opId: op, expected: v)),
      ('syncSetup.undoJoin', setupHandler, 'syncSetup', 'w-acc',
          (v, op) => command(undoSyncJoinAction, {'op': 'undoJoin', 'id': 'w-acc'}, opId: op, expected: v, workspace: 'w-acc')),
      // P06b W6 (ADR-0094): a task, a list, an event and a document each
      // archived and brought back, trashed and deleted for good; a task also
      // restored from the trash.
      ('shelf.task.create', taskHandler, 'task', 'sh1',
          (v, op) => command('CreateTask', {'op': 'create', 'id': 'sh1', 'title': 'Shelf'}, opId: op, expected: v)),
      ('shelf.task.sub.create', taskHandler, 'task', 'sh1b',
          (v, op) => command('CreateTask', {'op': 'create', 'id': 'sh1b', 'title': 'Sub', 'parentId': 'sh1'}, opId: op, expected: v)),
      ('shelf.task.archive', shelfTask, 'task', 'sh1',
          (v, op) => command('ArchiveTask', {'op': 'archive', 'id': 'sh1'}, opId: op, expected: v)),
      ('shelf.task.unarchive', shelfTask, 'task', 'sh1',
          (v, op) => command('UnarchiveTask', {'op': 'unarchive', 'id': 'sh1'}, opId: op, expected: v)),
      ('shelf.task.trash', taskHandler, 'task', 'sh1',
          (v, op) => command('TrashTaskWithSubtasks', {'op': 'trash', 'id': 'sh1', 'cascade': 'all'}, opId: op, expected: v)),
      ('shelf.task.restore', shelfTask, 'task', 'sh1',
          (v, op) => command('RestoreTask', {'op': 'restore', 'id': 'sh1'}, opId: op, expected: v)),
      ('shelf.task.trashAgain', taskHandler, 'task', 'sh1',
          (v, op) => command('TrashTaskWithSubtasks', {'op': 'trash', 'id': 'sh1', 'cascade': 'all'}, opId: op, expected: v)),
      ('shelf.task.purge', shelfTask, 'task', 'sh1',
          (v, op) => command('PurgeTask', {'op': 'purge', 'id': 'sh1'}, opId: op, expected: v)),
      ('shelf.list.create', listHandler, 'taskList', 'shl1',
          (v, op) => command('CreateList', {'op': 'create', 'id': 'shl1', 'title': 'Shelf list'}, opId: op, expected: v)),
      ('shelf.list.archive', shelfList, 'taskList', 'shl1',
          (v, op) => command('ArchiveList', {'op': 'archive', 'id': 'shl1'}, opId: op, expected: v)),
      ('shelf.list.unarchive', shelfList, 'taskList', 'shl1',
          (v, op) => command('UnarchiveList', {'op': 'unarchive', 'id': 'shl1'}, opId: op, expected: v)),
      ('shelf.list.trash', listHandler, 'taskList', 'shl1',
          (v, op) => command('TrashList', {'op': 'trash', 'id': 'shl1'}, opId: op, expected: v)),
      ('shelf.list.purge', shelfList, 'taskList', 'shl1',
          (v, op) => command('PurgeList', {'op': 'purge', 'id': 'shl1'}, opId: op, expected: v)),
      ('shelf.event.create', eventHandler, 'event', 'she1',
          (v, op) => command('CreateEvent', {'op': 'create', 'id': 'she1', 'title': 'Shelf event', 'schedule': eventSchedule}, opId: op, expected: v)),
      ('shelf.event.archive', shelfEvent, 'event', 'she1',
          (v, op) => command('ArchiveEvent', {'op': 'archive', 'id': 'she1'}, opId: op, expected: v)),
      ('shelf.event.unarchive', shelfEvent, 'event', 'she1',
          (v, op) => command('UnarchiveEvent', {'op': 'unarchive', 'id': 'she1'}, opId: op, expected: v)),
      ('shelf.event.trash', eventHandler, 'event', 'she1',
          (v, op) => command('TrashEvent', {'op': 'trash', 'id': 'she1'}, opId: op, expected: v)),
      ('shelf.event.purge', shelfEvent, 'event', 'she1',
          (v, op) => command('PurgeEvent', {'op': 'purge', 'id': 'she1'}, opId: op, expected: v)),
      ('shelf.doc.create', docHandler, 'document', 'shd1',
          (v, op) => command('CreateDocument',
              {'op': 'create', 'id': 'shd1', 'title': 'Shelf doc', 'revisionId': 'shr1', 'firstBlockId': 'b1'}, opId: op, expected: v)),
      ('shelf.doc.archive', shelfDoc, 'document', 'shd1',
          (v, op) => command('ArchiveDocument', {'op': 'archive', 'id': 'shd1'}, opId: op, expected: v)),
      ('shelf.doc.unarchive', shelfDoc, 'document', 'shd1',
          (v, op) => command('UnarchiveDocument', {'op': 'unarchive', 'id': 'shd1'}, opId: op, expected: v)),
      ('shelf.doc.trash', docHandler, 'document', 'shd1',
          (v, op) => command('TrashDocument', {'op': 'trash', 'id': 'shd1'}, opId: op, expected: v)),
      ('shelf.doc.purge', shelfDoc, 'document', 'shd1',
          (v, op) => command('PurgeDocument', {'op': 'purge', 'id': 'shd1'}, opId: op, expected: v)),      // P06c E1 (ADR-0095): another time of a task and of an event, changed,
      // ticked (a task's), and removed.
      ('extra.task.create', taskHandler, 'task', 'xt1',
          (v, op) => command('CreateTask', {'op': 'create', 'id': 'xt1', 'title': 'Extra'}, opId: op, expected: v)),
      ('extra.task.add', taskHandler, 'task', 'xt1',
          (v, op) => command('AddTaskExtraTime',
              {'op': 'addExtra', 'id': 'xt1', 'extraId': 'xe1', 'schedule': extraTime('task', 'xt1')}, opId: op, expected: v)),
      ('extra.task.change', taskHandler, 'task', 'xt1',
          (v, op) => command('ChangeTaskExtraTime',
              {'op': 'changeExtra', 'id': 'xt1', 'extraId': 'xe1', 'schedule': extraTime('task', 'xt1')}, opId: op, expected: v)),
      ('extra.task.done', taskHandler, 'task', 'xt1',
          (v, op) => command('CompleteTaskExtraTime', {'op': 'setExtraDone', 'id': 'xt1', 'extraId': 'xe1', 'done': true}, opId: op, expected: v)),
      ('extra.task.remove', taskHandler, 'task', 'xt1',
          (v, op) => command('RemoveTaskExtraTime', {'op': 'removeExtra', 'id': 'xt1', 'extraId': 'xe1'}, opId: op, expected: v)),
      ('extra.event.create', eventHandler, 'event', 'xv1',
          (v, op) => command('CreateEvent', {'op': 'create', 'id': 'xv1', 'title': 'Extra event', 'schedule': eventSchedule}, opId: op, expected: v)),
      ('extra.event.add', eventHandler, 'event', 'xv1',
          (v, op) => command('AddEventExtraTime',
              {'op': 'addExtra', 'id': 'xv1', 'extraId': 'xe2', 'schedule': extraTime('event', 'xv1')}, opId: op, expected: v)),
      ('extra.event.change', eventHandler, 'event', 'xv1',
          (v, op) => command('ChangeEventExtraTime',
              {'op': 'changeExtra', 'id': 'xv1', 'extraId': 'xe2', 'schedule': extraTime('event', 'xv1')}, opId: op, expected: v)),
      ('extra.event.remove', eventHandler, 'event', 'xv1',
          (v, op) => command('RemoveEventExtraTime', {'op': 'removeExtra', 'id': 'xv1', 'extraId': 'xe2'}, opId: op, expected: v)),
      ('extra.task.repeat.add', taskHandler, 'task', 'xt1',
          (v, op) => command('AddTaskExtraTime',
              {'op': 'addExtra', 'id': 'xt1', 'extraId': 'xe3', 'schedule': repeatingExtra('task', 'xt1')}, opId: op, expected: v)),
      ('extra.task.repeat.skip', taskHandler, 'task', 'xt1',
          (v, op) => command('SkipOccurrenceOfTaskExtraTime',
              {'op': 'setExtraException', 'id': 'xt1', 'extraId': 'xe3', 'originalDate': '2026-11-17', 'kind': 'skip'},
              opId: op, expected: v)),
      ('extra.task.repeat.move', taskHandler, 'task', 'xt1',
          (v, op) => command('MoveOccurrenceOfTaskExtraTime', {
                'op': 'setExtraException', 'id': 'xt1', 'extraId': 'xe3', 'originalDate': '2026-11-24', 'kind': 'move',
                'moveDate': '2026-11-25', 'moveTime': null,
              }, opId: op, expected: v)),
      ('extra.task.repeat.clear', taskHandler, 'task', 'xt1',
          (v, op) => command('ClearOccurrenceChangeOfTaskExtraTime',
              {'op': 'clearExtraException', 'id': 'xt1', 'extraId': 'xe3', 'originalDate': '2026-11-17'},
              opId: op, expected: v)),
      ('extra.task.repeat.tick', taskHandler, 'task', 'xt1',
          (v, op) => command('CompleteOccurrenceOfTaskExtraTime',
              {'op': 'setExtraOccurrenceDone', 'id': 'xt1', 'extraId': 'xe3', 'originalDate': '2026-11-10', 'done': true},
              opId: op, expected: v)),
      ('extra.task.repeat.untick', taskHandler, 'task', 'xt1',
          (v, op) => command('ReopenOccurrenceOfTaskExtraTime',
              {'op': 'setExtraOccurrenceDone', 'id': 'xt1', 'extraId': 'xe3', 'originalDate': '2026-11-10', 'done': false},
              opId: op, expected: v)),
      ('extra.task.repeat.remove', taskHandler, 'task', 'xt1',
          (v, op) => command('RemoveTaskExtraTime', {'op': 'removeExtra', 'id': 'xt1', 'extraId': 'xe3'}, opId: op, expected: v)),
      ('extra.event.repeat.add', eventHandler, 'event', 'xv1',
          (v, op) => command('AddEventExtraTime',
              {'op': 'addExtra', 'id': 'xv1', 'extraId': 'xe4', 'schedule': repeatingExtra('event', 'xv1')}, opId: op, expected: v)),
      ('extra.event.repeat.edit', eventHandler, 'event', 'xv1',
          (v, op) => command('EditOccurrenceOfEventExtraTime', {
                'op': 'setExtraException', 'id': 'xv1', 'extraId': 'xe4', 'originalDate': '2026-11-17', 'kind': 'edit',
                'title': 'Renamed',
              }, opId: op, expected: v)),
      ('extra.event.repeat.cancel', eventHandler, 'event', 'xv1',
          (v, op) => command('CancelOccurrenceOfEventExtraTime',
              {'op': 'setExtraException', 'id': 'xv1', 'extraId': 'xe4', 'originalDate': '2026-11-24', 'kind': 'cancel'},
              opId: op, expected: v)),
      ('extra.event.repeat.clear', eventHandler, 'event', 'xv1',
          (v, op) => command('ClearOccurrenceChangeOfEventExtraTime',
              {'op': 'clearExtraException', 'id': 'xv1', 'extraId': 'xe4', 'originalDate': '2026-11-24'},
              opId: op, expected: v)),
    ];
  });

  test('every handler operation writes the whole atomic set, and a failure '
      'after the handler leaves nothing (FF-ARCH-06, GS-06/07)', () async {
    for (final (label, handler, table, id, build) in steps) {
      if (label.startsWith('sync.apply')) {
        await db.into(db.syncState).insertOnConflictUpdate(SyncStateCompanion.insert(workspaceId: wsId, deviceId: 'dev'));
      }
      if (label == 'syncReview.takeOther(sketch)') {
        await db.into(db.syncReviews).insertOnConflictUpdate(SyncReviewsCompanion.insert(
            id: id, workspaceId: wsId, kind: 'sketch', recordId: 'sk1', field: '*',
            kept: '{"skch":"$skchD","skchSize":13,"assets":"[]"}', other: '{"skch":"$skchB","skchSize":11,"assets":"[]"}',
            reason: 'changedOnBoth', createdAt: DateTime.utc(2026, 12, 18)));
      } else if (label.startsWith('syncReview.')) {
        await db.into(db.syncReviews).insertOnConflictUpdate(SyncReviewsCompanion.insert(
            id: id, workspaceId: wsId, kind: 'workspaceSettings', recordId: wsId, field: '*',
            kept: '{"manualResults":"target"}', other: '{"manualResults":"tick"}',
            reason: 'changedOnBoth', createdAt: DateTime.utc(2026, 11, 16)));
      }
      if (label == 'profile.switchSpace') {
        // A shared space this (bound) profile's account is an editor of.
        await ProfileStore(db).cacheSpace(const SpaceSnapshot(
            workspaceId: sharedWs, ownerAccountId: 'acc-owner', name: 'Family', members: [
          // P04b T12: its owner, so it can name the space.
          SpaceMemberSnapshot(accountId: 'acc', role: 'owner'),
          SpaceMemberSnapshot(accountId: 'acc-editor', role: 'editor'),
        ]));
      }
      if (label == 'aiSession.addProposal') {
        aiVersions[const RecordRef('task', 't1')] = await versionOf('task', 't1');
      }
      if (label == 'focus.markUnrecoverable') {
        // A stored row that cannot be trusted: paused without a pause time.
        await (db.update(db.focusSessions)..where((s) => s.id.equals('s3')))
            .write(const FocusSessionsCompanion(state: Value('paused')));
      }
      final current = label.endsWith('.create') ||
              label.startsWith('task.create') ||
              label.startsWith('focus.start') ||
              label.startsWith('measurement.') ||
              label == 'period.close' ||
              label.startsWith('sync.apply') ||
              label.startsWith('syncSetup.') ||
              label.startsWith('syncReview.')
          ? null
          : Version(await versionOf(table, id));

      // 1) Failure injected after the handler ran -> total rollback.
      final govBefore = await governance(null);
      final aggBefore = await aggregates();
      final failOp = 'fail-${n++}';
      await expectLater(
          gw.execute(build(current, failOp), _FailAfterApply(handler)),
          throwsA(isA<StateError>()),
          reason: '$label: the injected failure should surface');
      expect(await governance(null), govBefore,
          reason: '$label: a failed command left governance rows behind');
      expect(await aggregates(), aggBefore,
          reason: '$label: a failed command changed the aggregate');

      // 2) The real run -> the FULL set, in the same commit.
      final okOp = 'ok-${n++}';
      final versionsBefore = await versions();
      final r = await gw.execute(build(current, okOp), handler);
      expect(r, isA<CommandOk>(), reason: '$label: $r');
      final set = await governance(okOp);
      expect(set[0], 1, reason: '$label: audit row missing');
      expect(set[1], greaterThanOrEqualTo(1), reason: '$label: outbox row missing');
      expect(set[2], greaterThanOrEqualTo(1), reason: '$label: event-log row missing');
      expect(set[3], 1, reason: '$label: dedupe row missing');

      // P04 T1 (ADR-0053): every record the operation wrote has an outbox
      // row of its own under the operation, named by its record kind, so
      // sync pushes it (LF-INV-OUTBOX-001; spike S-04).
      final versionsAfter = await versions();
      final outboxed = {
        for (final o in await (db.select(db.outbox)..where((o) => o.operationId.equals(okOp))).get())
          '${o.entityType}|${o.entityId}'
      };
      for (final key in versionsAfter.keys) {
        if (versionsBefore[key] == versionsAfter[key]) continue;
        expect(outboxed, contains(key), reason: '$label wrote $key without an outbox row');
      }
    }
  });

  test('a duplicate operation changes nothing (idempotent atomic set)',
      () async {
    final a = command('CreateTask', {'op': 'create', 'id': 'd1', 'title': 'Once'}, opId: 'dup-1');
    expect(await gw.execute(a, taskHandler), isA<CommandOk>());
    final gov = await governance(null);
    final dup = await gw.execute(a, taskHandler);
    expect((dup as CommandFailure).kind, CommandFailureKind.duplicateOperation);
    expect(await governance(null), gov);
    expect(await count([db.select(db.tasks).get()]), 1);
  });
}
