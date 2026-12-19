// P04 T4 (ADR-0057; p04-plan.md D4, D5, D11, D15): turning sync on, joining,
// undoing a join, turning it off and deleting the server copy, for the
// active profile's store. Keys stay in secure storage (WorkspaceKeyring);
// the server sees wrapped keys and sealed records only (ADR-0052).
import 'dart:async';
import 'dart:convert';

import 'package:application/application.dart';
import 'package:cryptography/cryptography.dart' show SecretKey;
import 'package:drift/drift.dart' show BooleanExpressionOperators, OrderingTerm, TableUpdateQuery, Variable;
import 'package:foundation/foundation.dart';
import 'package:uuid/uuid.dart';

import '../app_database.dart';
import '../command_gateway.dart';
import '../profile_store.dart';
import '../record_kinds.dart';
import 'passphrase_policy.dart';
import 'recovery_key.dart';
import 'sealing.dart';
import 'file_sync.dart';
import 'sync_engine.dart';
import 'sync_review_handler.dart';
import 'sync_setup_handler.dart';
import 'workspace_keyring.dart';

class DriftSyncService implements SyncService {
  DriftSyncService({
    required this.db,
    required this.gateway,
    required this.remote,
    required this.keyring,
    this.transfer,
    this.log,
    this.files,
    this.fileStore,
    this.clock,
    this.orphanGrace = const Duration(days: 30),
  }) : _store = ProfileStore(db);

  /// For tests: the engine's clock, and how long a file no record names stays
  /// on the server (S5-4d, ADR-0161).
  final DateTime Function()? clock;
  final Duration orphanGrace;

  /// S5-4b (ADR-0159): the server's files and this profile's own store. Both
  /// set: a sketch's files sync with its records; otherwise they stay here.
  final RemoteFiles? files;
  final AttachmentService? fileStore;

  /// P04 T6: every sync that did not end up to date, for the device's local
  /// log (counts and the kind of failure; never content or a key).
  final void Function(String line)? log;

  final AppDatabase db;
  final DriftCommandGateway gateway;
  final RemoteGateway remote;
  final WorkspaceKeyring keyring;

  /// Saves this device's data before "use the account's data" (D5).
  final DataTransferService? transfer;
  final ProfileStore _store;

  /// The recovery key offered and not confirmed yet.
  (KeySetup, (int, int))? _offer;

  /// The sync running now; another syncNow waits for it (T5).
  Future<SyncReport>? _running;
  final _changed = StreamController<void>.broadcast();

  /// The profile and its PERSONAL workspace (P04b T8, ADR-0060): this
  /// service syncs the personal workspace; shared spaces have their own sync
  /// (T11), whichever one is shown.
  Future<(String profileId, String ws)> _active() async {
    final ctx = await _store.personalContext();
    if (ctx == null) throw const SyncSetupException(SyncSetupProblem.failed);
    return (ctx.actor.id, ctx.workspaceId);
  }

  /// The sync state of the personal workspace, or of the account's workspace
  /// it joined (P04a); never a shared space's.
  Future<SyncStateRow?> _state() async {
    final shared = {
      for (final w in await (db.select(db.workspaces)..where((w) => w.kind.equals('shared'))).get()) w.id
    };
    return (await db.select(db.syncState).get()).where((s) => !shared.contains(s.workspaceId)).firstOrNull;
  }

  static SyncSetupProblem _problemOf(RemoteFailure e) => switch (e.kind) {
        RemoteFailureKind.unavailable => SyncSetupProblem.offline,
        RemoteFailureKind.signedOut => SyncSetupProblem.signedOut,
        RemoteFailureKind.notYours => SyncSetupProblem.notYours,
        RemoteFailureKind.refused => SyncSetupProblem.failed,
      };

  @override
  Future<SyncStatus> status() async {
    final s = await _state();
    final snap = await (db.select(db.restoreSnapshots)..where((x) => x.id.equals(syncJoinSnapshotId))).getSingleOrNull();
    if (s == null) return SyncStatus(on: false, canUndoJoin: snap != null);
    final pending = (await db.customSelect(
            "SELECT count(*) AS n FROM outbox WHERE status = 'pending' AND workspace_id = ? "
            "AND entity_type IN (${recordKinds.map((k) => "'${k.name}'").join(',')})",
            variables: [Variable<String>(s.workspaceId)]).getSingle())
        .read<int>('n');
    final reviews = (await (db.select(db.syncReviews)
              ..where((r) => r.resolvedAt.isNull() & r.workspaceId.equals(s.workspaceId)))
            .get())
        .length;
    return SyncStatus(
      on: true,
      lastResult: SyncOutcome.values.where((o) => o.name == s.lastResult).firstOrNull,
      lastSyncAt: s.lastSyncAt,
      pending: pending,
      reviews: reviews,
      canUndoJoin: snap != null,
      syncing: _running != null,
      filesProblem: SyncFilesProblem.values.where((p) => p.name == s.filesProblem).firstOrNull,
      filesBytes: files == null ? null : s.filesBytes,
    );
  }

  @override
  Stream<SyncStatus> watchStatus() {
    final subs = <StreamSubscription<void>>[];
    late final StreamController<SyncStatus> out;
    var chain = Future<void>.value();
    // One read at a time, in order, so the last status shown is the latest.
    void emit() => chain = chain.then((_) async {
          final s = await status();
          if (!out.isClosed) out.add(s);
        }).catchError((Object _) {}); // a closed store while switching profiles
    out = StreamController<SyncStatus>(
      onListen: () {
        emit();
        subs
          ..add(_changed.stream.listen((_) => emit()))
          ..add(db
              .tableUpdates(TableUpdateQuery.onAllTables([db.outbox, db.syncState, db.syncReviews, db.restoreSnapshots]))
              .listen((_) => emit()));
      },
      onCancel: () async {
        for (final s in subs) {
          await s.cancel();
        }
      },
    );
    return out.stream;
  }

  @override
  Future<List<SyncReviewView>> reviews() async {
    final s = await _state();
    if (s == null) return const [];
    final rows = await (db.select(db.syncReviews)
          ..where((r) => r.resolvedAt.isNull() & r.workspaceId.equals(s.workspaceId))
          ..orderBy([(r) => OrderingTerm.desc(r.createdAt)]))
        .get();
    return [for (final r in rows) await syncReviewViewOf(db, r)];
  }

  @override
  Future<SyncSetupResult> resolveReview(String id, {required bool takeOther}) async {
    final r = await _command(resolveSyncReviewAction, {'op': 'resolve', 'id': id, 'take': takeOther ? 'other' : 'kept'},
        handler: const SyncReviewHandler());
    if (r is CommandOk) return const SyncSetupResult();
    return SyncSetupResult.failed(SyncSetupProblem.reviewGone, '$r');
  }

  @override
  Future<SyncStart> prepare() async {
    if (await _state() != null) return const SyncStartAlreadyOn();
    final (_, ws) = await _active();
    final List<RemoteWorkspace> mine;
    try {
      mine = await remote.workspaces();
    } on RemoteFailure catch (e) {
      throw SyncSetupException(_problemOf(e));
    }
    if (mine.isEmpty) return const SyncStartFresh();
    final w = mine.firstWhere((w) => w.workspaceId == ws, orElse: () => mine.first);
    return SyncStartJoin(w.unlockKind == 'passphrase' ? SyncUnlock.passphrase : SyncUnlock.recoveryKey);
  }

  @override
  Future<RecoveryKeyOffer> offerRecoveryKey() async {
    final (_, ws) = await _active();
    final setup = await keyring.setUpWithRecoveryKey(ws);
    final check = RecoveryKey.checkPositions();
    _offer = (setup, check);
    return RecoveryKeyOffer(words: setup.recoveryKey!.words, qrText: setup.recoveryKey!.qrText, check: check);
  }

  @override
  Future<SyncSetupResult> startWithRecoveryKey((String, String) answers) async {
    final offer = _offer;
    if (offer == null) return const SyncSetupResult.failed(SyncSetupProblem.recoveryKeyNotConfirmed);
    if (!offer.$1.recoveryKey!.confirms(offer.$2, answers)) {
      return const SyncSetupResult.failed(SyncSetupProblem.recoveryKeyNotConfirmed);
    }
    final r = await _start(offer.$1);
    if (r.ok) _offer = null;
    return r;
  }

  @override
  Future<SyncSetupResult> startWithPassphrase(String passphrase) async {
    final (_, ws) = await _active();
    try {
      return await _start(await keyring.setUpWithPassphrase(ws, passphrase));
    } on PassphraseRejected catch (e) {
      return SyncSetupResult.failed(
          e.problem == PassphraseProblem.tooShort ? SyncSetupProblem.passphraseTooShort : SyncSetupProblem.passphraseTooCommon);
    }
  }

  /// The first device: the server workspace, the key kept, sync on, the
  /// first upload.
  Future<SyncSetupResult> _start(KeySetup setup) async {
    if (await _state() != null) return const SyncSetupResult.failed(SyncSetupProblem.alreadyOn);
    final (_, ws) = await _active();
    final sealer = await RecordSealer.of(setup.workspaceKey);
    try {
      final mine = await remote.workspaces();
      if (mine.isNotEmpty) return const SyncSetupResult.failed(SyncSetupProblem.alreadyOn, 'the account already syncs');
      await remote.createWorkspace(RemoteWorkspace(
        workspaceId: ws,
        wrappedKey: setup.wrapped.bytes,
        unlockKind: setup.wrapped.kind.name,
        unlockSalt: setup.wrapped.salt,
        keyId: sealer.keyId,
      ));
    } on RemoteFailure catch (e) {
      return SyncSetupResult.failed(_problemOf(e));
    }
    await keyring.keep(ws, setup);
    final r = await _command(turnSyncOnAction, {'op': 'turnOn', 'id': ws, 'deviceId': newSyncDeviceId()});
    if (r is! CommandOk) return SyncSetupResult.failed(SyncSetupProblem.failed, '$r');
    return SyncSetupResult(firstSync: await syncNow());
  }

  @override
  Future<SyncSetupResult> join(JoinChoice choice, {String? recoveryKey, String? passphrase}) async {
    if (await _state() != null) return const SyncSetupResult.failed(SyncSetupProblem.alreadyOn);
    final (_, ws) = await _active();
    final RemoteWorkspace target;
    try {
      final mine = await remote.workspaces();
      if (mine.isEmpty) return const SyncSetupResult.failed(SyncSetupProblem.notYours, 'nothing to join');
      target = mine.firstWhere((w) => w.workspaceId == ws, orElse: () => mine.first);
    } on RemoteFailure catch (e) {
      return SyncSetupResult.failed(_problemOf(e));
    }
    final wrapped = WrappedKey(target.wrappedKey,
        target.unlockKind == 'passphrase' ? UnlockKind.passphrase : UnlockKind.recoveryKey, target.unlockSalt);
    final usesPassphrase = wrapped.kind == UnlockKind.passphrase;
    RecoveryKey? rk;
    if (!usesPassphrase) {
      try {
        rk = RecoveryKey.parse(recoveryKey ?? '');
      } on RecoveryKeyInvalid catch (e) {
        return SyncSetupResult.failed(SyncSetupProblem.recoveryKeyInvalid, e.message);
      }
    } else if (passphrase == null) {
      return const SyncSetupResult.failed(SyncSetupProblem.wrongPassphrase);
    }
    final SecretKey key;
    try {
      key = await keyring.unlock(target.workspaceId, wrapped, recoveryKey: rk, passphrase: usesPassphrase ? passphrase : null);
    } on SealBroken {
      return SyncSetupResult.failed(usesPassphrase ? SyncSetupProblem.wrongPassphrase : SyncSetupProblem.wrongRecoveryKey);
    }
    final sealer = await RecordSealer.of(key);
    if (target.keyId.isNotEmpty && target.keyId != sealer.keyId) {
      await keyring.forget(target.workspaceId);
      return const SyncSetupResult.failed(SyncSetupProblem.failed, 'the key does not match the workspace');
    }

    ExportFile? export;
    if (choice == JoinChoice.useAccountOnly) {
      final t = transfer;
      if (t == null) return const SyncSetupResult.failed(SyncSetupProblem.failed, 'cannot save this device\'s data first');
      export = await t.exportActiveProfile();
    }
    final deviceId = newSyncDeviceId();
    final CommandResult r;
    if (target.workspaceId == ws) {
      // This device made the workspace (a start cut off before it finished):
      // nothing moves.
      r = await _command(turnSyncOnAction, {'op': 'turnOn', 'id': ws, 'deviceId': deviceId});
    } else {
      r = await _command(joinSyncAction, {
        'op': 'join',
        'id': ws,
        'accountWorkspaceId': target.workspaceId,
        'deviceId': deviceId,
        'mode': choice == JoinChoice.mergeThisDevice ? 'merge' : 'replace',
      });
    }
    if (r is! CommandOk) {
      await keyring.forget(target.workspaceId);
      return SyncSetupResult.failed(SyncSetupProblem.failed, '$r');
    }
    return SyncSetupResult(firstSync: await syncNow(), export: export);
  }

  @override
  Future<SyncSetupResult> undoJoin() async {
    final s = await _state();
    final (_, ws) = await _active();
    final r = await _command(undoSyncJoinAction, {'op': 'undoJoin', 'id': ws});
    if (r is! CommandOk) return const SyncSetupResult.failed(SyncSetupProblem.nothingToUndo);
    if (s != null) await keyring.forget(s.workspaceId);
    return const SyncSetupResult();
  }

  @override
  Future<SyncReport> syncNow() {
    final running = _running;
    if (running != null) return running;
    final next = _syncOnce();
    _running = next;
    _changed.add(null);
    return next.whenComplete(() {
      _running = null;
      _changed.add(null);
    });
  }

  Future<SyncReport> _syncOnce() async {
    SyncReport r;
    try {
      r = await _syncOnceUnguarded();
    } catch (e) {
      // A key store or store error: a failed sync, never an exception.
      r = SyncReport(SyncOutcome.failed, detail: 'error: ${e.runtimeType}');
    }
    if (r.outcome != SyncOutcome.upToDate) log?.call('[sync] $r');
    return r;
  }

  Future<SyncReport> _syncOnceUnguarded() async {
    final s = await _state();
    if (s == null) return SyncReport(SyncOutcome.notOn);
    final key = await keyring.keyOf(s.workspaceId);
    if (key == null) return SyncReport(SyncOutcome.keyChanged, detail: 'no key on this device');
    final sealer = await RecordSealer.of(key);
    final engine = SyncEngine(
      db: db,
      gateway: gateway,
      remote: remote,
      sealer: sealer,
      workspaceId: s.workspaceId,
      deviceId: s.deviceId,
      files: _fileSync(sealer, s.workspaceId),
      orphanGrace: orphanGrace,
      clock: clock,
    );
    return engine.sync();
  }

  SketchFileSync? _fileSync(RecordSealer sealer, String workspaceId) {
    final remote = files, store = fileStore;
    if (remote == null || store == null) return null;
    return SketchFileSync(remote: remote, store: store, sealer: sealer, workspaceId: workspaceId);
  }

  /// S5-4b (ADR-0159): takes one file of a sketch from the server now (an
  /// older revision opened, an image of it): true when it is here. False when
  /// sync is off, files do not sync, or the server cannot give it.
  Future<bool> fetchFile(String hash) async {
    try {
      final s = await _state();
      if (s == null) return false;
      final key = await keyring.keyOf(s.workspaceId);
      if (key == null) return false;
      final f = _fileSync(await RecordSealer.of(key), s.workspaceId);
      return f != null && await f.fetch(hash);
    } on RemoteFailure {
      return false;
    }
  }

  @override
  Future<SyncSetupResult> turnOff() async {
    final s = await _state();
    if (s == null) return const SyncSetupResult.failed(SyncSetupProblem.notOn);
    final r = await _command(turnSyncOffAction, {'op': 'turnOff', 'id': s.workspaceId});
    if (r is! CommandOk) return SyncSetupResult.failed(SyncSetupProblem.failed, '$r');
    await keyring.forget(s.workspaceId);
    return const SyncSetupResult();
  }

  @override
  Future<SyncSetupResult> deleteServerData() async {
    final s = await _state();
    if (s == null) return const SyncSetupResult.failed(SyncSetupProblem.notOn);
    try {
      // S5-4c (ADR-0160): the files first; once the workspace is gone, no one
      // may reach them any more.
      await files?.deleteAllFiles(s.workspaceId);
      await remote.deleteWorkspace(s.workspaceId);
    } on RemoteFailure catch (e) {
      if (e.kind != RemoteFailureKind.notYours) return SyncSetupResult.failed(_problemOf(e));
      // Already gone from the server: turning off here is all that is left.
    }
    return turnOff();
  }

  Future<CommandResult> _command(String type, Map<String, Object?> payload,
      {CommandHandler handler = const SyncSetupHandler()}) async {
    // P04b T8 (ADR-0060): personal sync acts on the personal workspace,
    // whichever space is shown.
    final ctx = (await _store.personalContext())!;
    return gateway.execute(
      Command(
        operationId: const Uuid().v7(),
        actor: ctx.actor,
        workspaceId: ctx.workspaceId,
        type: type,
        payload: payload,
        issuedAt: Instant.now(),
      ),
      handler,
    );
  }
}

/// A review item as the UI shows it (the personal sync's and a space's).
Future<SyncReviewView> syncReviewViewOf(AppDatabase db, SyncReviewRow r) async {
  final kind = recordKindByName[r.kind];
  final row = kind == null ? null : await kind.readOne(db, r.recordId);
  final reason = SyncReviewKind.values.where((k) => k.name == r.reason).firstOrNull ?? SyncReviewKind.unreadable;
  Object? kept, other;
  try {
    kept = jsonDecode(r.kept);
    other = jsonDecode(r.other);
  } on FormatException {
    kept = other = null;
  }
  // P05a T4 (ADR-0069): a document's body, as its text.
  if (r.kind == 'document' && r.field == 'body') {
    String? text(Object? v) {
      if (v is! String) return null;
      try {
        return DocumentBody.decode(v).plainText();
      } on FormatException {
        return null;
      }
    }

    kept = text(kept);
    other = text(other);
  }
  // S5-4a (ADR-0157): a sketch's two drawings are files, not text: the page
  // says so and its History shows both (the other is a conflict copy). Its
  // title is its catalog entry's.
  String? title;
  if (r.kind == 'sketch') {
    kept = other = null;
    title = (await (db.select(db.documents)..where((d) => d.id.equals(r.recordId))).getSingleOrNull())?.title;
  } else {
    title = await _titleOf(db, row);
  }
  return SyncReviewView(
    id: r.id,
    recordKind: r.kind,
    recordId: r.recordId,
    reason: reason,
    field: r.field,
    title: title,
    kept: reason == SyncReviewKind.changedOnBoth ? describeReviewValue(kept, against: other) : '',
    other: reason == SyncReviewKind.changedOnBoth ? describeReviewValue(other, against: kept) : '',
    canTakeOther: reason == SyncReviewKind.changedOnBoth && row != null && row['deletedAt'] == null,
    createdAt: r.createdAt,
  );
}

/// The record's title, or its task's or event's (a schedule, a reminder).
Future<String?> _titleOf(AppDatabase db, Map<String, dynamic>? row) async {
  if (row == null) return null;
  final title = row['title'];
  if (title is String && title.isNotEmpty) return title;
  final type = row['subjectType'] ?? (row['taskId'] != null ? 'task' : null);
  final subject = row['subjectId'] ?? row['taskId'];
  if (type is! String || subject is! String) return null;
  final owner = await recordKindByName[type]?.readOne(db, subject);
  final t = owner?['title'];
  return t is String && t.isNotEmpty ? t : null;
}
