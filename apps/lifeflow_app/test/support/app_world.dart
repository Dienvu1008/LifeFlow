// Shared by the composition-root integration tests (app_store_test, app_planning_test,
// app_profiles_backup_test, app_session_sync_test, app_share_test) and by the assistant
// and PDF integration tests: the fakes, the World (a temp app-support folder with a
// profile directory opened on it), pumpApp, settle and finish, the in-memory sync server
// as an account sees it, and tapAddTask. Moved as they were from app_integration_test.dart
// (CI performance plan B4, docs/adr/0165-ci-performance-plan.md); two private names are
// public now (AccountRemote, NoHost) so that the test files can share them.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:lifeflow_app/bootstrap.dart';
import 'package:lifeflow_app/root.dart';

/// Drift does real async I/O, which the widget tester's fake clock never
/// advances. Give real time to the stores, then pump the UI.
Future<void> settle(WidgetTester tester, [int rounds = 6]) async {
  for (var i = 0; i < rounds; i++) {
    await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 40)));
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// Records every call so tests can prove startup and reads never touch the
/// identity provider (LF-INV-SEC-002).
class RecordingAuth implements AuthGateway {
  final calls = <String>[];
  @override
  bool get isConfigured => true;
  @override
  Stream<void> get sessionRevoked => const Stream.empty();
  @override
  Future<AuthSession> signIn(SignInRequest request) async {
    calls.add('signIn');
    throw const AuthFailure(AuthFailureKind.network, 'offline');
  }
  @override
  Future<bool> registerEmail(String email, String password, {String? displayName}) async {
    calls.add('register');
    throw const AuthFailure(AuthFailureKind.network, 'offline');
  }
  @override
  Future<void> sendEmailCode(String email, EmailCodePurpose purpose) async {
    calls.add('sendCode');
    throw const AuthFailure(AuthFailureKind.network, 'offline');
  }

  @override
  Future<AuthSession?> currentSession() async {
    calls.add('currentSession');
    return null;
  }

  @override
  Future<void> signOut() async => calls.add('signOut');
}

/// A provider that always signs the same GitHub account in.
class OkAuth implements AuthGateway {
  OkAuth([this.account = 'acc-gh']);
  final String account;
  @override
  bool get isConfigured => true;
  @override
  Stream<void> get sessionRevoked => const Stream.empty();
  @override
  Future<AuthSession> signIn(SignInRequest request) async => AuthSession(
      accountId: account, provider: 'github', issuedAt: Instant.now());
  @override
  Future<bool> registerEmail(String email, String password, {String? displayName}) async => true;
  @override
  Future<void> sendEmailCode(String email, EmailCodePurpose purpose) async {}
  @override
  Future<AuthSession?> currentSession() async => null;
  @override
  Future<void> signOut() async {}
}

/// File dialogs backed by memory: what the user "saves" can be "picked" again.
class MemoryFiles implements FileGateway {
  String? saved;
  String? savedName;

  /// What the next open dialog returns; defaults to the last saved file.
  String? pickOverride;

  @override
  Future<bool> saveText(String suggestedName, String text) async {
    savedName = suggestedName;
    saved = text;
    return true;
  }

  /// S5-3f: what is picked is written to a real file, as the picker gives one.
  @override
  Future<String?> pickExportPath({required int maxBytes}) async {
    final Uint8List bytes;
    if (pickBytes != null) {
      bytes = pickBytes!;
    } else {
      final t = pickOverride ?? saved;
      if (t == null) return null;
      bytes = Uint8List.fromList(utf8.encode(t));
    }
    final dir = Directory.systemTemp.createTempSync('lifeflow_it_pick_');
    final f = File('${dir.path}${Platform.pathSeparator}picked')..writeAsBytesSync(bytes);
    return f.path;
  }

  @override
  Future<void> releaseExport(String path) async {
    released.add(path);
    final f = File(path);
    if (f.existsSync()) f.parent.deleteSync(recursive: true);
  }

  /// The files let go of.
  final released = <String>[];

  @override
  Future<bool> saveFileFrom(String suggestedName, String path, {String mime = 'application/octet-stream'}) async {
    savedName = suggestedName;
    savedBytes = File(path).readAsBytesSync();
    return true;
  }

  /// What the next "choose an export" returns as bytes (a .zip).
  Uint8List? pickBytes;

  /// What the next "attach a file" dialog returns.
  PickedFile? nextFile;
  Uint8List? savedBytes;

  @override
  Future<PickedFile?> pickFile({required int maxBytes}) async => nextFile;

  @override
  Future<bool> saveBytes(String suggestedName, Uint8List bytes, {String mime = 'application/octet-stream'}) async {
    savedName = suggestedName;
    savedBytes = bytes;
    return true;
  }
}

/// P06 T7: API keys in memory (secure storage is not there in tests).
class MemoryAiKeys implements AiKeyStore {
  final values = <CloudProvider, String>{};
  @override
  Future<String?> read(CloudProvider p) async => values[p];
  @override
  Future<void> write(CloudProvider p, String key) async => values[p] = key;
  @override
  Future<void> delete(CloudProvider p) async => values.remove(p);
}

class MemoryKeys {
  final values = <String, String>{};
  DatabaseKeyStore call(String name) => _Slot(this, name);
}

class _Slot implements DatabaseKeyStore {
  _Slot(this.keys, this.name);
  final MemoryKeys keys;
  final String name;
  @override
  Future<String?> read() async => keys.values[name];
  @override
  Future<void> write(String key) async => keys.values[name] = key;
  @override
  Future<void> delete() async => keys.values.remove(name);
}

/// The device's notifications, recorded: every plan the app hands over.
class RecordingReminders implements ReminderScheduler {
  final plans = <List<PlannedReminder>>[];
  List<PlannedReminder> get pending => plans.isEmpty ? const [] : plans.last;
  @override
  Future<void> sync(List<PlannedReminder> planned) async => plans.add(planned);
  @override
  Future<ReminderStatus> status() async => const ReminderStatus(supported: true, allowed: true);
  @override
  Future<bool> requestPermission() async => true;
  @override
  Future<void> requestExact() async {}
}

/// A temp app-support directory with a directory opened on it.
class World {
  late Directory base;
  late ProfileDirectory directory;
  final keys = MemoryKeys();
  final auth = RecordingAuth();
  final warnings = <String>[];
  final files = MemoryFiles();
  final device = RecordingReminders();
  final aiKeys = MemoryAiKeys();

  Future<void> open(StoragePlatform platform, {bool fallback = false, bool workspace = false}) async {
    base = await Directory.systemTemp.createTemp('lifeflow_app_');
    directory = await ProfileDirectory.open(
      baseDir: base,
      policy: atRestPolicyFor(platform, windowsPlainFallback: fallback),
      keysFor: keys.call,
      background: false,
    );
    // WS1 (ADR-0123): these tests were written for one screen at a time (at a
    // width of 1000, wide); the workspace has a test of its own.
    await directory.writeSetting('ui.workspace', '$workspace');
  }

  Widget root(StoragePlatform platform, {bool fallback = false, String? initial}) =>
      LifeFlowRoot(
        initialProfileId: initial ?? 'unset',
        openSession: (id, host, route) => openSession(
          directory: directory,
          profileId: id,
          platform: platform,
          auth: auth,
          host: host,
          initialRoute: route, files: files,
          windowsPlainFallback: fallback,
          reminders: device,
          onWarning: warnings.add,
          aiKeys: (_) => aiKeys,
        ),
      );

  Future<void> dispose() async {
    await directory.close();
    await base.delete(recursive: true);
  }
}

Future<World> pumpApp(WidgetTester tester, StoragePlatform platform,
    {bool fallback = false, double width = 1000, bool workspace = false}) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final w = World();
  await tester.runAsync(() => w.open(platform, fallback: fallback, workspace: workspace));
  final active = await tester.runAsync(() => w.directory.active());
  await tester.pumpWidget(w.root(platform, fallback: fallback, initial: active!.id));
  await settle(tester);
  return w;
}

/// Unmount INSIDE the test body: the binding checks for pending timers before
/// tear-downs run, and Drift schedules a zero-length timer when the task
/// stream is cancelled.
Future<void> finish(WidgetTester tester, World w) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await settle(tester, 2);
  await tester.runAsync(w.dispose);
}

/// The in-memory sync server as the profile's own account sees it: like the
/// app's HttpRemoteGateway, it asks for the profile's account at each call.
class AccountRemote implements RemoteGateway, SpaceGateway {
  AccountRemote(this.server, this.accountOf) : inner = MemoryRemoteGateway(server);
  final MemoryRemoteServer server;
  final Future<String?> Function() accountOf;
  final MemoryRemoteGateway inner;

  Future<MemoryRemoteGateway> _signedIn() async => inner..accountId = await accountOf();

  @override
  Future<List<RemoteWorkspace>> workspaces() async => (await _signedIn()).workspaces();
  @override
  Future<void> createWorkspace(RemoteWorkspace w) async => (await _signedIn()).createWorkspace(w);
  @override
  Future<void> updateWrappedKey(String id, Uint8List key, String kind, Uint8List? salt) async =>
      (await _signedIn()).updateWrappedKey(id, key, kind, salt);
  @override
  Future<void> deleteWorkspace(String id) async => (await _signedIn()).deleteWorkspace(id);
  @override
  Future<PushResult> push(String ws, String device, List<RecordPush> records, {String keyId = ''}) async =>
      (await _signedIn()).push(ws, device, records, keyId: keyId);
  @override
  Future<List<SealedRecord>> pull(String ws, int after, {int limit = 1000}) async =>
      (await _signedIn()).pull(ws, after, limit: limit);
  @override
  Future<int> purge(String ws, DateTime before) async => (await _signedIn()).purge(ws, before);

  // P04b T13: the spaces, for the same account at each call.
  @override
  Future<AccountKeys?> myKeys() async => (await _signedIn()).myKeys();
  @override
  Future<void> setMyKeys(AccountKeys k) async => (await _signedIn()).setMyKeys(k);
  @override
  Future<Map<String, Uint8List>> publicKeys(List<String> ids) async => (await _signedIn()).publicKeys(ids);
  @override
  Future<List<RemoteSpace>> spaces() async => (await _signedIn()).spaces();
  @override
  Future<void> createSpace(String w, Uint8List k, String id) async => (await _signedIn()).createSpace(w, k, id);
  @override
  Future<void> deleteSpace(String w) async => (await _signedIn()).deleteSpace(w);
  @override
  Future<List<RemoteMember>> members(String w) async => (await _signedIn()).members(w);
  @override
  Future<List<RemoteInvitation>> invitations(String w) async => (await _signedIn()).invitations(w);
  @override
  Future<void> invite(String w, String h, SpaceRole role, InviteKind kind,
          {Uint8List? wrappedKey, String keyId = '', int days = 7}) async =>
      (await _signedIn()).invite(w, h, role, kind, wrappedKey: wrappedKey, keyId: keyId, days: days);
  @override
  Future<void> cancelInvitation(String h) async => (await _signedIn()).cancelInvitation(h);
  @override
  Future<InvitationPreview> peekInvitation(String h) async => (await _signedIn()).peekInvitation(h);
  @override
  Future<AcceptedInvitation> acceptInvitation(String h, {Uint8List? sealedName}) async =>
      (await _signedIn()).acceptInvitation(h, sealedName: sealedName);
  @override
  Future<void> approveMember(String w, String a, Uint8List k, String id) async => (await _signedIn()).approveMember(w, a, k, id);
  @override
  Future<void> setMyWrappedKey(String w, Uint8List k, String id) async => (await _signedIn()).setMyWrappedKey(w, k, id);
  @override
  Future<void> removeMember(String w, String a) async => (await _signedIn()).removeMember(w, a);
  @override
  Future<void> leaveSpace(String w) async => (await _signedIn()).leaveSpace(w);
  @override
  Future<void> setRole(String w, String a, SpaceRole role) async => (await _signedIn()).setRole(w, a, role);
  @override
  Future<void> handOver(String w, String a) async => (await _signedIn()).handOver(w, a);
  @override
  Future<void> setRules(String w, SpaceRules rules) async => (await _signedIn()).setRules(w, rules);
  @override
  Future<void> rotateKey(String w, String id, Map<String, Uint8List> wraps) async => (await _signedIn()).rotateKey(w, id, wraps);
  @override
  Future<int> dropOldKeyRecords(String w) async => (await _signedIn()).dropOldKeyRecords(w);
}

class NoHost implements ProfileHost {
  @override
  Future<void> activate(String profileId, {bool showProfiles = false}) async {}
}

/// Taps "Add task": in the Overview it is in the + menu (P03 UX U3).
Future<void> tapAddTask(WidgetTester tester) async {
  final menu = find.byKey(const Key('add-menu'));
  if (menu.evaluate().isNotEmpty) {
    await tester.tap(menu);
    await tester.pumpAndSettle();
  }
  await tester.tap(find.byTooltip('New task').last);
}

