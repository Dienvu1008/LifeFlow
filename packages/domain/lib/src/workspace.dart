// Workspace & Access domain (P01, T4). Pure: LocalProfile / Workspace /
// AccountBinding value objects and the guest-first binding rule (ADR-0008).
// No Flutter, no database, no auth SDK (FF-ARCH-01). The persistence shapes
// live in infrastructure/schema.dart; the auth port lives in application.
import 'package:foundation/foundation.dart';

/// Which identity provider an account binding came from (ADR-0003 / S-03a;
/// AUTH1, ADR-0111: Google, Microsoft, Discord and Facebook added). The
/// string value is what we persist; new values are only ever appended.
enum AccountProvider {
  email,
  github,
  google,
  microsoft,
  discord,
  facebook;

  static AccountProvider fromName(String v) =>
      AccountProvider.values.byName(v);
}

/// A LocalProfile may be bound to at most one cloud account (ADR-0008).
/// Binding carries identity only — never any secret (tokens stay in secure
/// storage, LF-INV-SEC-001). The [accountId] is the opaque provider id.
class AccountBinding {
  const AccountBinding({
    required this.accountId,
    required this.provider,
    required this.boundAt,
  });

  final String accountId; // opaque, from the auth provider
  final AccountProvider provider;
  final Instant boundAt;

  @override
  bool operator ==(Object other) =>
      other is AccountBinding &&
      other.accountId == accountId &&
      other.provider == provider;

  @override
  int get hashCode => Object.hash(accountId, provider);
}

/// A workspace of a profile's store (LF-INV-WA-001, refined by P04b T8,
/// ADR-0060): the profile's one personal workspace ([ownerId] = the profile
/// id), or a shared space the profile's account belongs to ([ownerId] = the
/// space owner's account id). Ids are never re-keyed (LF-INV-ID-001).
class Workspace {
  const Workspace({
    required this.workspaceId,
    required this.ownerId,
    this.kind = 'personal',
  });

  final EntityId workspaceId;
  final String ownerId;
  final String kind; // 'personal' | 'shared' (P04b)
  bool get isShared => kind == 'shared';

  @override
  bool operator ==(Object other) =>
      other is Workspace &&
      other.workspaceId == workspaceId &&
      other.ownerId == ownerId &&
      other.kind == kind;

  @override
  int get hashCode => Object.hash(workspaceId, ownerId, kind);
}

/// A device-local profile. Exists from first launch with a stable [profileId]
/// and exactly one Personal Workspace; since P04b its store may also hold
/// shared spaces, and [activeWorkspaceId] is the one being shown, personal or
/// shared (LF-INV-WA-001 as refined by ADR-0060). It may later be bound to
/// one account; binding does not change any id (LF-INV-ID-001).
class LocalProfile {
  const LocalProfile({
    required this.profileId,
    required this.activeWorkspaceId,
    this.displayName = '',
    this.binding,
    this.signedOut = false,
  });

  final EntityId profileId;
  final EntityId activeWorkspaceId;
  final String displayName;
  final AccountBinding? binding;

  /// ADR-0024: the user signed out of this profile's account. The binding is
  /// kept, so the profile still belongs to that account; it is locked until
  /// the SAME account signs in again. Never set by offline or token expiry.
  final bool signedOut;

  bool get isBound => binding != null;

  /// Open only after its account signs in again.
  bool get isLocked => isBound && signedOut;

  /// Whether a sign-in by [accountId] may unlock this profile (ADR-0024).
  bool canResumeWith(String accountId) =>
      isLocked && binding!.accountId == accountId;

  /// Bind an account to THIS profile without re-keying anything
  /// (LF-INV-ID-001). Returns a copy with the binding set; ids are preserved.
  LocalProfile boundTo(AccountBinding b) => LocalProfile(
        profileId: profileId, // unchanged
        activeWorkspaceId: activeWorkspaceId, // unchanged
        displayName: displayName,
        binding: b,
      );

  @override
  bool operator ==(Object other) =>
      other is LocalProfile &&
      other.profileId == profileId &&
      other.activeWorkspaceId == activeWorkspaceId &&
      other.displayName == displayName &&
      other.binding == binding &&
      other.signedOut == signedOut;

  @override
  int get hashCode =>
      Object.hash(profileId, activeWorkspaceId, displayName, binding, signedOut);
}

/// What to do when an account signs in from a given profile.
sealed class BindDecision {
  const BindDecision();
}

/// Bind the current profile in place. No id is copied or re-keyed
/// (ADR-0008 "Yes, move my data"; LF-INV-ID-001). Used when the profile is
/// empty (auto) or the user chose "move".
class BindInPlace extends BindDecision {
  const BindInPlace(this.binding);
  final AccountBinding binding;
}

/// Create a new, isolated profile+workspace for the account; the previous
/// profile and its data stay on the device untouched (ADR-0008 "No, new
/// session"). The new space has fresh ids so profiles stay isolated
/// (LF-INV-ID-002).
class CreateNewBoundProfile extends BindDecision {
  const CreateNewBoundProfile({
    required this.newProfileId,
    required this.newWorkspaceId,
    required this.binding,
  });
  final EntityId newProfileId;
  final EntityId newWorkspaceId;
  final AccountBinding binding;
}

/// Applies the guest-first bind-or-new rule (ADR-0008). This is the pure
/// decision; the command handler persists the result transactionally.
class ProfileBinder {
  const ProfileBinder();

  /// Decide how to bind [binding] to [profile].
  ///
  /// - Empty profile (no data): bind in place without asking (ADR-0008).
  /// - Profile with data: the UI must have asked the user; [moveData] carries
  ///   the answer. true -> bind in place (keep every id); false -> a new
  ///   isolated profile, generating [newProfileId]/[newWorkspaceId].
  ///
  /// A profile holds at most one account (ADR-0008). For an already-bound
  /// profile, a different account may only sign in on a NEW profile (OQ-S7):
  /// [moveData] false creates it; [moveData] true throws [ArgumentError].
  BindDecision decide({
    required LocalProfile profile,
    required bool hasData,
    required bool moveData,
    required AccountBinding binding,
    EntityId? newProfileId,
    EntityId? newWorkspaceId,
  }) {
    if (profile.isBound) {
      if (moveData) {
        throw ArgumentError('profile already bound to an account');
      }
      return CreateNewBoundProfile(
        newProfileId: newProfileId ?? EntityId.generate(),
        newWorkspaceId: newWorkspaceId ?? EntityId.generate(),
        binding: binding,
      );
    }
    if (!hasData || moveData) {
      return BindInPlace(binding);
    }
    return CreateNewBoundProfile(
      newProfileId: newProfileId ?? EntityId.generate(),
      newWorkspaceId: newWorkspaceId ?? EntityId.generate(),
      binding: binding,
    );
  }
}
