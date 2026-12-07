import 'dart:typed_data';

import 'package:foundation/foundation.dart';

import 'app_services.dart';
import 'command.dart';

/// An authenticated session, cached securely so offline use continues
/// (ADR-0008, LF-INV-SEC-002). Holds identity only — the access/refresh tokens
/// never leave secure storage and are NOT part of this object (LF-INV-SEC-001).
class AuthSession {
  const AuthSession({
    required this.accountId,
    required this.provider, // an AccountProvider name: 'email', 'github', 'google', ...
    required this.issuedAt,
    this.displayName,
    this.email,
    this.avatarUrl,
  });

  final String accountId; // opaque provider user id
  final String provider;
  final Instant issuedAt;

  /// AUTH3 (ADR-0113): how the account presents itself at its provider
  /// (not secrets). The picture is fetched once, at sign-in.
  final String? displayName;
  final String? email;
  final Uri? avatarUrl;
}

/// AUTH3 (ADR-0113): the bytes of an account's picture, or null when it
/// could not be fetched (offline, refused, too large). Never throws.
typedef AvatarFetcher = Future<Uint8List?> Function(Uri url);

/// How the user wants to sign in (ADR-0003 / S-03a: email + GitHub; AUTH1,
/// ADR-0111: Google, Microsoft, Discord, Facebook).
sealed class SignInRequest {
  const SignInRequest();
}

class EmailPasswordSignIn extends SignInRequest {
  const EmailPasswordSignIn(this.email, this.password);
  final String email;
  final String password;
  // Never print the password.
  @override
  String toString() => 'EmailPasswordSignIn($email)';
}

class OAuthSignIn extends SignInRequest {
  const OAuthSignIn(this.provider);

  /// Provider name, one of [oauthProviders].
  final String provider;
}

/// The OAuth providers offered at sign-in, in the order shown (ADR-0111).
const oauthProviders = ['google', 'microsoft', 'github', 'discord', 'facebook'];

/// AUTH2 (ADR-0112): a new email account, confirmed with the 6-digit code the
/// provider emailed ([AuthGateway.registerEmail]).
class EmailCodeSignIn extends SignInRequest {
  const EmailCodeSignIn(this.email, this.code);
  final String email;
  final String code;
  // Never print the code.
  @override
  String toString() => 'EmailCodeSignIn($email)';
}

/// AUTH2 (ADR-0112): a forgotten password: the code from the reset email and
/// the new password. Signs in with it.
class PasswordResetSignIn extends SignInRequest {
  const PasswordResetSignIn(this.email, this.code, this.newPassword);
  final String email;
  final String code;
  final String newPassword;
  // Never print the code or the password.
  @override
  String toString() => 'PasswordResetSignIn($email)';
}

/// AUTH2 (ADR-0112): one @, something before it, a dot in the domain, no
/// spaces. The provider has the last word.
bool isPlausibleEmail(String s) =>
    RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(s);

/// What an emailed code is for (ADR-0112).
enum EmailCodePurpose { confirmAccount, resetPassword }

/// The shortest password the app accepts for a new account or a reset
/// (ADR-0112). The provider may require more; its answer is shown then.
const minPasswordLength = 8;

enum AuthFailureKind {
  notConfigured,
  cancelled,
  invalidCredentials,
  network,
  other,
  // AUTH2 (ADR-0112)
  /// The code is wrong, used or expired.
  wrongCode,
  /// Too many emails or attempts; try again later.
  tooManyRequests,
  /// The provider refused the password as too weak.
  weakPassword,
  /// An account with this email exists already.
  accountExists,
  /// The provider refused the email address.
  invalidEmail,
}

/// A sign-in that did not produce a session. [message] is safe to show to the
/// user: it never contains a token or password.
class AuthFailure implements Exception {
  const AuthFailure(this.kind, this.message);
  final AuthFailureKind kind;
  final String message;
  @override
  String toString() => 'AuthFailure($kind): $message';
}

/// The only port that talks to the identity provider (Supabase Auth, ADR-0003).
///
/// LF-INV-SEC-002: called ONLY for sign-in, session read and sign-out — never
/// on the data read path. An auth failure or offline state must never block
/// access to the active profile's local data.
abstract interface class AuthGateway {
  /// Whether this build has an identity provider configured at all.
  bool get isConfigured;

  /// Interactive sign-in. Throws [AuthFailure] on failure.
  Future<AuthSession> signIn(SignInRequest request);

  /// AUTH2 (ADR-0112): creates an email account; the provider emails a code
  /// to confirm it ([EmailCodeSignIn]). Returns false when the provider needs
  /// no confirmation: the account can sign in with its password at once.
  /// [displayName] is kept by the provider as the account's name. Starts no
  /// session. Throws [AuthFailure].
  Future<bool> registerEmail(String email, String password, {String? displayName});

  /// AUTH2 (ADR-0112): emails a code: a new one to confirm an account, or
  /// one to reset its password ([PasswordResetSignIn]). Says nothing about
  /// whether the account exists. Throws [AuthFailure].
  Future<void> sendEmailCode(String email, EmailCodePurpose purpose);

  /// The cached session from secure storage. MUST NOT hit the network.
  Future<AuthSession?> currentSession();

  /// Clear the cached session. Local profiles and their data are untouched
  /// (OQ-S7: sign-out returns to the profile chooser, nothing is deleted).
  Future<void> signOut();

  /// Fires when the PROVIDER ended the session on its own while online (for
  /// example the refresh token was revoked). It must NOT fire for being
  /// offline or for an access token that merely expired (LF-INV-SEC-002), nor
  /// for an app-initiated [signOut]. ADR-0024 then locks the profile.
  Stream<void> get sessionRevoked;
}

/// Result of a sign-in as the UI needs it.
sealed class SignInOutcome {
  const SignInOutcome();
}

/// The account is now bound to the active profile (possibly after switching
/// to the profile that already belonged to this account).
class SignedIn extends SignInOutcome {
  const SignedIn(this.profile, {this.switchedProfile = false});
  final ProfileView profile;
  final bool switchedProfile;
}

/// The active profile already holds data: the user must choose between moving
/// it to the account and starting a separate data space (ADR-0008). Call
/// [AccountService.completeBind] or [AccountService.cancelPendingBind].
class NeedsBindChoice extends SignInOutcome {
  const NeedsBindChoice({required this.provider});
  final String provider;
}

class SignInFailed extends SignInOutcome {
  const SignInFailed(this.message, {this.kind = AuthFailureKind.other});
  final String message;
  final AuthFailureKind kind;
}

/// AUTH2 (ADR-0112): the result of asking for an emailed code.
sealed class EmailCodeOutcome {
  const EmailCodeOutcome();
}

/// The code is on its way to [email].
class CodeSent extends EmailCodeOutcome {
  const CodeSent(this.email);
  final String email;
}

/// The new account needs no confirmation: sign in with its password.
class NoCodeNeeded extends EmailCodeOutcome {
  const NoCodeNeeded();
}

class CodeNotSent extends EmailCodeOutcome {
  const CodeNotSent(this.message, {this.kind = AuthFailureKind.other});
  final String message;
  final AuthFailureKind kind;
}

/// Account operations for the UI (ADR-0008, OQ-S7). Writes go through the
/// command gateway; the provider is reached only through [AuthGateway].
abstract interface class AccountService {
  bool get signInAvailable;

  Future<SignInOutcome> signIn(SignInRequest request);

  /// Finish a [NeedsBindChoice]: true = move the current data to the account
  /// (no id changes, LF-INV-ID-001); false = new isolated profile
  /// (LF-INV-ID-002), the guest profile stays on the device.
  Future<SignInOutcome> completeBind({required bool moveData});

  /// Abandon a [NeedsBindChoice]: the provider session is signed out, nothing
  /// is bound.
  Future<void> cancelPendingBind();

  /// AUTH2 (ADR-0112): a new email account. [CodeSent]: confirm it with
  /// `signIn(EmailCodeSignIn(...))`; [NoCodeNeeded]: sign in with the
  /// password.
  Future<EmailCodeOutcome> register({
    required String email,
    required String password,
    String? displayName,
  });

  /// AUTH2 (ADR-0112): a (new) code by email, to confirm an account or to
  /// reset its password (then `signIn(PasswordResetSignIn(...))`).
  Future<EmailCodeOutcome> sendEmailCode(String email, EmailCodePurpose purpose);

  /// Sign out of the active profile (ADR-0024): the profile keeps its account
  /// and its data, becomes locked until that account signs in again, and the
  /// app moves to a guest profile and the profile chooser (OQ-S7).
  Future<CommandResult> signOut();
}
