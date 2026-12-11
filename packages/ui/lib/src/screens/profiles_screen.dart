import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/readable_width.dart';

import '../messages.dart';
import '../shell.dart' show ProfileAvatar, shellMenuButton;
import '../providers.dart';
import 'account_card.dart';
import 'data_card.dart';
import '../l10n.dart';

/// Profile chooser (OQ-S7): every profile on the device stays listed and its
/// data stays on the device. Switching re-scopes the whole app to that
/// profile's workspace (LF-INV-ID-002).
class ProfilesScreen extends ConsumerWidget {
  const ProfilesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profiles = ref.watch(profilesProvider);
    return Scaffold(
      appBar: AppBar(leading: shellMenuButton(context), title: Text(context.l10n.profiles)),
      body: ReadableWidth(child: profiles.when(
        loading: () => Center(
          child: CircularProgressIndicator(semanticsLabel: context.l10n.loadingProfiles),
        ),
        error: (e, _) => Center(child: Text(context.l10n.couldNotLoadProfiles)),
        data: (list) {
          final active = list.where((p) => p.isActive).firstOrNull;
          return ListView(
            children: [
              if (active != null) AccountCard(profile: active),
              if (active != null) const DataCard(),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                child: Text(context.l10n.profilesOnThisDevice,
                    style: Theme.of(context).textTheme.titleSmall),
              ),
              for (final p in list) _ProfileTile(profile: p),
            ],
          );
        },
      )),
    );
  }
}

String _title(ProfileView p) {
  // AUTH3 (ADR-0113): the account's own name first.
  if (p.shownName.trim().isNotEmpty) return p.shownName;
  return p.isBound ? 'Account profile' : 'Guest';
}

String _subtitle(ProfileView p) {
  if (!p.isBound) return 'Guest profile, data stays on this device';
  final provider = providerLabel(p.provider) ?? p.provider ?? 'an account';
  final email = p.email == null ? '' : '${p.email} · ';
  // ADR-0024: the account signed out; its data is kept but locked.
  if (p.isLocked) return '$email$provider account · signed out. Sign in to open it.';
  return '${email}Signed in with $provider';
}

class _ProfileTile extends ConsumerWidget {
  const _ProfileTile({required this.profile});
  final ProfileView profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = profile;
    final Widget action = p.isActive
        ? Chip(label: Text(context.l10n.active))
        : p.isLocked
            ? FilledButton.tonalIcon(
                // Signing in with this profile's account unlocks and opens
                // it (ADR-0024); another account goes to its own profile.
                onPressed: () => startSignIn(context, ref),
                icon: const Icon(Icons.login),
                label: Text(context.l10n.signInToOpen),
              )
            : FilledButton.tonal(
                onPressed: () => _switch(context, ref),
                child: Text(context.l10n.switchLabel),
              );
    return ListTile(
      key: ValueKey('profile-${p.id}'),
      // AUTH3 (ADR-0113): the account's picture when it has one.
      leading: p.avatar != null && !p.isLocked
          ? ProfileAvatar(
              profile: p,
              name: _title(p),
              radius: 20,
              background: Theme.of(context).colorScheme.primaryContainer,
              foreground: Theme.of(context).colorScheme.onPrimaryContainer,
            )
          : CircleAvatar(
              child: Icon(p.isLocked
                  ? Icons.lock_outline
                  : p.isBound
                      ? Icons.account_circle
                      : Icons.person_outline),
            ),
      title: Text(_title(p)),
      subtitle: Text(_subtitle(p)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          action,
          // The open profile cannot be deleted (switch first, ADR-0027).
          if (!p.isActive)
            IconButton(
              tooltip: context.l10n.deleteValue2(_title(p)),
              icon: const Icon(Icons.delete_outline),
              onPressed: () => _delete(context, ref),
            ),
        ],
      ),
    );
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final p = profile;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        key: const Key('delete-profile'),
        title: Text(context.l10n.deleteValue(_title(p))),
        content: Text(
          'All tasks and history of this profile are deleted from this '
          'device. This cannot be undone.'
          '${p.isBound ? ' Nothing of it is stored online yet, so the '
              'account cannot bring it back.' : ''}'
          '\n\nTo keep a copy, switch to it and export it first.',
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(context.l10n.cancel)),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(context.l10n.deleteProfile),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    final result = await ref.read(profileServiceProvider).delete(p.id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
          content: Text(result is CommandFailure
              ? describeFailure(result)
              : '"${_title(p)}" was deleted.')));
    ref.invalidate(profilesProvider);
  }

  Future<void> _switch(BuildContext context, WidgetRef ref) async {
    final result = await ref.read(profileServiceProvider).switchTo(profile.id);
    if (result is CommandFailure) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(describeFailure(result))));
      }
      return;
    }
    // In the app the whole provider scope is rebuilt for the new profile's
    // store (SR-03), which unmounts this widget; then there is nothing left
    // to refresh and `ref` must not be used.
    if (!context.mounted) return;
    // Re-scope everything to the newly active profile.
    ref.invalidate(activeProfileProvider);
    ref.invalidate(profilesProvider);
  }
}
