// P01 T6b/T6c: sign-in / bind / sign-out over per-profile stores, with the
// real stores, gateway and authorization policy; only the provider is faked.
//   ADR-0008       empty guest binds without asking; guest with data must choose
//   LF-INV-ID-001  "move" keeps every profile, workspace and task id (GS-22)
//   LF-INV-ID-002  "new space" is a NEW FILE with its own key (SR-03); the
//                  guest's data stays in the guest's file (GS-22)
//   OQ-S7          sign-out keeps data; a different account gets its own
//                  profile; the same account returns to its profile
//   LF-INV-SEC-001 no token in any store
//   LF-INV-SEC-002 sign-in failure leaves local data fully usable
import 'dart:io';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:test/test.dart';

import 'fake_auth.dart';
import 'profile_harness.dart';

void main() {
  late Directory base;
  late MemoryKeys keys;
  late ProfileDirectory dir;
  late TestHost host;
  late FakeAuthGateway auth;

  setUp(() async {
    base = Directory.systemTemp.createTempSync('lifeflow_acct_');
    keys = MemoryKeys();
    dir = await openDirectory(base, keys);
    host = TestHost(dir);
    await host.openActive();
    auth = FakeAuthGateway();
  });
  tearDown(() async {
    await host.close();
    await dir.close();
    if (base.existsSync()) base.deleteSync(recursive: true);
  });

  Services s() => Services(host, auth);
  const github = OAuthSignIn('github');

  test('empty guest binds in place without asking (ADR-0008)', () async {
    final before = host.currentId!;
    final r = await s().accounts.signIn(github);
    expect(r, isA<SignedIn>());
    final p = (r as SignedIn).profile;
    expect(p.id, before);
    expect(p.isBound, isTrue);
    expect(p.provider, 'github');
    expect(r.switchedProfile, isFalse);
    expect(host.activations, isEmpty);
    expect(await dir.list(), hasLength(1));
    expect((await dir.active())!.accountId, 'acc-123'); // registry in sync
  });

  test('guest with data must choose; "move" keeps every id (GS-22, ID-001)',
      () async {
    final svc = s();
    final guest = host.currentId!;
    await svc.tasks.create('Guest task');
    final taskIds = (await svc.queries.watchTasks().first).map((t) => t.id).toList();
    final ws = (await host.db.select(host.db.workspaces).get()).single.id;

    expect(await svc.accounts.signIn(github), isA<NeedsBindChoice>());
    expect((await dir.active())!.isBound, isFalse); // nothing bound yet

    expect(await svc.accounts.completeBind(moveData: true), isA<SignedIn>());
    expect(host.currentId, guest);
    expect((await dir.active())!.isBound, isTrue);
    expect((await host.db.select(host.db.workspaces).get()).single.id, ws);
    expect((await svc.queries.watchTasks().first).map((t) => t.id), taskIds);
  });

  test('"new space" is a new file + key; the guest file keeps its data (SR-03)',
      () async {
    final svc = s();
    final guest = host.currentId!;
    await svc.tasks.create('Guest task');

    expect(await svc.accounts.signIn(github), isA<NeedsBindChoice>());
    final r = await svc.accounts.completeBind(moveData: false);
    expect(r, isA<SignedIn>());
    final created = (r as SignedIn).profile;
    expect(r.switchedProfile, isTrue);
    expect(created.id, isNot(guest));
    expect(host.activations, [created.id]); // the app switched stores

    // Separate file and separate key.
    expect(dir.profileFile(created.id).existsSync(), isTrue);
    expect(keys.values[ProfileDirectory.profileKeyName(created.id)],
        isNot(keys.values[ProfileDirectory.profileKeyName(guest)]));
    // The new store holds exactly its own bound profile and no guest data.
    final now = s();
    expect(await now.titles(), isEmpty);
    expect((await host.db.select(host.db.profiles).get()).single.accountId, 'acc-123');
    expect(await host.db.select(host.db.auditLog).get(), hasLength(1)); // its bind

    // The guest is still listed, unbound, and its file still has its task.
    final all = await dir.list();
    expect(all, hasLength(2));
    expect(all.firstWhere((e) => e.id == guest).isBound, isFalse);
    await now.profiles.switchTo(guest);
    expect(await s().titles(), ['Guest task']);
  });

  test('cancelling the choice signs out and binds nothing', () async {
    final svc = s();
    await svc.tasks.create('Guest task');
    expect(await svc.accounts.signIn(github), isA<NeedsBindChoice>());
    await svc.accounts.cancelPendingBind();
    expect(auth.calls.last, 'signOut');
    expect((await dir.active())!.isBound, isFalse);
    expect(await svc.accounts.completeBind(moveData: true), isA<SignInFailed>());
    expect(await dir.list(), hasLength(1));
  });

  group('sign-out locks the profile; signing in again returns to it (ADR-0024)',
      () {
    test('sign-out: data and account kept, profile locked, app on a guest',
        () async {
      final svc = s();
      final bound = (await svc.accounts.signIn(github) as SignedIn).profile;
      await svc.tasks.create('Mine');

      expect(await svc.accounts.signOut(), isA<CommandOk>());
      expect(auth.calls.last, 'signOut');
      // The app moved to a NEW guest (the only profile was the account's) and
      // opened the profile chooser.
      expect(host.currentId, isNot(bound.id));
      expect(host.lastShowProfiles, isTrue);
      final all = await dir.list();
      expect(all, hasLength(2));
      final locked = all.firstWhere((e) => e.id == bound.id);
      expect(locked.isLocked, isTrue);
      expect(locked.accountId, 'acc-123'); // still the account's profile
      expect(all.firstWhere((e) => e.id != bound.id).isBound, isFalse);
      expect(await s().titles(), isEmpty); // the guest does not see the data
    });

    test('signing in again with the SAME account returns to its data',
        () async {
      var svc = s();
      final bound = (await svc.accounts.signIn(github) as SignedIn).profile;
      await svc.tasks.create('Mine');
      await svc.accounts.signOut();

      svc = s(); // now on the guest
      final r = await svc.accounts.signIn(github);
      expect(r, isA<SignedIn>(), reason: '$r');
      expect((r as SignedIn).profile.id, bound.id);
      expect(r.switchedProfile, isTrue);
      expect(host.currentId, bound.id);
      expect(await s().titles(), ['Mine']); // the owner's scenario
      expect((await dir.active())!.isLocked, isFalse);
      // No extra profile was created for the account.
      expect((await dir.list()).where((e) => e.isBound), hasLength(1));
    });

    test('a locked profile cannot be opened with Switch', () async {
      final svc = s();
      final bound = (await svc.accounts.signIn(github) as SignedIn).profile;
      await svc.accounts.signOut();
      final r = await s().profiles.switchTo(bound.id);
      expect((r as CommandFailure).kind, CommandFailureKind.policyDenied);
      expect(host.currentId, isNot(bound.id));
    });

    test('a DIFFERENT account does not unlock it', () async {
      final svc = s();
      final bound = (await svc.accounts.signIn(github) as SignedIn).profile;
      await svc.accounts.signOut();
      auth.accountId = 'acc-other';
      final r = await s().accounts.signIn(github);
      expect(r, isA<SignedIn>());
      expect((r as SignedIn).profile.id, isNot(bound.id));
      expect((await dir.list()).firstWhere((e) => e.id == bound.id).isLocked,
          isTrue);
    });

    test('an existing guest is reused after sign-out, none duplicated',
        () async {
      var svc = s();
      final guest = host.currentId!;
      await svc.tasks.create('Guest task');
      await svc.accounts.signIn(github);
      await svc.accounts.completeBind(moveData: false); // account in new space
      svc = s();
      await svc.accounts.signOut();
      expect(host.currentId, guest);
      expect(await s().titles(), ['Guest task']);
      expect(await dir.list(), hasLength(2));
    });

    test('the provider revoking the session locks the profile too', () async {
      final svc = s();
      final bound = (await svc.accounts.signIn(github) as SignedIn).profile;
      auth.revoke();
      await svc.accounts.handleSessionRevoked();
      expect(host.currentId, isNot(bound.id));
      expect((await dir.list()).firstWhere((e) => e.id == bound.id).isLocked,
          isTrue);
    });

    test('a restart right after sign-out never opens the locked profile',
        () async {
      final svc = s();
      final bound = (await svc.accounts.signIn(github) as SignedIn).profile;
      // Lock it in its store + registry, but crash before leaving it.
      await dir.beginStoreChange(bound.id);
      final row = await host.db.select(host.db.profiles).getSingle();
      await DriftCommandGateway(host.db, WorkspaceOwnerAuthorization(host.db)).execute(
        Command(
          operationId: 'crash-signout',
          actor: ActorRef(ActorKind.owner, bound.id),
          workspaceId: row.activeWorkspaceId,
          type: 'SignOut',
          payload: {'op': 'signOut', 'id': bound.id},
          expectedVersion: Version(row.version),
          issuedAt: Instant.now(),
        ),
        const ProfileCommandHandler(),
      );
      await dir.syncFromStore(bound.id, host.db);
      await host.close();
      await dir.close();

      dir = await openDirectory(base, keys);
      host = TestHost(dir);
      await host.openActive();
      expect(host.currentId, isNot(bound.id));
      expect((await dir.active())!.isBound, isFalse);
    });
  });
  test('signing out a guest profile is refused, nothing changes', () async {
    expect(await s().accounts.signOut(), isA<CommandFailure>());
    expect(auth.calls, isEmpty);
  });

  test('the same account returns to its own profile, never bound twice',
      () async {
    final guest = host.currentId!;
    var svc = s();
    await svc.tasks.create('Guest task');
    await svc.accounts.signIn(github);
    final created =
        (await svc.accounts.completeBind(moveData: false) as SignedIn).profile;

    svc = s();
    await svc.profiles.switchTo(guest);
    svc = s();
    final r = await svc.accounts.signIn(github);
    expect(r, isA<SignedIn>());
    expect((r as SignedIn).profile.id, created.id);
    expect(r.switchedProfile, isTrue);
    expect(host.currentId, created.id);
    expect((await dir.list()).where((e) => e.isBound), hasLength(1));
  });

  test('a different account on a bound profile gets its own profile (OQ-S7)',
      () async {
    var svc = s();
    final first = (await svc.accounts.signIn(github) as SignedIn).profile;
    await svc.tasks.create('First account task');

    auth.accountId = 'acc-other';
    final r = await svc.accounts
        .signIn(const EmailPasswordSignIn('b@example.com', 'pw'));
    expect(r, isA<SignedIn>());
    final second = (r as SignedIn).profile;
    expect(second.id, isNot(first.id));
    expect(second.provider, 'email');
    svc = s();
    expect(await svc.titles(), isEmpty); // isolated store
    expect((await dir.list()).firstWhere((e) => e.id == first.id).provider, 'github');
  });

  // AUTH1 (ADR-0111): the new providers bind like GitHub, in place and on a
  // new profile, and the registry keeps their names.
  test('Google binds in place; Microsoft, Discord and Facebook get their own profiles', () async {
    var svc = s();
    final g = (await svc.accounts.signIn(const OAuthSignIn('google')) as SignedIn).profile;
    expect(g.provider, 'google');
    final names = {g.id: 'google'};
    for (final (i, p) in ['microsoft', 'discord', 'facebook'].indexed) {
      auth.accountId = 'acc-$i';
      final r = await svc.accounts.signIn(OAuthSignIn(p));
      expect(r, isA<SignedIn>(), reason: p);
      final created = (r as SignedIn).profile;
      expect(created.provider, p);
      names[created.id] = p;
      svc = s();
    }
    expect({for (final e in await dir.list()) if (e.isBound) e.id: e.provider}, names);
  });

  // AUTH2 (ADR-0112): a new email account and a forgotten password.
  group('email accounts', () {
    test('register checks the input before the provider sees it', () async {
      final svc = s();
      final bad = await svc.accounts.register(email: 'not-an-email', password: 'long enough');
      expect((bad as CodeNotSent).kind, AuthFailureKind.invalidEmail);
      for (final e in ['a@b', 'a b@c.d', '@c.d', 'a@@c.d', 'a@c.']) {
        expect(isPlausibleEmail(e), isFalse, reason: e);
      }
      for (final e in ['a@b.co', 'an.nguyen+lf@mail.example.vn']) {
        expect(isPlausibleEmail(e), isTrue, reason: e);
      }
      final short = await svc.accounts.register(email: 'a@b.co', password: '1234567');
      expect((short as CodeNotSent).kind, AuthFailureKind.weakPassword);
      expect(auth.calls, isEmpty);
    });

    test('register asks for a code, trims the email and the name; no session yet', () async {
      final svc = s();
      final r = await svc.accounts.register(email: '  a@b.co ', password: '12345678', displayName: ' An ');
      expect((r as CodeSent).email, 'a@b.co');
      expect(auth.calls, ['register:a@b.co:An']);
      expect((await dir.active())!.isBound, isFalse);
      // an empty name is no name
      await svc.accounts.register(email: 'c@d.co', password: '12345678', displayName: '  ');
      expect(auth.calls.last, 'register:c@d.co:-');
      // a project that confirms nothing
      auth.confirmsEmail = false;
      expect(await svc.accounts.register(email: 'e@f.co', password: '12345678'), isA<NoCodeNeeded>());
    });

    test('a provider refusal comes back with its kind', () async {
      auth.failNext = const AuthFailure(AuthFailureKind.accountExists, 'exists');
      final r = await s().accounts.register(email: 'a@b.co', password: '12345678');
      expect((r as CodeNotSent).kind, AuthFailureKind.accountExists);
      expect(r.message, 'exists');
      auth.failNext = const AuthFailure(AuthFailureKind.tooManyRequests, 'slow down');
      final c = await s().accounts.sendEmailCode('a@b.co', EmailCodePurpose.resetPassword);
      expect((c as CodeNotSent).kind, AuthFailureKind.tooManyRequests);
    });

    test('codes are sent for both purposes; a bad email is refused first', () async {
      final svc = s();
      expect(await svc.accounts.sendEmailCode(' a@b.co', EmailCodePurpose.confirmAccount), isA<CodeSent>());
      expect(await svc.accounts.sendEmailCode('a@b.co', EmailCodePurpose.resetPassword), isA<CodeSent>());
      expect(await svc.accounts.sendEmailCode('ab.co', EmailCodePurpose.resetPassword), isA<CodeNotSent>());
      expect(auth.calls, ['sendCode:confirmAccount:a@b.co', 'sendCode:resetPassword:a@b.co']);
    });

    test('the confirmation code signs in and binds like any email sign-in', () async {
      final svc = s();
      final wrong = await svc.accounts.signIn(const EmailCodeSignIn('a@b.co', '000000'));
      expect((wrong as SignInFailed).kind, AuthFailureKind.wrongCode);
      expect((await dir.active())!.isBound, isFalse);
      final r = await svc.accounts.signIn(const EmailCodeSignIn('a@b.co', '123456'));
      expect((r as SignedIn).profile.provider, 'email');
      expect((await dir.active())!.isBound, isTrue);
    });

    test('a code is six digits and a new password long enough, or nothing is asked', () async {
      final svc = s();
      for (final code in ['12345', '1234567', '12a456', '']) {
        final r = await svc.accounts.signIn(EmailCodeSignIn('a@b.co', code));
        expect((r as SignInFailed).kind, AuthFailureKind.wrongCode, reason: code);
      }
      final short = await svc.accounts.signIn(const PasswordResetSignIn('a@b.co', '123456', 'short'));
      expect((short as SignInFailed).kind, AuthFailureKind.weakPassword);
      expect(auth.calls, isEmpty);
      final ok = await svc.accounts.signIn(const PasswordResetSignIn('a@b.co', ' 123456 ', 'a new password'));
      expect(ok, isA<SignedIn>());
      expect(auth.calls, ['signIn:reset']);
    });

    test('nothing is sent when sign-in is not configured', () async {
      auth = FakeAuthGateway(isConfigured: false);
      final r = await s().accounts.register(email: 'a@b.co', password: '12345678');
      expect((r as CodeNotSent).kind, AuthFailureKind.notConfigured);
      final c = await s().accounts.sendEmailCode('a@b.co', EmailCodePurpose.resetPassword);
      expect((c as CodeNotSent).kind, AuthFailureKind.notConfigured);
      expect(auth.calls, isEmpty);
    });

    test('codes and passwords never show in a request\'s text', () {
      expect('${const EmailCodeSignIn('a@b.co', '123456')}', isNot(contains('123456')));
      final reset = '${const PasswordResetSignIn('a@b.co', '654321', 'secret pw')}';
      expect(reset, isNot(contains('654321')));
      expect(reset, isNot(contains('secret')));
    });
  });

  // AUTH3 (ADR-0113): the account's name, email and picture.
  group('account identity', () {
    final png = Uint8List.fromList([0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 1, 2, 3]);
    final pic = Uri.parse('https://lh3.example.com/me.png');
    late List<Uri> fetched;
    Uint8List? Function(Uri) answer = (_) => png;
    Services sv() => Services(host, auth, fetchAvatar: (u) async {
          fetched.add(u);
          return answer(u);
        });
    setUp(() {
      fetched = [];
      answer = (_) => png;
      auth
        ..displayName = '  An   Nguyen '
        ..email = 'an@example.com'
        ..avatarUrl = pic;
    });

    test('a sign-in keeps the name, email and picture; the profile view shows them', () async {
      final r = await sv().accounts.signIn(const OAuthSignIn('google')) as SignedIn;
      expect(r.profile.accountName, 'An Nguyen');
      expect(r.profile.shownName, 'An Nguyen');
      expect(r.profile.email, 'an@example.com');
      expect(r.profile.avatar, png);
      expect(fetched, [pic]);
      final listed = (await DirectoryProfileService(dir, host).active())!;
      expect((listed.accountName, listed.email), ('An Nguyen', 'an@example.com'));
      expect(listed.avatar, png);
    });

    test('a picture that cannot be fetched keeps the last one; a non-image is none', () async {
      await sv().accounts.signIn(const OAuthSignIn('google'));
      await s().accounts.signOut();
      answer = (_) => null; // offline
      auth.displayName = 'An N.';
      final again = await sv().accounts.signIn(const OAuthSignIn('google')) as SignedIn;
      expect(again.profile.avatar, png, reason: 'kept');
      expect(again.profile.accountName, 'An N.', reason: 'the name is refreshed');
      await s().accounts.signOut();
      answer = (_) => Uint8List.fromList('<html>login</html>'.codeUnits);
      final third = await sv().accounts.signIn(const OAuthSignIn('google')) as SignedIn;
      expect(third.profile.avatar, isNull);
    });

    test('no https picture, nothing fetched; no picture now clears the old one', () async {
      await sv().accounts.signIn(const OAuthSignIn('google'));
      await s().accounts.signOut();
      auth.avatarUrl = Uri.parse('http://insecure.example.com/me.png');
      final r = await sv().accounts.signIn(const OAuthSignIn('google')) as SignedIn;
      expect(fetched, [pic], reason: 'the http one was not fetched');
      expect(r.profile.avatar, isNull);
    });

    test('a new space and a returning account get the identity too', () async {
      var svc = sv();
      await svc.tasks.create('Guest task');
      expect(await svc.accounts.signIn(const OAuthSignIn('github')), isA<NeedsBindChoice>());
      final made = await svc.accounts.completeBind(moveData: false) as SignedIn;
      expect(made.switchedProfile, isTrue);
      expect(made.profile.email, 'an@example.com');
      svc = sv();
      auth.email = 'an.new@example.com';
      final back = await svc.accounts.signIn(const OAuthSignIn('github')) as SignedIn;
      expect(back.profile.id, made.profile.id);
      expect(back.profile.email, 'an.new@example.com');
    });

    test('blank or missing text is none; long text is cut; a guest shows no account', () async {
      auth
        ..displayName = '   '
        ..email = null
        ..avatarUrl = null;
      final r = await sv().accounts.signIn(const OAuthSignIn('discord')) as SignedIn;
      expect((r.profile.accountName, r.profile.email, r.profile.avatar), (null, null, null));
      expect(r.profile.shownName, r.profile.displayName);
      await s().accounts.signOut();
      auth.displayName = 'x' * 500;
      final long = await sv().accounts.signIn(const OAuthSignIn('discord')) as SignedIn;
      expect(long.profile.accountName, hasLength(200));
      // a guest entry never shows an account's identity
      final guest = profileViewOf(ProfileEntry(
          id: 'g', displayName: 'Guest', isActive: true, createdAt: DateTime(2026),
          accountName: 'Stale', accountEmail: 's@x.co', accountAvatar: png));
      expect((guest.accountName, guest.email, guest.avatar, guest.shownName), (null, null, null, 'Guest'));
    });

    test('a failed sign-in stores nothing', () async {
      auth.failNext = const AuthFailure(AuthFailureKind.network, 'offline');
      await sv().accounts.signIn(const OAuthSignIn('google'));
      expect(fetched, isEmpty);
      expect((await dir.active())!.accountEmail, isNull);
    });

    test('pictures are PNG, JPEG, GIF or WebP, not empty, at most 1 MB', () {
      Uint8List b(List<int> l) => Uint8List.fromList(l);
      expect(isAvatarImage(png), isTrue);
      expect(isAvatarImage(b([0xFF, 0xD8, 0xFF, 0xE0])), isTrue);
      expect(isAvatarImage(b('GIF89a'.codeUnits)), isTrue);
      expect(isAvatarImage(b([...'RIFF'.codeUnits, 0, 0, 0, 0, ...'WEBP'.codeUnits])), isTrue);
      expect(isAvatarImage(b([...'RIFF'.codeUnits, 0, 0, 0, 0, ...'WAVE'.codeUnits])), isFalse);
      expect(isAvatarImage(b('<svg>'.codeUnits)), isFalse);
      expect(isAvatarImage(b([0x89, 0x50])), isFalse);
      expect(isAvatarImage(Uint8List(0)), isFalse);
      final big = Uint8List(maxAvatarBytes + 1)..setAll(0, png);
      expect(isAvatarImage(big), isFalse);
      expect(isAvatarImage(Uint8List.sublistView(big, 0, maxAvatarBytes)), isTrue);
    });
  });

  test('a provider failure is reported; local data stays usable (SEC-002)',
      () async {
    final svc = s();
    await svc.tasks.create('Offline task');
    auth.failNext =
        const AuthFailure(AuthFailureKind.network, 'You appear to be offline.');
    final r = await svc.accounts.signIn(github);
    expect((r as SignInFailed).kind, AuthFailureKind.network);
    expect((await dir.active())!.isBound, isFalse);
    expect(await svc.tasks.create('Still works'), isA<CommandOk>());
    expect(await svc.titles(), ['Offline task', 'Still works']);
  });

  test('an unconfigured build refuses sign-in without calling the provider',
      () async {
    final off = Services(host, FakeAuthGateway(isConfigured: false));
    expect(off.accounts.signInAvailable, isFalse);
    final r = await off.accounts.signIn(github);
    expect((r as SignInFailed).kind, AuthFailureKind.notConfigured);
  });

  test('no token ever reaches any store or the registry file (SEC-001)',
      () async {
    final svc = s();
    await svc.tasks.create('x');
    await svc.accounts.signIn(github);
    await svc.accounts.completeBind(moveData: false); // two stores now
    final token = auth.secretToken!;
    await host.close();
    await dir.close();
    // Reopen everything plain-readable via the stores and dump all rows.
    dir = await openDirectory(base, keys);
    final buf = StringBuffer();
    for (final e in await dir.list()) {
      final db = (await dir.openProfile(e.id)).db;
      buf
        ..write(await db.select(db.profiles).get())
        ..write(await db.select(db.auditLog).get())
        ..write(await db.select(db.outbox).get())
        ..write(await db.select(db.eventLog).get())
        ..write(await db.select(db.opDedupe).get());
      await db.close();
    }
    buf.write(await dir.list());
    expect(buf.toString().contains(token), isFalse);
    host = TestHost(dir);
    await host.openActive();
  });

  test('every account change is audited in that profile\'s store', () async {
    final svc = s();
    final bound = (await svc.accounts.signIn(github) as SignedIn).profile;
    await svc.accounts.signOut();
    await s().accounts.signIn(github); // resume
    final opened = await dir.openProfile(bound.id);
    final actions =
        (await opened.db.select(opened.db.auditLog).get()).map((a) => a.action);
    await opened.db.close();
    expect(actions, containsAllInOrder(['BindAccount', 'SignOut', 'ResumeSession']));
  });
}