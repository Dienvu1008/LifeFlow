// P01 local schema (ADR-0009 shared columns; ADR-0011/0014 governance tables).
// Domain-agnostic persistence shapes; the domain layer never imports this.
import 'package:drift/drift.dart';

/// Shared columns on every syncable, context-owned entity (ADR-0009):
/// stable id, tenancy/ownership, optimistic-concurrency version, timestamps,
/// and tombstone fields. Mixed into each entity table.
mixin SyncableColumns on Table {
  TextColumn get id => text()(); // UUID v7
  TextColumn get workspaceId => text()();
  TextColumn get ownerId => text()();
  IntColumn get version => integer().withDefault(const Constant(1))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()(); // tombstone
  TextColumn get deletedBy => text().nullable()();
  // P04b T8 (schema v13, ADR-0060, p04b-plan.md B10): who changed the record
  // last, in a shared space (an account id); null in a personal workspace.
  TextColumn get changedBy => text().nullable()();
}

class Profiles extends Table {
  TextColumn get id => text()(); // profileId (UUID v7)
  TextColumn get displayName => text().withDefault(const Constant(''))();
  TextColumn get activeWorkspaceId => text()();
  TextColumn get accountId => text().nullable()(); // bound account, if any
  TextColumn get accountProvider => text().nullable()();
  // Optimistic-concurrency version for BindAccount (workspace-and-access.md §6).
  IntColumn get version => integer().withDefault(const Constant(1))();
  // True for the single active profile on the device (SwitchProfile toggles it).
  BoolColumn get isActive => boolean().withDefault(const Constant(false))();
  // ADR-0024: the user signed out. The binding is kept; the profile is locked
  // until the same account signs in again. Schema v2.
  BoolColumn get signedOut => boolean().withDefault(const Constant(false))();
  // P03 UX U6 (schema v8, ADR-0050, owner decision U-D13): the stored result
  // of a measured task completed by hand: 'target' (its target's judgement)
  // or 'tick' (done or missed, as ticked). Profile data: exported, synced.
  TextColumn get manualResults => text().withDefault(const Constant('target'))();
  DateTimeColumn get createdAt => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
}

/// A profile store holds its personal workspace (kind 'personal', owned by
/// the profile) and, since P04b T8 (schema v13, ADR-0060), the shared spaces
/// its account belongs to (kind 'shared', owned by the space's owner
/// account). One is active at a time (`profiles.active_workspace_id`).
class Workspaces extends Table {
  TextColumn get id => text()(); // workspaceId (UUID v7)
  TextColumn get kind => text().withDefault(const Constant('personal'))(); // personal | shared
  TextColumn get ownerId => text()();
  DateTimeColumn get createdAt => dateTime()();
  // P04b (v13): a shared space's name and rules, cached from the server
  // (LF-INV-SHARE-003: only the owner changes them there). Null for the
  // personal workspace.
  TextColumn get name => text().nullable()();
  TextColumn get leaveRule => text().nullable()(); // disappear | disappearWithExport | keepReadOnly (B8)
  TextColumn get exportRule => text().nullable()(); // ownerOnly | everyMember (B14)
  TextColumn get inviteDefault => text().nullable()(); // approve | joinAtOnce (B7)
  DateTimeColumn get rulesChangedAt => dateTime().nullable()();
  // When this device last showed the rules to the user (the notice, SHARE-005).
  DateTimeColumn get rulesSeenAt => dateTime().nullable()();
  // P04b T12 (v14, ADR-0064): when this account left the space or lost it
  // (removed, or the space deleted). What stays is the leaving rule's (B8):
  // 'readOnly' (a copy kept, no changes) or 'exportFirst' (hidden, kept
  // until the person exported it or let it go).
  DateTimeColumn get leftAt => dateTime().nullable()();
  TextColumn get leftKeep => text().nullable()(); // readOnly | exportFirst
  @override
  Set<Column> get primaryKey => {id};
}

/// P04b T8 (schema v13, ADR-0060): the members of a shared space and their
/// roles, cached from the server (LF-INV-SHARE-003). Read by the
/// authorization policy; never synced, never exported.
@DataClassName('SpaceMemberRow')
class SpaceMembers extends Table {
  TextColumn get workspaceId => text()();
  TextColumn get accountId => text()();
  TextColumn get role => text()(); // owner | editor | viewer
  TextColumn get status => text()(); // pending | active
  TextColumn get displayName => text().withDefault(const Constant(''))();
  DateTimeColumn get updatedAt => dateTime()();
  @override
  Set<Column> get primaryKey => {workspaceId, accountId};
}

class TaskLists extends Table with SyncableColumns {
  TextColumn get title => text()();
  // P03 UX U2 (schema v7, ADR-0046): a palette colour (0..11, null = none)
  // and the fractional order key within the item's container.
  IntColumn get colorIndex => integer().nullable()();
  TextColumn get orderKey => text().withDefault(const Constant('a0'))();
  // P06b W6 (schema v19, ADR-0094): put away without being deleted (null =
  // not), and deleted for good (null = not): the content is blanked and the
  // tombstone stays, so every device does the same and the server's purge
  // later drops the row (GS-14).
  DateTimeColumn get archivedAt => dateTime().nullable()();
  DateTimeColumn get purgedAt => dateTime().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

class Tasks extends Table with SyncableColumns {
  TextColumn get title => text()();
  TextColumn get status =>
      text().withDefault(const Constant('inbox'))(); // inbox/todo/inProgress/done/cancelled
  BoolColumn get isImportant => boolean().withDefault(const Constant(false))();
  TextColumn get taskListId => text().nullable()();
  TextColumn get parentTaskId => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  // Measurable-target capability (nullable = not a measurable task).
  TextColumn get targetType => text().nullable()(); // atLeast/atMost/about
  RealColumn get targetMin => real().nullable()();
  RealColumn get targetMax => real().nullable()();
  TextColumn get unit => text().nullable()();
  TextColumn get completionPolicy =>
      text().withDefault(const Constant('manual'))();
  // P03 (schema v5): how a period's measurements are combined (D7), and
  // the habit flag (D6, ADR-0006 amendment).
  TextColumn get targetAggregation => text().withDefault(const Constant('sum'))();
  BoolColumn get isHabit => boolean().withDefault(const Constant(false))();
  // P03 T4 (schema v6, ADR-0039): the day tracking began (it became a habit
  // or got a target). Periods that ended before it get no result.
  TextColumn get trackedSince => text().nullable()();
  TextColumn get tags => text().withDefault(const Constant('[]'))(); // JSON array of strings (opaque)
  // Dogfooding F3 (schema v9, ADR-0051): free notes of the task (null = none).
  TextColumn get notes => text().nullable()();
  // P03 UX U2 (schema v7, ADR-0046): a palette colour (0..11, null = none)
  // and the fractional order key within the item's container.
  IntColumn get colorIndex => integer().nullable()();
  TextColumn get orderKey => text().withDefault(const Constant('a0'))();
  // P04b T8 (schema v13, B9): the member a task of a shared space is assigned
  // to (an account id), or null.
  TextColumn get assigneeId => text().nullable()();
  // P06b W6 (schema v19, ADR-0094): put away without being deleted (null =
  // not), and deleted for good (null = not): the content is blanked and the
  // tombstone stays, so every device does the same and the server's purge
  // later drops the row (GS-14).
  DateTimeColumn get archivedAt => dateTime().nullable()();
  DateTimeColumn get purgedAt => dateTime().nullable()();
  // UX5 (schema v22, ADR-0116): where it happens, as one JSON value (name,
  // detail, lat, lng) so a merge never mixes two places; and its web links
  // (a JSON list of {url, title}). Null = none.
  TextColumn get place => text().nullable()();
  TextColumn get links => text().nullable()();
  // UX6 (schema v23, ADR-0117): its checklist, a JSON list of {id, text,
  // done}; a one-off task is ticked here. Null = none.
  TextColumn get checklist => text().nullable()();
  // UX7 (schema v24, ADR-0118): its files, a JSON list of attachment
  // references {hash, name, size, mime}. Null = none.
  TextColumn get files => text().nullable()();
  // UX9 (schema v26, ADR-0120): its subtasks keep their place: they are not
  // dragged or moved in the Overview, and nothing is dropped among them.
  BoolColumn get lockSubtasks => boolean().withDefault(const Constant(false))();
  @override
  Set<Column> get primaryKey => {id};
}

/// Governance tables (ADR-0011/0014). Written in the same transaction as the
/// aggregate change by the command gateway (T2).

class AuditLog extends Table {
  TextColumn get auditId => text()();
  TextColumn get operationId => text()();
  TextColumn get actor => text()();
  TextColumn get onBehalfOf => text().nullable()();
  TextColumn get action => text()();
  TextColumn get resourceType => text()();
  TextColumn get resourceId => text()();
  IntColumn get versionBefore => integer().nullable()();
  IntColumn get versionAfter => integer().nullable()();
  TextColumn get outcome => text()(); // applied/deniedByPolicy/...
  TextColumn get reason => text().nullable()();
  DateTimeColumn get at => dateTime()();
  // P06 T3 (schema v18, ADR-0082, LF-INV-AI-003): for a change the person
  // approved from an assistant's proposal, its provenance as JSON (the
  // proposal, the change, the model, where it ran); null otherwise.
  TextColumn get aiProvenance => text().nullable()();
  @override
  Set<Column> get primaryKey => {auditId};
}

class Outbox extends Table {
  TextColumn get operationId => text()();
  TextColumn get entityId => text()();
  TextColumn get entityType => text()();
  TextColumn get workspaceId => text()();
  TextColumn get actorId => text()();
  TextColumn get operationType => text()(); // create/update/delete
  IntColumn get baseVersion => integer().nullable()();
  TextColumn get payload => text()(); // JSON change set or tombstone
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get status => text().withDefault(const Constant('pending'))();

  /// P04 T6 (schema v12, ADR-0058): the kind is part of the key. An
  /// occurrence's exception and its completion share one id
  /// ('task:<id>@<date>'), and one operation (a pulled page, a join, a
  /// restore) can write both.
  @override
  Set<Column> get primaryKey => {operationId, entityType, entityId};
}

class EventLog extends Table {
  TextColumn get eventId => text()();
  TextColumn get operationId => text()();
  TextColumn get eventType => text()();
  TextColumn get payload => text()();
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get dispatched => boolean().withDefault(const Constant(false))();
  @override
  Set<Column> get primaryKey => {eventId};
}

class OpDedupe extends Table {
  TextColumn get operationId => text()();
  TextColumn get workspaceId => text()();
  TextColumn get resultSummary => text()();
  DateTimeColumn get appliedAt => dateTime()();
  @override
  Set<Column> get primaryKey => {operationId};
}

/// ADR-0025 (T7b): the state of the profile just before the last restore into
/// it, so that restore can be undone. It is an export document kept INSIDE
/// the profile's own encrypted store (never a plain file). At most one row;
/// written in the same transaction as the restore. Not part of an export.
/// Schema v3.
class RestoreSnapshots extends Table {
  TextColumn get id => text()();
  TextColumn get operationId => text()(); // the restore it can undo
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get exportText => text()();
  @override
  Set<Column> get primaryKey => {id};
}

// --- P02 T3 (schema v4): planning and calendar ---------------------------------
// Dates are stored as ISO text (`YYYY-MM-DD`) and times as `HH:MM`, never as
// instants, so a date-only value cannot drift with a time zone
// (LF-INV-PLAN-004). Timed points store the wall clock and the IANA zone; the
// UTC instants are only a cache for range queries (ADR-0010, ADR-0028).
// Occurrences are never stored (FR-PLAN-09).

/// A named collection of events (calendar-events.md).
class Calendars extends Table with SyncableColumns {
  TextColumn get name => text()();
  IntColumn get color => integer().withDefault(const Constant(0xFF009688))();
  @override
  Set<Column> get primaryKey => {id};
}

/// An event: its own aggregate and id space, never a task (LF-INV-CAL-001).
/// Its schedule lives in [Schedules] with subject_type = 'event'.
class Events extends Table with SyncableColumns {
  TextColumn get title => text()();
  TextColumn get location => text().nullable()();
  TextColumn get calendarId => text().nullable()();
  TextColumn get status =>
      text().withDefault(const Constant('confirmed'))(); // confirmed | cancelled
  // P03 UX U2 (schema v7, ADR-0046): the list it is in (never a task,
  // U-D1), its colour and its order key.
  TextColumn get listId => text().nullable()();
  IntColumn get colorIndex => integer().nullable()();
  TextColumn get orderKey => text().withDefault(const Constant('a0'))();
  // P06b W6 (schema v19, ADR-0094): put away without being deleted (null =
  // not), and deleted for good (null = not): the content is blanked and the
  // tombstone stays, so every device does the same and the server's purge
  // later drops the row (GS-14).
  DateTimeColumn get archivedAt => dateTime().nullable()();
  DateTimeColumn get purgedAt => dateTime().nullable()();
  // UX5 (schema v22, ADR-0116): the place as one JSON value (its name is
  // also in [location], written with it) and the web links.
  TextColumn get place => text().nullable()();
  TextColumn get links => text().nullable()();
  // UX7 (schema v24, ADR-0118): its files (as a task's).
  TextColumn get files => text().nullable()();
  // UX11 (schema v27, ADR-0122): its notes for every time (null = none).
  TextColumn get notes => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

/// The one schedule (and optional repeat rule) of a task or an event
/// (ADR-0007). id = '<subjectType>:<subjectId>'. Clearing a schedule writes a
/// tombstone (deletedAt), never a hard delete (SYNC-004).
class Schedules extends Table with SyncableColumns {
  TextColumn get subjectType => text()(); // task | event
  TextColumn get subjectId => text()();
  // Planned start, planned end, deadline: date, optional time + zone.
  TextColumn get startDate => text().nullable()();
  TextColumn get startTime => text().nullable()();
  TextColumn get startZone => text().nullable()();
  TextColumn get endDate => text().nullable()();
  TextColumn get endTime => text().nullable()();
  TextColumn get endZone => text().nullable()();
  TextColumn get deadlineDate => text().nullable()();
  TextColumn get deadlineTime => text().nullable()();
  TextColumn get deadlineZone => text().nullable()();
  // Cache for range queries: first date of the series, and its last possible
  // date (null = open-ended). Derived from the fields above on every write.
  TextColumn get firstDate => text()();
  TextColumn get lastDate => text().nullable()();
  // Repeat rule (all null = no repeat).
  TextColumn get frequency => text().nullable()(); // daily|weekly|monthly|yearly
  IntColumn get interval => integer().withDefault(const Constant(1))();
  TextColumn get weekdays => text().nullable()(); // ISO numbers, e.g. "1,3"
  TextColumn get endKind => text().nullable()(); // never|onDate|afterCount
  TextColumn get endDateRule => text().nullable()();
  IntColumn get endCount => integer().nullable()();
  TextColumn get monthEndRule => text().withDefault(const Constant('skip'))();
  IntColumn get weekStart => integer().withDefault(const Constant(1))();
  @override
  Set<Column> get primaryKey => {id};
}

/// A change to one occurrence, keyed by its original date (FR-PLAN-08,
/// LF-INV-PLAN-011). id = '<subjectType>:<subjectId>@<originalDate>'.
class OccurrenceExceptions extends Table with SyncableColumns {
  TextColumn get subjectType => text()();
  TextColumn get subjectId => text()();
  TextColumn get originalDate => text()();
  TextColumn get kind => text()(); // skip | cancel | move | edit
  TextColumn get moveDate => text().nullable()();
  TextColumn get moveTime => text().nullable()();
  TextColumn get patch => text().nullable()(); // JSON, owner-defined
  @override
  Set<Column> get primaryKey => {id};
}

/// P06c E1 (schema v20, ADR-0095): a time of a task or an event outside its
/// rule ("Add another time"). It belongs to the item (its title, list,
/// colour and reminders) and has its own id: an occurrence of the series is
/// known by its original date, and an extra time may fall on the same date.
/// The time columns are those of a schedule; [firstDate] and [lastDate] let a
/// range query find it. A task's extra time has its own tick ([doneAt]).
class ExtraTimes extends Table with SyncableColumns {
  TextColumn get subjectType => text()(); // task | event
  TextColumn get subjectId => text()();
  TextColumn get startDate => text()();
  TextColumn get startTime => text().nullable()();
  TextColumn get startZone => text().nullable()();
  TextColumn get endDate => text().nullable()();
  TextColumn get endTime => text().nullable()();
  TextColumn get endZone => text().nullable()();
  TextColumn get firstDate => text()();
  // P06c E3 (schema v21, ADR-0097): null = a repeat with no end.
  TextColumn get lastDate => text().nullable()();
  DateTimeColumn get doneAt => dateTime().nullable()();
  // P06c E3: the extra time may repeat on its own rule (the same columns as
  // a schedule; all null = one time). Its changes to one time are exception
  // rows (subjectType 'extraTime') and its ticks completion rows (extraId).
  TextColumn get frequency => text().nullable()();
  IntColumn get interval => integer().withDefault(const Constant(1))();
  TextColumn get weekdays => text().nullable()();
  TextColumn get endKind => text().nullable()();
  TextColumn get endDateRule => text().nullable()();
  IntColumn get endCount => integer().nullable()();
  TextColumn get monthEndRule => text().withDefault(const Constant('skip'))();
  IntColumn get weekStart => integer().withDefault(const Constant(1))();
  @override
  Set<Column> get primaryKey => {id};
}
/// One occurrence of a repeating task marked done (owner decision D5).
/// id = 'task:<taskId>@<originalDate>'. Reopening writes a tombstone.
class OccurrenceCompletions extends Table with SyncableColumns {
  TextColumn get taskId => text()();
  TextColumn get originalDate => text()();
  DateTimeColumn get completedAt => dateTime()();
  // P06c E3 (schema v21): set when the tick is of one time of a task's REPEATING
  // extra time (id = 'extra:<extraId>@<date>'); null for the task's own rule.
  TextColumn get extraId => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

/// UX6 (schema v23, ADR-0117): the checklist of one time of a task: an
/// occurrence of its repeat (id = 'task:<taskId>@<originalDate>', as its
/// tick), one of a repeating extra time ('extra:<extraId>@<date>') or a
/// one-time extra time ('extra:<extraId>', no date). [ticked] holds the
/// ticked lines of the task's list (a JSON list of ids) while [items] is
/// null; [items] is the time's own list (JSON, as a task's checklist).
@DataClassName('TimeChecklistRow')
class TimeChecklists extends Table with SyncableColumns {
  TextColumn get taskId => text()();
  TextColumn get originalDate => text().nullable()();
  TextColumn get extraId => text().nullable()();
  TextColumn get items => text().nullable()();
  TextColumn get ticked => text().nullable()();
  // UX8 (schema v25, ADR-0119): what differs for this time only; null =
  // as the time's repeat (or the task) has it. Notes ('' = none this time),
  // the place (JSON, as a task's) and the subtasks of this time (a JSON list
  // of their ids).
  TextColumn get notes => text().nullable()();
  TextColumn get place => text().nullable()();
  TextColumn get subtasks => text().nullable()();
  // UX9 (schema v26, ADR-0120): the subtasks ticked for this time (a JSON
  // list of ids); the subtasks themselves stay open.
  TextColumn get doneSubtasks => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

/// UX8 (schema v25, ADR-0119): what differs for every time of one repeat of
/// a task: its own rule (id = 'series:task:<taskId>') or one of its repeating
/// extra times ('series:extra:<extraId>'). Each column null = as the task.
@DataClassName('SeriesVariationRow')
class SeriesVariations extends Table with SyncableColumns {
  TextColumn get taskId => text()();
  TextColumn get extraId => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get place => text().nullable()();
  TextColumn get items => text().nullable()();
  TextColumn get subtasks => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

/// A reminder of a task or an event: minutes before its start, or an
/// absolute instant (planning-scheduling.md §10). Scheduling on the device is
/// done by an adapter (P02 T7).
class Reminders extends Table with SyncableColumns {
  TextColumn get subjectType => text()(); // task | event
  TextColumn get subjectId => text()();
  IntColumn get offsetMinutes => integer().nullable()();
  DateTimeColumn get atUtc => dateTime().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

// --- P03 (schema v5, ADR-0037): execution, measurement, habits, goals --------

/// A focus session (execution-measurement.md §3, ADR-0036). Written at start
/// and on every transition, so a kill at any point leaves a recoverable row
/// (LF-INV-EXEC-003). The instants are UTC milliseconds, not DateTime
/// columns (kept to the second): the elapsed time is derived from them and
/// must stay within 1 s after any number of pauses (LF-INV-EXEC-002, ADR-0038).
/// Durations are in milliseconds.
@DataClassName('FocusSessionRow')
class FocusSessions extends Table with SyncableColumns {
  TextColumn get taskId => text().nullable()();
  TextColumn get occurrenceDate => text().nullable()(); // original date of a repeating task
  TextColumn get mode => text()(); // pomodoro | stopwatch
  TextColumn get state => text()(); // running | paused | ended | cancelled | unrecoverable
  IntColumn get startedAt => integer()(); // UTC ms
  IntColumn get plannedMs => integer().nullable()();
  IntColumn get pausedMs => integer().withDefault(const Constant(0))();
  IntColumn get pausedAt => integer().nullable()(); // UTC ms
  IntColumn get endedAt => integer().nullable()(); // UTC ms
  @override
  Set<Column> get primaryKey => {id};
}

/// What was actually done (FR-EXEC-01). id = 'session:<sessionId>' when it
/// comes from a focus session, so a session has at most one record
/// (LF-INV-EXEC-004).
@DataClassName('ExecutionRecordRow')
class ExecutionRecords extends Table with SyncableColumns {
  TextColumn get sessionId => text().nullable()();
  TextColumn get taskId => text().nullable()();
  TextColumn get occurrenceDate => text().nullable()();
  DateTimeColumn get actualStart => dateTime()();
  DateTimeColumn get actualEnd => dateTime()();
  IntColumn get focusMs => integer()();
  TextColumn get note => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

/// One observed value for a measurable task (FR-HAB-02/03). Never
/// overwritten: a correction is a new row that supersedes the old one
/// (LF-INV-EXEC-001); provenance is required (LF-INV-HEALTH-004).
@DataClassName('MeasurementRow')
class Measurements extends Table with SyncableColumns {
  TextColumn get taskId => text()();
  RealColumn get value => real()();
  TextColumn get localDate => text()(); // the day it counts for (D10)
  DateTimeColumn get recordedAt => dateTime()();
  TextColumn get source => text()(); // manual | focusSession | import
  TextColumn get deviceId => text().nullable()();
  TextColumn get note => text().nullable()();
  TextColumn get supersedesId => text().nullable()();
  BoolColumn get withdrawn => boolean().withDefault(const Constant(false))();
  TextColumn get recordId => text().nullable()(); // optional execution record
  @override
  Set<Column> get primaryKey => {id};
}

/// The stored result of an ended period (D9) or habit occurrence (D6c).
/// id = 'task:<taskId>@<key>#<kind>', key = the period's first day (or
/// 'once' for a one-off task) or the occurrence's original date. Written
/// once per period; a later change is a new version, recorded.
@DataClassName('PeriodResultRow')
class PeriodResults extends Table with SyncableColumns {
  TextColumn get taskId => text()();
  TextColumn get periodKey => text()();
  TextColumn get kind => text()(); // period | occurrence
  TextColumn get outcome => text()(); // done | missed | achieved | notAchieved | noData
  RealColumn get value => real().nullable()(); // the aggregate, when measured
  TextColumn get target => text().nullable()(); // JSON copy of the target used
  DateTimeColumn get evaluatedAt => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
}

/// A goal or a project (goals-projects.md, D11).
@DataClassName('GoalRow')
class Goals extends Table with SyncableColumns {
  TextColumn get kind => text()(); // goal | project
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('active'))(); // active | done | archived
  TextColumn get startDate => text().nullable()();
  TextColumn get targetDate => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

/// A milestone of a goal or project, completed by hand (D11, OQ-GOAL-1).
@DataClassName('MilestoneRow')
class Milestones extends Table with SyncableColumns {
  TextColumn get goalId => text()();
  TextColumn get title => text()();
  TextColumn get dueDate => text().nullable()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get completedAt => dateTime().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  @override
  Set<Column> get primaryKey => {id};
}

/// A link from a goal or project to a task (habits are tasks) or an event.
/// id = '<goalId>|<itemType>:<itemId>'; unlinking writes a tombstone. A link
/// never owns the item (LF-INV-GOAL-002).
@DataClassName('GoalLinkRow')
class GoalLinks extends Table with SyncableColumns {
  TextColumn get goalId => text()();
  TextColumn get itemType => text()(); // task | event
  TextColumn get itemId => text()();
  @override
  Set<Column> get primaryKey => {id};
}

// --- P04 T1 (schema v10, ADR-0053): the sync storage contract ----------------

/// The settings of a workspace that sync with it (p04-plan.md D4): one row
/// per workspace, its id the workspace id; no row means the defaults. It
/// takes over `profiles.manual_results`, which stays as a legacy column
/// (migrations are additive) and is no longer read or written.
class WorkspaceSettings extends Table with SyncableColumns {
  // P03 UX U6 (U-D13): 'target' (the target's judgement) or 'tick'.
  TextColumn get manualResults => text().withDefault(const Constant('target'))();
  // P04b T12 (v14, ADR-0064): a shared space's name, set by its owner. It
  // syncs sealed with the space, so the server never sees it. Null for the
  // personal workspace.
  TextColumn get name => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

/// The last synced copy of each record, for three-way merges (ADR-0015,
/// p04-plan.md D6; spike S-04). Device bookkeeping: never exported, never
/// synced.
@DataClassName('SyncBaseRow')
class SyncBase extends Table {
  TextColumn get kind => text()();
  TextColumn get recordId => text()();
  IntColumn get version => integer()();
  TextColumn get data => text()(); // the record's JSON as last synced
  // P04 T3 (v11): the record's server id, to find it when the server purges.
  TextColumn get serverId => text().nullable()();
  // P04b T8 (v13): the workspace the record was synced in, so turning one
  // workspace's sync off or joining leaves the others' copies alone.
  TextColumn get workspaceId => text().withDefault(const Constant(''))();
  // P04b T12 (v14, ADR-0064): one copy per workspace. A record moved into a
  // shared space (B3) keeps its id and has a last synced copy in each: its
  // personal one (to send "moved away" there) and the space's.
  @override
  Set<Column> get primaryKey => {workspaceId, kind, recordId};
}

/// P04b T13 (schema v15, ADR-0065): a member's name in a shared space, a
/// record of the space (sealed with its key; the server never sees it). Its
/// id is '<space>:<account>'. Written by the space's owner (from the name
/// sealed for them when the person asked to join) or by the member.
@DataClassName('MemberCard')
class MemberCards extends Table with SyncableColumns {
  TextColumn get accountId => text()();
  TextColumn get displayName => text()();
  @override
  Set<Column> get primaryKey => {id};
}

/// P04b T12 (schema v14, ADR-0064): a change of a shared space this device
/// did not take because the record is still in another workspace here (it
/// was moved into the space on another device of the account, and that
/// device's "moved away" has not arrived yet). When it arrives, the space's
/// cursor goes back to here, so the change is pulled again. Device
/// bookkeeping.
@DataClassName('SyncParkedRow')
class SyncParked extends Table {
  TextColumn get workspaceId => text()();
  TextColumn get kind => text()();
  TextColumn get recordId => text()();
  IntColumn get seq => integer()();
  @override
  Set<Column> get primaryKey => {workspaceId, kind, recordId};
}

/// Where this device is in the sync of a workspace: the last change number
/// pulled, this device's id and the last result. Device bookkeeping.
@DataClassName('SyncStateRow')
class SyncState extends Table {
  TextColumn get workspaceId => text()();
  TextColumn get deviceId => text()();
  IntColumn get cursor => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastSyncAt => dateTime().nullable()();
  TextColumn get lastResult => text().nullable()();

  /// S5-4d (schema v31, ADR-0161): why the last sync could not put a
  /// sketch's files (unreachable | noRoom | failed); null when it could.
  TextColumn get filesProblem => text().nullable()();

  /// S5-4d: the bytes this workspace's files take on the server, when last
  /// counted, and when that was (the server is cleaned at most once a day).
  IntColumn get filesBytes => integer().nullable()();
  DateTimeColumn get filesCheckedAt => dateTime().nullable()();
  @override
  Set<Column> get primaryKey => {workspaceId};
}

/// S5-4d (schema v31, ADR-0161): a file on the server that no record of this
/// device names, since [firstSeen]. After a grace it is removed from the
/// server. Device bookkeeping: not exported, not synced.
@DataClassName('SyncFileOrphanRow')
class SyncFileOrphans extends Table {
  TextColumn get workspaceId => text()();
  TextColumn get fileId => text()();
  DateTimeColumn get firstSeen => dateTime()();
  @override
  Set<Column> get primaryKey => {workspaceId, fileId};
}

/// P04 T3 (schema v11, ADR-0056): "Changes to review" (p04-plan.md D9): a
/// value that gave way in a merge, kept for the user. Device bookkeeping of
/// this device's merges: not exported, not synced.
@DataClassName('SyncReviewRow')
class SyncReviews extends Table {
  TextColumn get id => text()();
  TextColumn get workspaceId => text()();
  TextColumn get kind => text()();
  TextColumn get recordId => text()();
  TextColumn get field => text()(); // '*', a field, or 'deletedAt'
  TextColumn get kept => text()(); // JSON
  TextColumn get other => text()(); // JSON
  TextColumn get reason => text()(); // changedOnBoth | deletedAndEdited | unreadable
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get resolvedAt => dateTime().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

// --- P05a T2 (schema v16, ADR-0067): documents ---------------------------------

/// A document (ADR-0066): one record, its body one value in LifeFlow's own
/// block format (`DocumentBody.encode`). Confidential (data-classification).
/// UX28 (schema v29, ADR-0144): one level of folders for documents, as the
/// Overview's lists are for tasks. A top-level document is in one folder or
/// in none; a subdocument goes with its top-level document.
@DataClassName('DocumentFolderRow')
class DocumentFolders extends Table with SyncableColumns {
  TextColumn get title => text()();
  IntColumn get colorIndex => integer().nullable()();
  TextColumn get orderKey => text().withDefault(const Constant('a0'))();
  DateTimeColumn get archivedAt => dateTime().nullable()();
  DateTimeColumn get purgedAt => dateTime().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('DocumentRow')
class Documents extends Table with SyncableColumns {
  /// The document it sits under in the tree, or null at the top (DOC-001).
  TextColumn get parentId => text().nullable()();
  /// UX28 (schema v29, ADR-0144): the folder of a top-level document (null:
  /// none; a subdocument's is not read: it goes with its top-level one).
  TextColumn get folderId => text().nullable()();
  TextColumn get title => text()();
  TextColumn get body => text()();
  TextColumn get orderKey => text().withDefault(const Constant('a0'))();
  // P06b W6 (schema v19, ADR-0094): put away without being deleted (null =
  // not), and deleted for good (null = not): the content is blanked and the
  // tombstone stays, so every device does the same and the server's purge
  // later drops the row (GS-14).
  DateTimeColumn get archivedAt => dateTime().nullable()();
  DateTimeColumn get purgedAt => dateTime().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

/// A revision of a document (p05-plan C5, C7, C9): the whole title and body
/// as saved, written once and never changed (DOC-002, DOC-006).
@DataClassName('DocumentRevisionRow')
class DocumentRevisions extends Table with SyncableColumns {
  TextColumn get documentId => text()();

  /// The document's version this revision recorded.
  IntColumn get documentVersion => integer()();
  TextColumn get title => text()();
  TextColumn get body => text()();
  TextColumn get reason => text().withDefault(const Constant('save'))(); // save | conflict | restore
  TextColumn get deviceId => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

/// A link from a document to a task, an event or a goal (LinkedResource,
/// DOC-004), as goal links. id = '<documentId>|<itemType>:<itemId>'.
@DataClassName('DocumentLinkRow')
class DocumentLinks extends Table with SyncableColumns {
  TextColumn get documentId => text()();
  TextColumn get itemType => text()(); // task | event | goal
  TextColumn get itemId => text()();
  @override
  Set<Column> get primaryKey => {id};
}

/// UX25 (schema v28, ADR-0141): a document pinned to a span of one day, to
/// plan reading it. No repeat: pinning it again is another pin. [day],
/// [startTime] and [endTime] are on the clock of [zone].
@DataClassName('DocumentPinRow')
class DocumentPins extends Table with SyncableColumns {
  TextColumn get documentId => text()();
  TextColumn get day => text()();
  TextColumn get startTime => text()();
  TextColumn get endTime => text()();
  TextColumn get zone => text()();
  @override
  Set<Column> get primaryKey => {id};
}

/// S5-2 (schema v30, ADR-0150): a sketch's content, an aggregate of its own
/// beside its catalog entry in `documents` (same id; the entry holds the tree,
/// the trash and the archive, not the drawing). The drawing is one SKCH file,
/// written without image bytes, in the encrypted file store: [skch] names it
/// (`sha256:<hex>`), [skchSize] is its size. [assets] lists the image files
/// the drawing needs (a JSON list of references; empty until images, S5-3).
/// Confidential and, until binary sync (S5-4), never leaves this device.
@DataClassName('SketchRecord')
class SketchDocuments extends Table with SyncableColumns {
  TextColumn get skch => text()();
  IntColumn get skchSize => integer()();
  TextColumn get assets => text().withDefault(const Constant('[]'))();
  @override
  Set<Column> get primaryKey => {id};
}

/// A revision of a sketch: the file it was saved as, written once and never
/// changed. [reason]: save | autosave | conflict | restore (S5-2 writes save,
/// autosave and restore).
@DataClassName('SketchRevisionRow')
class SketchRevisions extends Table with SyncableColumns {
  TextColumn get sketchId => text()();

  /// The sketch's version this revision recorded.
  IntColumn get sketchVersion => integer()();
  TextColumn get skch => text()();
  IntColumn get skchSize => integer()();
  TextColumn get assets => text().withDefault(const Constant('[]'))();
  TextColumn get reason => text().withDefault(const Constant('save'))();
  TextColumn get deviceId => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}
/// Rows whose search text or `[[…]]` links changed since the index last
/// caught up (written by SQL triggers, read by `catchUpSearch`). Device
/// bookkeeping: not exported, not synced.
@DataClassName('SearchPendingRow')
class SearchPending extends Table {
  TextColumn get kind => text()(); // task | document
  IntColumn get rowRef => integer()(); // the row's rowid when it changed
  TextColumn get recordId => text()();
  @override
  Set<Column> get primaryKey => {kind, rowRef, recordId};
}

/// The `[[…]]` links of each document's body, for backlinks (C6), rebuilt
/// from the body by `catchUpSearch`. Device bookkeeping.
@DataClassName('DocumentLinkIndexRow')
class DocumentLinkIndex extends Table {
  TextColumn get fromDocumentId => text()();
  TextColumn get toDocumentId => text()();
  @override
  Set<Column> get primaryKey => {fromDocumentId, toDocumentId};
}

/// P05b T2 (schema v17, ADR-0077): the PDFs each document names, rebuilt
/// from the body by `catchUpSearch` (as the links above), so a PDF's text is
/// found only through a live document of the shown space. Device bookkeeping.
@DataClassName('DocumentFileIndexRow')
class DocumentFileIndex extends Table {
  TextColumn get documentId => text()();
  TextColumn get hash => text()();
  TextColumn get name => text()();
  IntColumn get size => integer()();
  TextColumn get mime => text()();
  @override
  Set<Column> get primaryKey => {documentId, hash};
}

/// P05b T2 (ADR-0077): the PDFs of this device whose text was read, by hash
/// (the text itself is in `pdf_text_fts`, one row per page). Device
/// bookkeeping: a file's text lives as long as the file is on this device.
@DataClassName('PdfTextStateRow')
class PdfTextState extends Table {
  TextColumn get hash => text()();

  /// `indexed` (its pages' text is in the index, maybe none: a scan),
  /// `locked` (it has a password) or `unreadable` (PDFium could not open it).
  TextColumn get status => text()();
  IntColumn get pages => integer()();
  @override
  Set<Column> get primaryKey => {hash};
}

/// P06 T3 (schema v18, ADR-0082; the owner's D7): a session with the
/// assistant. Synced like a note (Confidential), in the export, personal
/// space only. Trashing it trashes its messages and proposals.
@DataClassName('AiSessionRow')
class AiSessions extends Table with SyncableColumns {
  TextColumn get title => text()();
  TextColumn get purpose => text()(); // planDay | fixConflict | askDocument
  @override
  Set<Column> get primaryKey => {id};
}

/// A message of a session (ADR-0082): written once, never changed
/// (append-only in a merge).
@DataClassName('AiMessageRow')
class AiMessages extends Table with SyncableColumns {
  TextColumn get sessionId => text()();
  TextColumn get role => text()(); // person | assistant
  TextColumn get body => text()();

  /// The model that wrote it and where it ran (an assistant's message).
  TextColumn get model => text().nullable()();
  TextColumn get site => text().nullable()(); // device | cloud

  /// The records sent with the question, as JSON (`[{kind, id, version}]`).
  TextColumn get sentRefs => text().withDefault(const Constant('[]'))();
  @override
  Set<Column> get primaryKey => {id};
}

/// A proposal of the assistant (ADR-0080, ADR-0082): its changes as JSON,
/// each with its status (proposed | applied | stale | failed | dismissed).
@DataClassName('AiProposalRow')
class AiProposals extends Table with SyncableColumns {
  TextColumn get sessionId => text()();
  TextColumn get messageId => text().nullable()();
  TextColumn get model => text()();
  TextColumn get site => text()(); // device | cloud
  TextColumn get changes => text()();
  TextColumn get note => text().withDefault(const Constant(''))();
  @override
  Set<Column> get primaryKey => {id};
}
