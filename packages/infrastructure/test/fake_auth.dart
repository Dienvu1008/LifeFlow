import 'dart:async';

import 'package:application/application.dart';
import 'package:foundation/foundation.dart';

/// A fake AuthGateway standing in for Supabase. The session lives in memory
/// (= "secure storage"); currentSession() never does network I/O so it is safe
/// offline. [calls] records every invocation so a test can assert the read
/// path never touched it (LF-INV-SEC-002). The secret token is kept here only,
/// never handed to persistence (LF-INV-SEC-001).
class FakeAuthGateway implements AuthGateway {
  FakeAuthGateway({this.accountId = 'acc-123', this.isConfigured = true});

  /// The provider user id the next sign-in returns.
  String accountId;

  @override
  final bool isConfigured;

  /// When set, the next sign-in throws this instead of succeeding.
  AuthFailure? failNext;

  AuthSession? _session;
  String? _secretToken; // the thing that must never reach the DB
  final List<String> calls = [];

  /// AUTH3: how the next signed-in account presents itself.
  String? displayName;
  String? email;
  Uri? avatarUrl;

  /// AUTH2: the code the fake "emails"; any other is wrong.
  String validCode = '123456';

  /// AUTH2: whether [registerEmail] asks for a code (a project that confirms).
  bool confirmsEmail = true;

  @override
  Future<AuthSession> signIn(SignInRequest request) async {
    final provider = switch (request) {
      OAuthSignIn(:final provider) => provider,
      EmailPasswordSignIn() || EmailCodeSignIn() || PasswordResetSignIn() => 'email',
    };
    calls.add(switch (request) {
      EmailCodeSignIn() => 'signIn:code',
      PasswordResetSignIn() => 'signIn:reset',
      _ => 'signIn:$provider',
    });
    final f = failNext;
    if (f != null) {
      failNext = null;
      throw f;
    }
    final code = switch (request) {
      EmailCodeSignIn(:final code) || PasswordResetSignIn(:final code) => code,
      _ => null,
    };
    if (code != null && code != validCode) {
      throw const AuthFailure(AuthFailureKind.wrongCode, 'wrong code');
    }
    _secretToken = 'tok_${DateTime.now().microsecondsSinceEpoch}';
    _session = AuthSession(
        accountId: accountId,
        provider: provider,
        issuedAt: Instant.now(),
        displayName: displayName,
        email: email,
        avatarUrl: avatarUrl);
    return _session!;
  }

  @override
  Future<bool> registerEmail(String email, String password, {String? displayName}) async {
    calls.add('register:$email:${displayName ?? '-'}');
    final f = failNext;
    if (f != null) {
      failNext = null;
      throw f;
    }
    return confirmsEmail;
  }

  @override
  Future<void> sendEmailCode(String email, EmailCodePurpose purpose) async {
    calls.add('sendCode:${purpose.name}:$email');
    final f = failNext;
    if (f != null) {
      failNext = null;
      throw f;
    }
  }

  @override
  Future<AuthSession?> currentSession() async {
    calls.add('currentSession');
    return _session; // from cache, no network -> works offline
  }

  @override
  Future<void> signOut() async {
    calls.add('signOut');
    _session = null;
    _secretToken = null;
  }

  String? get secretToken => _secretToken;

  final _revoked = StreamController<void>.broadcast();

  @override
  Stream<void> get sessionRevoked => _revoked.stream;

  /// Simulates the provider ending the session while online (ADR-0024).
  void revoke() {
    _session = null;
    _secretToken = null;
    _revoked.add(null);
  }
}
