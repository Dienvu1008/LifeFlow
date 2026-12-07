// P01 T6b: the real AuthGateway over Supabase Auth (ADR-0003), following
// spike S-03a: the SDK owns PKCE (S256) and state; Windows uses a loopback
// redirect on a free port, Android a deep link. Tokens, the session and the PKCE
// verifier live only in secure storage (LF-INV-SEC-001); nothing here is
// called on the data read path (LF-INV-SEC-002).
import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart' show maxAvatarBytes;
import 'package:supabase_flutter/supabase_flutter.dart';

import 'auth_config.dart';
import 'desktop_loopback.dart';

const _secure = FlutterSecureStorage();

/// The Supabase session, persisted in platform secure storage (SR-02/SR-07).
class SecureSessionStorage extends LocalStorage {
  const SecureSessionStorage();
  static const _key = 'lifeflow.auth.session.v1';

  @override
  Future<void> initialize() async {}
  @override
  Future<String?> accessToken() => _secure.read(key: _key);
  @override
  Future<bool> hasAccessToken() => _secure.containsKey(key: _key);
  @override
  Future<void> persistSession(String persistSessionString) =>
      _secure.write(key: _key, value: persistSessionString);
  @override
  Future<void> removePersistedSession() => _secure.delete(key: _key);
}

/// The PKCE code verifier, also in secure storage instead of the SDK's
/// shared_preferences default (it is a secret for the duration of the flow).
class SecurePkceStorage extends GotrueAsyncStorage {
  const SecurePkceStorage();
  static const _prefix = 'lifeflow.auth.pkce.';

  @override
  Future<String?> getItem({required String key}) =>
      _secure.read(key: '$_prefix$key');
  @override
  Future<void> setItem({required String key, required String value}) =>
      _secure.write(key: '$_prefix$key', value: value);
  @override
  Future<void> removeItem({required String key}) =>
      _secure.delete(key: '$_prefix$key');
}

/// AUTH1 (ADR-0111): a provider as Supabase knows it, and the scopes to ask.
typedef OAuthTarget = ({OAuthProvider provider, String? scopes});

/// Our provider name (application `oauthProviders`) -> Supabase's; null for
/// one this build does not offer. Supabase calls Microsoft "azure" and needs
/// the `email` scope from it (it refuses an account without an email).
OAuthTarget? oauthTargetOf(String provider) => switch (provider) {
      'google' => (provider: OAuthProvider.google, scopes: null),
      'microsoft' => (provider: OAuthProvider.azure, scopes: 'email'),
      'github' => (provider: OAuthProvider.github, scopes: null),
      'discord' => (provider: OAuthProvider.discord, scopes: null),
      'facebook' => (provider: OAuthProvider.facebook, scopes: null),
      _ => null,
    };

/// Supabase's provider name (`app_metadata.provider`) -> ours; anything
/// else (email, phone, a provider this build does not know) counts as email.
String accountProviderOf(String? supabaseName) => switch (supabaseName) {
      'azure' => 'microsoft',
      'google' || 'github' || 'discord' || 'facebook' => supabaseName!,
      _ => 'email',
    };

class SupabaseAuthGateway implements AuthGateway {
  SupabaseAuthGateway._(this.isConfigured) {
    if (isConfigured) {
      // gotrue emits signedOut when it gives up on the session itself (an
      // invalid/revoked refresh token, seen only online). Network failures
      // during refresh are retried and do NOT emit it, so being offline never
      // locks a profile (LF-INV-SEC-002, ADR-0024).
      _auth.onAuthStateChange.listen((s) {
        if (s.event == AuthChangeEvent.signedOut && !_signingOut) {
          _revoked.add(null);
        }
      }, onError: (Object _) {});
    }
  }

  @override
  final bool isConfigured;

  final _revoked = StreamController<void>.broadcast();
  bool _signingOut = false;

  @override
  Stream<void> get sessionRevoked => _revoked.stream;

  /// Initializes the SDK when the build has a Supabase URL + anon key
  /// (`--dart-define`). Without them sign-in is unavailable but the app works
  /// fully as a guest (ADR-0008).
  static Future<SupabaseAuthGateway> initialize() async {
    if (!AuthConfig.isConfigured) return SupabaseAuthGateway._(false);
    await Supabase.initialize(
      url: AuthConfig.supabaseUrl,
      // The anon key is the "publishable" client key in the current SDK.
      publishableKey: AuthConfig.supabaseAnonKey,
      authOptions: const FlutterAuthClientOptions(
        authFlowType: AuthFlowType.pkce,
        localStorage: SecureSessionStorage(),
        pkceAsyncStorage: SecurePkceStorage(),
      ),
      debug: false, // never log auth traffic (SR-08)
    );
    return SupabaseAuthGateway._(true);
  }

  GoTrueClient get _auth => Supabase.instance.client.auth;

  bool get _isDesktop =>
      !kIsWeb && (Platform.isWindows || Platform.isLinux || Platform.isMacOS);

  @override
  Future<AuthSession> signIn(SignInRequest request) async {
    if (!isConfigured) {
      throw const AuthFailure(
          AuthFailureKind.notConfigured, 'Sign-in is not configured in this build.');
    }
    await _guard(() async {
      switch (request) {
        case EmailPasswordSignIn(:final email, :final password):
          await _auth.signInWithPassword(email: email.trim(), password: password);
        case OAuthSignIn(:final provider):
          final target = oauthTargetOf(provider);
          if (target == null) {
            throw AuthFailure(AuthFailureKind.other, 'Unsupported provider: $provider');
          }
          await (_isDesktop ? _desktopOAuth(target) : _mobileOAuth(target));
        // AUTH2 (ADR-0112): the 6-digit codes from the emails.
        case EmailCodeSignIn(:final email, :final code):
          await _auth.verifyOTP(email: email.trim(), token: code.trim(), type: OtpType.signup);
        case PasswordResetSignIn(:final email, :final code, :final newPassword):
          await _auth.verifyOTP(email: email.trim(), token: code.trim(), type: OtpType.recovery);
          try {
            await _auth.updateUser(UserAttributes(password: newPassword));
          } catch (_) {
            // The code is used up and the password unchanged: never keep a
            // session the person did not finish setting up.
            await signOut();
            rethrow;
          }
      }
    }, passwordSignIn: request is EmailPasswordSignIn);
    final session = _toSession(_auth.currentSession,
        used: switch (request) {
          OAuthSignIn(:final provider) => provider,
          EmailPasswordSignIn() || EmailCodeSignIn() || PasswordResetSignIn() => 'email',
        });
    if (session == null) {
      throw const AuthFailure(AuthFailureKind.other, 'Sign-in did not return a session.');
    }
    return session;
  }

  @override
  Future<bool> registerEmail(String email, String password, {String? displayName}) async {
    _requireConfigured();
    final res = await _guard(() => _auth.signUp(
          email: email.trim(),
          password: password,
          // AUTH3 reads the name back (OAuth providers use these keys too).
          data: displayName == null ? null : {'full_name': displayName, 'name': displayName},
        ));
    if (res.session != null) {
      // The project confirms nothing: no code. The account service signs in
      // with the password, as for any account, so nothing stays unbound.
      await signOut();
      return false;
    }
    // A new account, or (to keep accounts private) an email that has one
    // already: the provider answers the same way.
    return true;
  }

  @override
  Future<void> sendEmailCode(String email, EmailCodePurpose purpose) async {
    _requireConfigured();
    final address = email.trim();
    await _guard(() => switch (purpose) {
          EmailCodePurpose.confirmAccount => _auth.resend(type: OtpType.signup, email: address),
          EmailCodePurpose.resetPassword => _auth.resetPasswordForEmail(address),
        });
  }

  void _requireConfigured() {
    if (!isConfigured) {
      throw const AuthFailure(
          AuthFailureKind.notConfigured, 'Sign-in is not configured in this build.');
    }
  }

  /// Every call to the provider: its errors as [AuthFailure]s.
  Future<T> _guard<T>(Future<T> Function() run, {bool passwordSignIn = false}) async {
    try {
      return await run();
    } on AuthFailure {
      rethrow;
    } on AuthException catch (e) {
      // e.message comes from the provider and never contains a token.
      throw authFailureOf(
          code: e.code, statusCode: e.statusCode, message: e.message, passwordSignIn: passwordSignIn);
    } on SocketException {
      throw const AuthFailure(AuthFailureKind.network,
          'Could not reach the sign-in service. Check your connection.');
    } on TimeoutException {
      throw const AuthFailure(
          AuthFailureKind.cancelled, 'Sign-in was not completed in time.');
    }
  }

  /// Windows: open a loopback on a free port, get the SDK's authorize URL for
  /// it (the SDK stores the verifier), capture the code, then let the SDK
  /// exchange it (S-03a).
  Future<void> _desktopOAuth(OAuthTarget target) async {
    final loopback = await DesktopLoopback.open();
    final String code;
    try {
      final res = await _auth.getOAuthSignInUrl(
        provider: target.provider,
        redirectTo: loopback.redirect,
        scopes: target.scopes,
      );
      code = await loopback.capture(authorizeUrl: Uri.parse(res.url));
    } finally {
      await loopback.close();
    }
    await _auth.exchangeCodeForSession(code);
  }

  /// Android: the deep link returns to the app; supabase_flutter exchanges the
  /// code and emits signedIn.
  Future<void> _mobileOAuth(OAuthTarget target) async {
    final signedIn = _auth.onAuthStateChange
        .firstWhere((s) => s.event == AuthChangeEvent.signedIn)
        .timeout(AuthConfig.oauthTimeout);
    final launched = await _auth.signInWithOAuth(
      target.provider,
      redirectTo: AuthConfig.mobileRedirect,
      scopes: target.scopes,
      authScreenLaunchMode: LaunchMode.externalApplication,
    );
    if (!launched) {
      throw const AuthFailure(AuthFailureKind.other, 'Could not open the browser.');
    }
    await signedIn;
  }

  @override
  Future<AuthSession?> currentSession() async {
    if (!isConfigured) return null;
    // In-memory/secure-storage cache only; no network (LF-INV-SEC-002).
    return _toSession(_auth.currentSession);
  }

  /// P04 T5 (ADR-0058): the access token for the sync server, only while
  /// the signed-in account is [accountId] (the profile's own): a session of
  /// another account never syncs this profile. Refreshed when it is about to
  /// expire; offline, the old one is returned and the call fails as offline.
  /// Never logged (SR-08).
  Future<String?> accessTokenFor(String? accountId) async {
    if (!isConfigured || accountId == null) return null;
    final current = _auth.currentSession;
    if (current == null || current.user.id != accountId) return null;
    final expiresAt = current.expiresAt;
    final soon = DateTime.now().add(const Duration(minutes: 1));
    if (expiresAt != null && DateTime.fromMillisecondsSinceEpoch(expiresAt * 1000).isBefore(soon)) {
      try {
        final refreshed = (await _auth.refreshSession()).session;
        if (refreshed != null && refreshed.user.id == accountId) return refreshed.accessToken;
      } catch (_) {
        // Offline or refused: the server answers for the old token.
      }
    }
    return current.accessToken;
  }

  @override
  Future<void> signOut() async {
    if (!isConfigured) return;
    _signingOut = true; // our own sign-out is not a revocation
    try {
      await _auth.signOut();
    } catch (_) {
      // Offline: the server could not be told, but the device must forget the
      // session anyway so a restart is signed out.
      await const SecureSessionStorage().removePersistedSession();
    } finally {
      // Let the signedOut event of this call pass before re-arming.
      await Future<void>.delayed(Duration.zero);
      _signingOut = false;
    }
  }

  /// [used]: the provider of the sign-in that just happened. Without it (a
  /// cached session) the account's first provider, from Supabase.
  AuthSession? _toSession(Session? s, {String? used}) {
    if (s == null) return null;
    final who = identityOf(s.user.userMetadata, s.user.email);
    return AuthSession(
      accountId: s.user.id,
      provider: used ?? accountProviderOf(s.user.appMetadata['provider'] as String?),
      issuedAt: Instant.now(),
      displayName: who.name,
      email: who.email,
      avatarUrl: who.avatar,
    );
  }

}

/// AUTH3 (ADR-0113): the name, email and picture in a Supabase user's
/// metadata (what Google, GitHub, Discord, Facebook and Microsoft send; an
/// email account's name from sign-up). Only an https picture is kept.
({String? name, String? email, Uri? avatar}) identityOf(Map<String, dynamic>? meta, String? userEmail) {
  String? text(String key) {
    final v = meta?[key];
    return v is String && v.trim().isNotEmpty ? v.trim() : null;
  }

  final avatar = Uri.tryParse(text('avatar_url') ?? text('picture') ?? '');
  final email = (userEmail?.trim().isNotEmpty ?? false) ? userEmail!.trim() : text('email');
  return (
    name: text('full_name') ?? text('name') ?? text('user_name') ?? text('preferred_username'),
    email: email,
    avatar: avatar != null && avatar.scheme == 'https' && avatar.host.isNotEmpty ? avatar : null,
  );
}

/// AUTH3 (ADR-0113): downloads an account picture: https only, 10 s, at most
/// [maxAvatarBytes] (stops reading beyond), an image content type. Null on
/// any failure; the account service also checks the bytes' format.
Future<Uint8List?> fetchAvatarOverHttps(Uri url,
    {HttpClient? client, @visibleForTesting bool allowPlainHttp = false}) async {
  if (url.scheme != 'https' && !(allowPlainHttp && url.scheme == 'http')) return null;
  final http = client ?? HttpClient();
  http.connectionTimeout = const Duration(seconds: 10);
  try {
    final req = await http.getUrl(url).timeout(const Duration(seconds: 10));
    final res = await req.close().timeout(const Duration(seconds: 10));
    final type = res.headers.contentType?.primaryType;
    if (res.statusCode != 200 || (type != null && type != 'image')) {
      await res.drain<void>();
      return null;
    }
    if (res.contentLength > maxAvatarBytes) return null;
    final out = BytesBuilder(copy: false);
    await for (final chunk in res.timeout(const Duration(seconds: 10))) {
      out.add(chunk);
      if (out.length > maxAvatarBytes) return null;
    }
    return out.takeBytes();
  } catch (_) {
    return null;
  } finally {
    if (client == null) http.close(force: true);
  }
}

/// A Supabase Auth error as an [AuthFailure] (AUTH2, ADR-0112: by its error
/// code first). A bare 400 means wrong credentials only for a password
/// sign-in. [message] comes from the provider and never holds a token.
AuthFailure authFailureOf({
  String? code,
  String? statusCode,
  required String message,
  bool passwordSignIn = false,
}) {
  switch (code) {
    case 'invalid_credentials':
      return const AuthFailure(
          AuthFailureKind.invalidCredentials, 'The email or password is incorrect.');
    case 'email_not_confirmed':
      return const AuthFailure(AuthFailureKind.invalidCredentials,
          'Please confirm your email address first.');
    case 'otp_expired':
      return const AuthFailure(
          AuthFailureKind.wrongCode, 'The code is wrong or has expired. Ask for a new one.');
    case 'over_email_send_rate_limit' || 'over_request_rate_limit':
      return const AuthFailure(
          AuthFailureKind.tooManyRequests, 'Too many attempts. Try again in a few minutes.');
    case 'weak_password' || 'same_password':
      return AuthFailure(AuthFailureKind.weakPassword, message);
    case 'user_already_exists' || 'email_exists':
      return const AuthFailure(AuthFailureKind.accountExists,
          'An account with this email already exists. Sign in, or reset its password.');
    case 'email_address_invalid':
      return const AuthFailure(AuthFailureKind.invalidEmail, 'This email address cannot be used.');
  }
  if (statusCode == '429') {
    return const AuthFailure(
        AuthFailureKind.tooManyRequests, 'Too many attempts. Try again in a few minutes.');
  }
  if (passwordSignIn && statusCode == '400') {
    return const AuthFailure(
        AuthFailureKind.invalidCredentials, 'The email or password is incorrect.');
  }
  return AuthFailure(AuthFailureKind.other, message);
}
