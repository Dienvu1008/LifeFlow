// P01 T7 (UC-20a, FR-DATA-01/02, ADR-0025): export and restore of ONE profile.
// P02 T3 (ADR-0029): the record tables are listed once in record_kinds.dart.
//
// The export is a DECRYPTED, versioned, checksummed JSON document, so it is
// portable and does not need the database key (OQ-DATA-3 option a). It holds
// every user-owned row of the profile's store, including tombstones and the
// governance tables (audit, outbox, event log, dedupe), and no key or token
// (LF-INV-SEC-001, LF-INV-SEC-010). Import treats the file as untrusted until
// it is validated (SR-14, threat T9): format, version, checksum, consistency.
import 'dart:convert';

import 'package:application/application.dart' show RestoreRejection;
import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart' show Value;
import 'package:foundation/foundation.dart' show LocalDate;

import 'app_database.dart';
import 'execution_rows.dart';
import 'ai_rows.dart';
import 'document_pin_rows.dart' show pinRowsError;
import 'document_rows.dart';
import 'order_backfill.dart';
import 'organize_rows.dart';
import 'item_file_rows.dart' show maxStoredFilesLength;
import 'checklist_rows.dart'
    show
        maxStoredChecklistLength,
        maxStoredTickedLength,
        maxStoredTimeNotesLength,
        maxStoredTimePlaceLength,
        maxStoredTimeSubtasksLength,
        seriesVariationIdOf,
        timeChecklistIdOf;
import 'place_rows.dart' show maxStoredLinksLength, maxStoredPlaceLength;
import 'record_kinds.dart';
import 'schedule_mapping.dart';
import 'sketch_rows.dart' show sketchRowsError;

export 'record_kinds.dart' show Row;

const exportFormat = 'lifeflow-export';

/// Version of the envelope layout. Bump when the envelope itself changes.
const exportFormatVersion = 1;

/// A real export is far smaller; refuse to parse anything bigger (SR-14).
const maxExportBytes = 64 * 1024 * 1024;

const exportNotice =
    'This file is an unencrypted copy of one LifeFlow profile. Keep it '
    'somewhere safe. It contains no password, key or sign-in token.';

const _governanceTables = ['auditLog', 'outbox', 'eventLog', 'opDedupe'];

/// The tables an export carries. A test guards that this list plus
/// [notExportedTables] covers every table of the schema, so a new table
/// cannot be forgotten (LF-INV-SEC-010).
final List<String> exportedTables = [
  'profiles',
  'workspaces',
  for (final k in recordKinds) k.exportKey,
  ..._governanceTables,
];

/// Tables that are deliberately NOT exported. `restoreSnapshots` holds the
/// undo copy of the last restore (an export itself); exporting it would nest
/// old data in every file. `syncBase` and `syncState` are this device's
/// sync bookkeeping (P04 T1): another device or a restore starts its own.
/// `spaceMembers` (P04b T8) is a cache of the server's members of shared
/// spaces, which are not in a personal export either (ADR-0060).
/// syncFileOrphans (S5-4d, ADR-0161) is this device's view of the server.
const notExportedTables = ['restoreSnapshots', 'syncBase', 'syncState', 'syncReviews', 'spaceMembers', 'syncParked', 'searchPending', 'documentLinkIndex', 'documentFileIndex', 'pdfTextState', 'syncFileOrphans'];

/// P05a T5 (ADR-0070): payload key of the ids, by kind, that exported rows
/// point to and that are in a shared space, so not in the file. Absent when
/// there are none (files stay as they were).
const inSpacesKey = 'inSpaces';

/// A file that must not be restored. [message] is safe to show to the user and
/// never echoes file contents.
class ExportRejected implements Exception {
  const ExportRejected(this.kind, this.message);
  final RestoreRejection kind;
  final String message;
  @override
  String toString() => 'ExportRejected($kind): $message';
}

/// A validated export. Construct only through [ProfileExport.parse].
class ParsedExport {
  ParsedExport._(this.schemaVersion, this.exportedAt, this._payload,
      this.profile, this.workspaces, this.records, this.auditLog,
      this.outbox, this.eventLog, this.opDedupe);

  final int schemaVersion;
  final DateTime exportedAt;
  final Map<String, Object?> _payload;

  final Profile profile;
  final List<Workspace> workspaces;

  /// Validated record rows by kind name (see [recordKinds]), as JSON.
  final Map<String, List<Row>> records;
  final List<AuditLogData> auditLog;
  final List<OutboxData> outbox;
  final List<EventLogData> eventLog;
  final List<OpDedupeData> opDedupe;

  List<TaskList> get taskLists => [for (final r in records['taskList']!) TaskList.fromJson(r)];
  List<Task> get tasks => [for (final r in records['task']!) Task.fromJson(r)];

  String get profileId => profile.id;
  String get workspaceId => profile.activeWorkspaceId;
  String get displayName => profile.displayName;
  int get taskCount => records['task']!.length;

  /// The validated payload (read-only use).
  Map<String, Object?> get payload => _payload;

  /// The account the exported profile was bound to, if any.
  String? get accountId => profile.accountId;
  String? get accountProvider => profile.accountProvider;

  /// The same records placed in ANOTHER profile and workspace: the profile of
  /// the same account on another device (ADR-0025, T7c). Until sync (P04)
  /// each device gives an account its own profile and workspace ids, so the
  /// container ids are mapped; record ids are kept, which is what lets two
  /// exports of the same device compare. Governance history is kept as
  /// written (it records what happened where it happened).
  ParsedExport rebasedOnto({required String profileId, required String workspaceId}) {
    final fromWs = this.workspaceId;
    final fromProfile = this.profileId;
    String ws(String w) => w == fromWs ? workspaceId : w;
    String owner(String o) => o == fromProfile ? profileId : o;
    return ParsedExport._(
      schemaVersion,
      exportedAt,
      _payload,
      profile.copyWith(id: profileId, activeWorkspaceId: workspaceId),
      // The target profile's own workspace already exists.
      [
        for (final w in workspaces)
          if (w.id != fromWs) w.copyWith(ownerId: owner(w.ownerId))
      ],
      {
        for (final e in records.entries)
          e.key: [
            for (final r in e.value)
              Row.of(r)
                ..['workspaceId'] = ws(r['workspaceId'] as String)
                ..['ownerId'] = owner(r['ownerId'] as String)
          ]
      },
      auditLog,
      [for (final o in outbox) o.copyWith(workspaceId: ws(o.workspaceId))],
      eventLog,
      [for (final d in opDedupe) d.copyWith(workspaceId: ws(d.workspaceId))],
    );
  }
}

class ProfileExport {
  const ProfileExport._();

  // --- export ---------------------------------------------------------------

  /// Builds the export text for the single profile in [db]. Reads one
  /// consistent snapshot. [now] is injectable for tests.
  static Future<String> build(AppDatabase db, {DateTime? now}) async {
    final payload = await db.transaction(() => payloadOf(db));
    return seal(payload, schemaVersion: db.schemaVersion, now: now);
  }

  /// The export payload of [db], read in the CALLER's transaction (if any).
  /// Includes tombstones: they are part of the data (SYNC-004).
  ///
  /// P04b T8 (ADR-0060, p04b-plan.md B14): only the PERSONAL workspace. A
  /// shared space in the same store holds other people's data; it is never
  /// part of the personal export, nor of the restore and join snapshots
  /// built from this. Governance rows of the shared spaces' operations stay
  /// out too.
  static Future<Map<String, Object?>> payloadOf(AppDatabase db) async {
    final profiles = await db.select(db.profiles).get();
    final all = await db.select(db.workspaces).get();
    final shared = {for (final w in all) if (w.kind == 'shared') w.id};
    final personal = [for (final w in all) if (w.kind != 'shared') w];
    final dedupe = await db.select(db.opDedupe).get();
    final sharedOps = {for (final d in dedupe) if (shared.contains(d.workspaceId)) d.operationId};
    // A profile whose active workspace is a shared space exports as showing
    // its personal one.
    final home = personal.where((w) => profiles.any((p) => p.id == w.ownerId)).firstOrNull;
    final kept = <String, List<Row>>{}, sharedIds = <String, Set<String>>{};
    for (final k in recordKinds) {
      final list = kept[k.name] = [];
      final there = sharedIds[k.name] = {};
      for (final r in await k.readAll(db)) {
        if (shared.contains(r['workspaceId'])) {
          there.add(r['id'] as String);
        } else {
          list.add(r);
        }
      }
    }
    // P05a T5 (ADR-0070): what a personal row points to that was moved into
    // a shared space (a goal link's goal, a reminder's task, the parent of a
    // deleted subtask). Only the ids, which the pointing rows hold already;
    // the reader accepts these as outside the file, restore drops or clears
    // what points to them (as for any record that will not exist).
    final exported = {for (final e in kept.entries) e.key: {for (final r in e.value) r['id'] as String}};
    final inSpaces = <String, Set<String>>{};
    for (final e in kept.entries) {
      for (final r in e.value) {
        for (final (kind, id) in pointersOf(e.key, r)) {
          if (!(exported[kind]?.contains(id) ?? false) && (sharedIds[kind]?.contains(id) ?? false)) {
            (inSpaces[kind] ??= {}).add(id);
          }
        }
      }
    }
    return <String, Object?>{
      'profiles': [
        for (final r in profiles)
          (home != null && shared.contains(r.activeWorkspaceId) ? r.copyWith(activeWorkspaceId: home.id) : r).toJson()
      ],
      'workspaces': [for (final r in personal) r.toJson()],
      for (final k in recordKinds) k.exportKey: kept[k.name],
      if (inSpaces.isNotEmpty)
        inSpacesKey: {
          for (final kind in inSpaces.keys.toList()..sort()) kind: inSpaces[kind]!.toList()..sort()
        },
      'auditLog': [
        for (final r in await db.select(db.auditLog).get())
          if (!sharedOps.contains(r.operationId)) r.toJson()
      ],
      'outbox': [
        for (final r in await db.select(db.outbox).get())
          if (!shared.contains(r.workspaceId)) r.toJson()
      ],
      'eventLog': [
        for (final r in await db.select(db.eventLog).get())
          if (!sharedOps.contains(r.operationId)) r.toJson()
      ],
      'opDedupe': [for (final r in dedupe) if (!shared.contains(r.workspaceId)) r.toJson()],
    };
  }

  /// Wraps [payload] in the envelope with counts and checksum. Public so tests
  /// can build files that are structurally wrong but correctly sealed.
  static String seal(Map<String, Object?> payload,
      {required int schemaVersion, DateTime? now}) {
    final counts = {
      for (final t in exportedTables) t: (payload[t] as List?)?.length ?? 0
    };
    return jsonEncode({
      'format': exportFormat,
      'formatVersion': exportFormatVersion,
      'schemaVersion': schemaVersion,
      'exportedAt': (now ?? DateTime.now()).toUtc().toIso8601String(),
      'notice': exportNotice,
      'counts': counts,
      'checksumSha256': _checksum(payload),
      'payload': payload,
    });
  }

  static String _checksum(Map<String, Object?> payload) =>
      sha256.convert(utf8.encode(jsonEncode(payload))).toString();

  // --- import: validate ------------------------------------------------------

  /// Validates [text] and returns the typed data, or throws [ExportRejected].
  /// Writes nothing. [currentSchemaVersion] is the schema this app runs.
  static ParsedExport parse(String text,
      {required int currentSchemaVersion, int maxBytes = maxExportBytes}) {
    if (text.length > maxBytes) {
      throw const ExportRejected(RestoreRejection.tooLarge,
          'This file is too large to be a LifeFlow export.');
    }
    final Object? decoded;
    try {
      decoded = jsonDecode(text);
    } on FormatException {
      throw const ExportRejected(RestoreRejection.notAnExport,
          'This is not a LifeFlow export file.');
    }
    if (decoded is! Map || decoded['format'] != exportFormat) {
      throw const ExportRejected(RestoreRejection.notAnExport,
          'This is not a LifeFlow export file.');
    }
    final formatVersion = decoded['formatVersion'];
    final schemaVersion = decoded['schemaVersion'];
    if (formatVersion is! int || schemaVersion is! int) {
      throw const ExportRejected(RestoreRejection.notAnExport,
          'This is not a LifeFlow export file.');
    }
    // AC-20a.2: a newer file is rejected BEFORE anything else, because we may
    // not understand its checksum or layout.
    if (formatVersion > exportFormatVersion || schemaVersion > currentSchemaVersion) {
      throw const ExportRejected(RestoreRejection.newerVersion,
          'This export was made by a newer version of LifeFlow. Update the '
          'app, then try again.');
    }
    final payload = decoded['payload'];
    final checksum = decoded['checksumSha256'];
    if (payload is! Map || checksum is! String) {
      throw const ExportRejected(RestoreRejection.notAnExport,
          'This is not a LifeFlow export file.');
    }
    final map = payload.cast<String, Object?>();
    if (_checksum(map) != checksum) {
      throw const ExportRejected(RestoreRejection.corrupted,
          'This file was changed or damaged and cannot be restored.');
    }
    final counts = decoded['counts'];
    if (counts is! Map ||
        exportedTables.any((t) => counts[t] != (map[t] as List?)?.length)) {
      throw const ExportRejected(RestoreRejection.invalidContents,
          'This file is incomplete and cannot be restored.');
    }
    final exportedAt = DateTime.tryParse('${decoded['exportedAt']}') ??
        DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);

    _upgradeOlderSchema(map, schemaVersion);
    return _decode(map, schemaVersion, exportedAt);
  }

  /// Brings a payload written by an older schema up to the current one by
  /// filling what was added since (additive migrations only, VS-04).
  static void _upgradeOlderSchema(Map<String, Object?> map, int fromSchema) {
    // The store's schema, not the records': v30 (ADR-0150) added the sketches' tables
    // and changed no synced record, so the record schema stayed 29.
    if (fromSchema < AppDatabase.currentSchemaVersion) {
      // A record table added since (member cards v15, documents v16, the
      // assistant's history v18 (ADR-0082), sketches v30) did not exist: none of
      // its rows.
      for (final k in recordKinds) {
        map.putIfAbsent(k.exportKey, () => <Object?>[]);
      }
    }
    if (fromSchema < 29) {
      // Schema v29 (ADR-0144): no document was in a folder.
      for (final r in (map['documents'] as List? ?? const []).whereType<Map>()) {
        r.putIfAbsent('folderId', () => null);
      }
    }
    if (fromSchema < 27) {
      // Schema v27 (ADR-0122): events had no notes.
      for (final r in (map['events'] as List? ?? const []).whereType<Map>()) {
        r.putIfAbsent('notes', () => null);
      }
    }
    if (fromSchema < 26) {
      // Schema v26 (ADR-0120): no subtask locks; no subtasks ticked for one time.
      for (final r in (map['tasks'] as List? ?? const []).whereType<Map>()) {
        r.putIfAbsent('lockSubtasks', () => false);
      }
      for (final r in (map['timeChecklists'] as List? ?? const []).whereType<Map>()) {
        r.putIfAbsent('doneSubtasks', () => null);
      }
    }
    if (fromSchema < 25) {
      // Schema v25 (ADR-0119): a time had no notes, place or subtasks of its own.
      for (final r in (map['timeChecklists'] as List? ?? const []).whereType<Map>()) {
        r.putIfAbsent('notes', () => null);
        r.putIfAbsent('place', () => null);
        r.putIfAbsent('subtasks', () => null);
      }
    }
    if (fromSchema < 24) {
      // Schema v24 (ADR-0118): tasks and events had no files.
      for (final key in const ['tasks', 'events']) {
        for (final r in (map[key] as List? ?? const []).whereType<Map>()) {
          r.putIfAbsent('files', () => null);
        }
      }
    }
    if (fromSchema < 23) {
      // Schema v23 (ADR-0117): tasks had no checklist (and their times none).
      for (final r in (map['tasks'] as List? ?? const []).whereType<Map>()) {
        r.putIfAbsent('checklist', () => null);
      }
    }
    if (fromSchema < 22) {
      // Schema v22 (ADR-0116): tasks and events had no place and no links.
      for (final key in const ['tasks', 'events']) {
        for (final r in (map[key] as List? ?? const []).whereType<Map>()) {
          r.putIfAbsent('place', () => null);
          r.putIfAbsent('links', () => null);
        }
      }
    }
    if (fromSchema < 21) {
      // Schema v21 (ADR-0097): an extra time did not repeat; a tick was of the task's own rule.
      for (final r in (map['extraTimes'] as List? ?? const []).whereType<Map>()) {
        r.putIfAbsent('interval', () => 1);
        r.putIfAbsent('monthEndRule', () => 'skip');
        r.putIfAbsent('weekStart', () => 1);
      }
    }
    if (fromSchema < 19) {
      // Schema v19 (ADR-0094): nothing was archived or deleted for good.
      for (final key in const ['taskLists', 'tasks', 'events', 'documents']) {
        for (final r in (map[key] as List? ?? const []).whereType<Map>()) {
          r.putIfAbsent('archivedAt', () => null);
          r.putIfAbsent('purgedAt', () => null);
        }
      }
    }
    if (fromSchema < 2) {
      for (final p in (map['profiles'] as List).cast<Map<String, Object?>>()) {
        p.putIfAbsent('signedOut', () => false); // schema v2 (ADR-0024)
      }
    }
    if (fromSchema < 5) {
      // Schema v4 (P02 T3): planning and calendar tables did not exist.
      // Schema v5 (P03 T2): execution, measurement, habit and goal tables
      // did not exist, and tasks had no aggregation or habit flag.
      for (final k in recordKinds) {
        map.putIfAbsent(k.exportKey, () => <Object?>[]);
      }
      final tasks = map['tasks'];
      if (tasks is List) {
        for (final t in tasks) {
          if (t is Map) {
            t.putIfAbsent('targetAggregation', () => 'sum');
            t.putIfAbsent('isHabit', () => false);
          }
        }
      }
    }
    if (fromSchema < 6) {
      // Schema v6 (P03 T4): tasks had no tracking start.
      final tasks = map['tasks'];
      if (tasks is List) {
        for (final t in tasks) {
          if (t is Map) t.putIfAbsent('trackedSince', () => null);
        }
      }
    }
    if (fromSchema < 9) {
      // Schema v9 (dogfooding F3): tasks had no notes.
      for (final t in (map['tasks'] as List? ?? const []).whereType<Map>()) {
        t.putIfAbsent('notes', () => null);
      }
    }
    if (fromSchema < 8) {
      // Schema v8 (P03 UX U6): the profile had no result policy.
      for (final p in (map['profiles'] as List? ?? const []).whereType<Map>()) {
        p.putIfAbsent('manualResults', () => 'target');
      }
    }
    if (fromSchema < 10) {
      // Schema v10 (P04 T1): the result policy was kept on the profile; it is
      // now a setting of the workspace, which syncs ('target' needs no row).
      final settings = <Object?>[];
      for (final p in (map['profiles'] as List? ?? const []).whereType<Map>()) {
        final ws = p['activeWorkspaceId'];
        if (p['manualResults'] == 'tick' && ws is String) {
          settings.add({
            'id': ws,
            'workspaceId': ws,
            'ownerId': p['id'],
            'version': 1,
            'createdAt': p['createdAt'],
            'updatedAt': p['createdAt'],
            'deletedAt': null,
            'deletedBy': null,
            'manualResults': 'tick',
          });
        }
      }
      map['workspaceSettings'] = settings;
    }
    if (fromSchema < 7) {
      // Schema v7 (P03 UX U2): no colours, no event lists, no order keys.
      // Keys keep the order the app showed: by creation, then file order.
      final rows = <UnkeyedRow>[];
      for (final (kind, key) in const [('taskList', 'taskLists'), ('task', 'tasks'), ('event', 'events')]) {
        final list = map[key];
        if (list is! List) continue;
        for (final r in list) {
          if (r is! Map) continue;
          r.putIfAbsent('colorIndex', () => null);
          if (kind == 'event') r.putIfAbsent('listId', () => null);
          final id = r['id'], ws = r['workspaceId'], at = r['createdAt'];
          if (id is String && ws is String && at is int) {
            rows.add(UnkeyedRow(
              kind: kind,
              id: id,
              workspaceId: ws,
              createdAt: at,
              parentTaskId: kind == 'task' && r['parentTaskId'] is String ? r['parentTaskId'] as String : null,
              listId: kind == 'task' && r['taskListId'] is String ? r['taskListId'] as String : null,
            ));
          }
        }
      }
      final keys = backfillOrderKeys(rows);
      for (final key in const ['taskLists', 'tasks', 'events']) {
        final list = map[key];
        if (list is! List) continue;
        for (final r in list) {
          // A row the reader cannot use is refused by _decode afterwards.
          if (r is Map && keys[r['id']] != null) r.putIfAbsent('orderKey', () => keys[r['id']]);
        }
      }
    }
  }

  static ParsedExport _decode(
      Map<String, Object?> map, int schemaVersion, DateTime exportedAt) {
    Never bad(String why) => throw ExportRejected(
        RestoreRejection.invalidContents,
        'This file has contents that cannot be restored ($why).');

    List<T> rows<T>(String key, T Function(Map<String, dynamic>) read) {
      final raw = map[key];
      if (raw is! List) bad('missing $key');
      try {
        return [for (final r in raw) read((r as Map).cast<String, dynamic>())];
      } catch (_) {
        bad('unreadable $key');
      }
    }

    final profiles = rows('profiles', Profile.fromJson);
    final workspaces = rows('workspaces', Workspace.fromJson);
    final audit = rows('auditLog', AuditLogData.fromJson);
    final outbox = rows('outbox', OutboxData.fromJson);
    final events = rows('eventLog', EventLogData.fromJson);
    final dedupe = rows('opDedupe', OpDedupeData.fromJson);

    // Record tables: each row must parse with its table's own reader; the
    // JSON round trip normalizes it.
    final records = <String, List<Row>>{};
    for (final k in recordKinds) {
      final raw = map[k.exportKey];
      if (raw is! List) bad('missing ${k.exportKey}');
      final list = <Row>[];
      try {
        for (final r in raw) {
          list.add((r as Map).cast<String, dynamic>());
        }
        k.checkRows(list);
      } catch (_) {
        bad('unreadable ${k.exportKey}');
      }
      records[k.name] = list;
    }

    // One profile per store (SR-03, WA-001).
    if (profiles.length != 1) bad('expected one profile');
    final profile = profiles.single;
    if (!const {'target', 'tick'}.contains(profile.manualResults)) bad('an unknown result policy');
    final wsIds = {for (final w in workspaces) w.id};
    if (wsIds.length != workspaces.length) bad('duplicate workspaces');
    final home = workspaces.where((w) => w.id == profile.activeWorkspaceId);
    if (home.length != 1 || home.single.ownerId != profile.id) {
      bad('profile and workspace do not match');
    }
    if (workspaces.any((w) => w.ownerId != profile.id)) {
      bad('a workspace belongs to another profile');
    }
    // P04 T1: one settings row per workspace, keyed by it, with a known policy.
    for (final s in records['workspaceSettings']!) {
      if (s['id'] != s['workspaceId']) bad('settings of another workspace');
      if (!const {'target', 'tick'}.contains(s['manualResults'])) bad('an unknown result policy');
    }

    // Unique primary keys, so the write cannot half-succeed on a duplicate.
    void unique(Iterable<String> ids, String what) {
      final seen = <String>{};
      for (final id in ids) {
        if (!seen.add(id)) bad('duplicate $what');
      }
    }

    final ids = <String, Set<String>>{};
    for (final k in recordKinds) {
      unique(records[k.name]!.map((r) => r['id'] as String), k.exportKey);
      ids[k.name] = {for (final r in records[k.name]!) r['id'] as String};
      if (records[k.name]!.any((r) => !wsIds.contains(r['workspaceId']))) {
        bad('a row points to an unknown workspace');
      }
    }
    unique(audit.map((r) => r.auditId), 'audit rows');
    unique(events.map((r) => r.eventId), 'events');
    unique(dedupe.map((r) => r.operationId), 'operations');
    unique(outbox.map((r) => '${r.operationId}/${r.entityType}/${r.entityId}'), 'outbox rows');
    if (outbox.any((o) => !wsIds.contains(o.workspaceId)) ||
        dedupe.any((d) => !wsIds.contains(d.workspaceId))) {
      bad('a row points to an unknown workspace');
    }

    // P05a T5 (ADR-0070): the ids the file says are in a shared space.
    final inSpaces = <String, Set<String>>{};
    final rawInSpaces = map[inSpacesKey];
    if (rawInSpaces != null) {
      if (rawInSpaces is! Map) bad('unreadable $inSpacesKey');
      for (final e in rawInSpaces.entries) {
        final list = e.value;
        if (!(referableKinds.contains(e.key) || e.key == 'schedule') || list is! List || list.any((x) => x is! String)) {
          bad('unreadable $inSpacesKey');
        }
        final set = inSpaces[e.key as String] = {for (final x in list) x as String};
        if (set.any((x) => ids[e.key]?.contains(x) ?? false)) bad('a record is both in the file and in a space');
      }
    }

    // References resolve inside the file, or to a record in a shared space.
    bool known(String kind, Object? id) =>
        (ids[kind]?.contains(id) ?? false) || (inSpaces[kind]?.contains(id) ?? false);
    final tasks = [for (final r in records['task']!) Task.fromJson(r)];
    if (tasks.any((t) => t.taskListId != null && !known('taskList', t.taskListId))) {
      bad('a task points to an unknown list');
    }
    final parent = <String, String?>{};
    for (final t in tasks) {
      if (t.parentTaskId != null && !known('task', t.parentTaskId)) {
        bad('a task points to an unknown parent');
      }
      parent[t.id] = t.parentTaskId;
    }
    // The hierarchy must be acyclic (LF-INV-TASK-003). Depth is NOT enforced
    // here: existing deeper data stays valid (GS-18).
    for (final start in parent.keys) {
      var cur = start;
      var steps = 0;
      while (parent[cur] != null) {
        cur = parent[cur]!;
        if (++steps > parent.length) bad('the task hierarchy has a cycle');
      }
    }
    for (final e in records['event']!) {
      final c = e['calendarId'];
      if (c != null && !known('calendar', c)) bad('an event points to an unknown calendar');
    }
    // UX5 (ADR-0116): a place and links are text of a bounded size (read
    // leniently afterwards: a damaged value shows as none).
    for (final kind in const ['task', 'event']) {
      for (final r in records[kind]!) {
        final place = r['place'], links = r['links'];
        if (place != null && (place is! String || place.length > maxStoredPlaceLength)) bad('a $kind has an unreadable place');
        if (links != null && (links is! String || links.length > maxStoredLinksLength)) bad('a $kind has unreadable links');
        // UX7 (ADR-0118): its files, text of a bounded size.
        final files = r['files'];
        if (files != null && (files is! String || files.length > maxStoredFilesLength)) bad('a $kind has unreadable files');
      }
    }
    // UX11 (ADR-0122): an event's notes are text of a bounded size.
    for (final r in records['event']!) {
      final notes = r['notes'];
      if (notes != null && (notes is! String || notes.length > maxStoredTimeNotesLength)) bad('an event has unreadable notes');
    }
    // UX6 (ADR-0117): a task's checklist is text of a bounded size.
    for (final r in records['task']!) {
      final checklist = r['checklist'];
      if (checklist != null && (checklist is! String || checklist.length > maxStoredChecklistLength)) {
        bad('a task has an unreadable checklist');
      }
    }
    // Dependent rows point to existing records (a task or an event; a goal;
    // both ends of a goal link).
    for (final k in recordKinds) {
      for (final r in records[k.name]!) {
        for (final (type, id) in requiredRefsOf(k.name, r)) {
          final allowed = switch (k.name) {
            'milestone' => type == 'goal',
            'goalLink' => type == 'goal' || type == 'task' || type == 'event',
            // P05a T3: a revision needs its document; a document link its
            // document and a task, an event or a goal.
            'documentRevision' || 'documentPin' => type == 'document', // UX25: a pin, its document
            'sketch' => type == 'document', // S5-2: a sketch is its entry's content
            'sketchRevision' => type == 'sketch',
            'documentLink' => type == 'document' || type == 'task' || type == 'event' || type == 'goal',
            // P06 T3: a message and a proposal need their session.
            'aiMessage' || 'aiProposal' => type == 'aiSession',
            // P06c E3 (ADR-0097): a change to one time of a repeating extra time
            // points to the extra time; so does the tick of one.
            'exception' => type == 'task' || type == 'event' || type == 'extraTime',
            'completion' => type == 'task' || type == 'extraTime',
            'timeChecklist' || 'seriesVariation' => type == 'task' || type == 'extraTime', // UX6, UX8
            _ => type == 'task' || type == 'event',
          };
          if (!allowed || !known(type, id)) bad('a ${k.name} points to an unknown item');
        }
      }
    }
    // Optional references, when set, resolve inside the file too.
    for (final (kind, field, target) in optionalRefs) {
      for (final r in records[kind]!) {
        final v = r[field];
        if (v != null && !known(target, v)) bad('a $kind points to an unknown $target');
      }
    }
    // P03 rows are well-formed (values, states, keyed ids).
    final p03 = executionRowsError(records);
    if (p03 != null) bad(p03);
    // P05a T3: documents as a command would have written them.
    final p05 = documentRowsError(records);
    if (p05 != null) bad(p05);
    // UX25 (ADR-0141): pins as a command would have written them.
    final pinned = pinRowsError(records['documentPin']!);
    if (pinned != null) bad(pinned);
    // S5-2 (ADR-0150): sketches as a command would have written them.
    final sketched = sketchRowsError(records);
    if (sketched != null) bad(sketched);
    // P06 T3: the assistant's history as a command would have written it.
    final p06 = aiRowsError(records);
    if (p06 != null) bad(p06);
    // P03 UX U2: colours from the palette, well-formed order keys.
    final organized = organizeRowsError(records);
    if (organized != null) bad(organized);
    // Schedules and exceptions are well-formed and valid (dates, zones, rule).
    final scheduled = <String>{};
    try {
      for (final r in records['schedule']!) {
        readSchedule(Schedule.fromJson(r));
        scheduled.add(r['id'] as String);
      }
      // P06c E3: an extra time is valid as a command would have written it.
      for (final r in records['extraTime']!) {
        readExtra(ExtraTime.fromJson(r));
      }
      for (final r in records['exception']!) {
        exceptionOf(OccurrenceException.fromJson(r));
        if (r['subjectType'] == 'extraTime') continue;
        final sid = scheduleIdOf(r['subjectType'] as String, r['subjectId'] as String);
        if (!scheduled.contains(sid) && !(inSpaces['schedule']?.contains(sid) ?? false)) {
          bad('an exception belongs to an item without a schedule');
        }
      }
      for (final r in records['completion']!) {
        final c = OccurrenceCompletion.fromJson(r);
        final date = LocalDate.parse(c.originalDate);
        if (c.id != (c.extraId == null ? completionIdOf(c.taskId, date) : extraCompletionIdOf(c.extraId!, date))) {
          bad('a completion id does not match its task and date');
        }
      }
      // UX6 (ADR-0117): a time's checklist is keyed as the tick of that time,
      // and its lists are text of a bounded size (read leniently afterwards).
      for (final r in records['timeChecklist']!) {
        final c = TimeChecklistRow.fromJson(r);
        final date = c.originalDate == null ? null : LocalDate.parse(c.originalDate!);
        if ((c.extraId == null && date == null) || c.id != timeChecklistIdOf(c.taskId, originalDate: date, extraId: c.extraId)) {
          bad('a checklist id does not match its task and time');
        }
        if ((c.items?.length ?? 0) > maxStoredChecklistLength || (c.ticked?.length ?? 0) > maxStoredTickedLength) {
          bad('a time has an unreadable checklist');
        }
        if (_tooLong(c.notes, c.place, c.subtasks) || (c.doneSubtasks?.length ?? 0) > maxStoredTimeSubtasksLength) {
          bad('a time has unreadable variations');
        }
      }
      // UX8 (ADR-0119): a repeat's variations are keyed to the task and the
      // extra time, and are text of a bounded size.
      for (final r in records['seriesVariation']!) {
        final s = SeriesVariationRow.fromJson(r);
        if (s.id != seriesVariationIdOf(s.taskId, extraId: s.extraId)) bad('a repeat\'s variation id does not match its task');
        if ((s.items?.length ?? 0) > maxStoredChecklistLength || _tooLong(s.notes, s.place, s.subtasks)) {
          bad('a repeat has unreadable variations');
        }
      }
    } on BadScheduleRow catch (e) {
      bad(e.why);
    } on FormatException {
      bad('a date cannot be read');
    } on ArgumentError {
      bad('a date does not exist');
    }

    return ParsedExport._(schemaVersion, exportedAt, map, profile, workspaces,
        records, audit, outbox, events, dedupe);
  }

  // --- import: write ----------------------------------------------------------

  /// Writes [data] into the EMPTY store [db] in one transaction. The restored
  /// profile is a guest: it carries no account binding and is not locked, so an
  /// account is never linked to two profiles (ADR-0008, ADR-0024), and it is
  /// the active profile of its own store, like every store (SR-03).
  static Future<void> writeInto(AppDatabase db, ParsedExport data) async {
    await db.transaction(() async {
      if ((await db.select(db.profiles).get()).isNotEmpty) {
        throw StateError('the target store is not empty');
      }
      await db.batch((b) {
        b.insertAll(db.profiles, [
          data.profile.copyWith(
            accountId: const Value(null),
            accountProvider: const Value(null),
            signedOut: false,
            isActive: true,
          )
        ]);
        b.insertAll(db.workspaces, data.workspaces);
        final records = withinFile(data.records);
        for (final k in recordKinds) {
          k.insertAll(b, db, records[k.name]!); // FTS triggers index titles
        }
        b.insertAll(db.opDedupe, data.opDedupe);
        b.insertAll(db.auditLog, data.auditLog);
        b.insertAll(db.outbox, data.outbox);
        b.insertAll(db.eventLog, data.eventLog);
      });
    });
  }
}

/// P05a T5 (ADR-0070): every record (kind, id) a row of [kind] points to, as
/// the reader checks them: its required references, its optional ones, a
/// task's list and parent, an exception's schedule.
List<(String, String)> pointersOf(String kind, Row r) => [
      ...requiredRefsOf(kind, r),
      for (final (k, field, target) in optionalRefs)
        if (k == kind && r[field] is String) (target, r[field] as String),
      if (kind == 'task' && r['taskListId'] is String) ('taskList', r['taskListId'] as String),
      if (kind == 'task' && r['parentTaskId'] is String) ('task', r['parentTaskId'] as String),
      if (kind == 'exception' && r['subjectType'] != 'extraTime')
        ('schedule', scheduleIdOf(r['subjectType'] as String, r['subjectId'] as String)),
    ];

/// P05a T5 (ADR-0070): [records] without what points outside them (to a
/// record in a shared space, see [inSpacesKey]), as a restore treats any
/// record that will not exist: a row that needs it is left out, an optional
/// reference to it, a task's list or parent, is cleared. A file whose
/// references all resolve is returned unchanged.
Map<String, List<Row>> withinFile(Map<String, List<Row>> records) {
  final out = {for (final e in records.entries) e.key: [...e.value]};
  Map<String, Set<String>> idsOf() => {
        for (final e in out.entries) e.key: {for (final r in e.value) r['id'] as String}
      };
  // Repeat: leaving a row out can leave another without its record.
  for (var dropped = true; dropped;) {
    dropped = false;
    final ids = idsOf();
    for (final e in out.entries) {
      final before = e.value.length;
      e.value.removeWhere((r) => requiredRefsOf(e.key, r).any((p) => !(ids[p.$1]?.contains(p.$2) ?? false)));
      if (e.value.length != before) dropped = true;
    }
  }
  final ids = idsOf();
  final cleared = <(String, String, String)>[
    ...optionalRefs,
    ('task', 'taskListId', 'taskList'),
    ('task', 'parentTaskId', 'task'),
  ];
  for (final e in out.entries) {
    for (var i = 0; i < e.value.length; i++) {
      final r = e.value[i];
      for (final (kind, field, target) in cleared) {
        final v = r[field];
        if (kind == e.key && v != null && !(ids[target]?.contains(v) ?? false)) {
          e.value[i] = Row.of(e.value[i])..[field] = null;
        }
      }
    }
  }
  return out;
}

/// UX8 (ADR-0119): notes, a place or subtasks of a time or a repeat that are
/// longer than any command writes.
bool _tooLong(String? notes, String? place, String? subtasks) =>
    (notes?.length ?? 0) > maxStoredTimeNotesLength ||
    (place?.length ?? 0) > maxStoredTimePlaceLength ||
    (subtasks?.length ?? 0) > maxStoredTimeSubtasksLength;
