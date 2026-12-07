import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../messages.dart';
import '../providers.dart';

import '../l10n.dart';
import 'email_account.dart' show startPasswordReset, startRegister;

/// The name of an OAuth provider as its owner writes it (brand names are not
/// translated); null for email or an unknown provider (ADR-0111).
String? providerLabel(String? provider) => switch (provider) {
      'google' => 'Google',
      'microsoft' => 'Microsoft',
      'github' => 'GitHub',
      'discord' => 'Discord',
      'facebook' => 'Facebook',
      _ => null,
    };

/// A Material icon for each provider (no brand artwork is bundled).
IconData providerIcon(String provider) => switch (provider) {
      'google' => Icons.g_mobiledata,
      'microsoft' => Icons.window,
      'github' => Icons.code,
      'discord' => Icons.discord,
      'facebook' => Icons.facebook,
      _ => Icons.login,
    };

/// Sign-in state of the ACTIVE profile, with sign-in / sign-out (ADR-0008,
/// OQ-S7). Signing in is optional: the app is fully usable as a guest.
class AccountCard extends ConsumerWidget {
  const AccountCard({super.key, required this.profile});
  final ProfileView profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accounts = ref.watch(accountServiceProvider);
    final theme = Theme.of(context);
    final provider = providerLabel(profile.provider) ??
        (profile.provider == 'email' ? 'email' : 'an account');

    return Card(
      key: const Key('account-card'),
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.account, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              profile.isBound
                  ? 'Signed in with $provider.'
                  : 'Using LifeFlow as a guest. Your data stays on this device.',
            ),
            const SizedBox(height: 12),
            if (profile.isBound)
              OutlinedButton.icon(
                onPressed: () => _signOut(context, ref),
                icon: const Icon(Icons.logout),
                label: Text(context.l10n.signOut),
              )
            else if (accounts.signInAvailable)
              FilledButton.icon(
                onPressed: () => startSignIn(context, ref),
                icon: const Icon(Icons.login),
                label: Text(context.l10n.signIn),
              )
            else
              Text(context.l10n.signInIsNotConfiguredIn,
                  style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }

  Future<void> _signOut(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.signOut2),
        content: const Text(
            'Your data stays on this device, locked until you sign in again '
            'with this account. LifeFlow switches to a guest profile.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(context.l10n.cancel)),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(context.l10n.signOut)),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    final r = await ref.read(accountServiceProvider).signOut();
    if (!context.mounted) return;
    if (r is CommandFailure) {
      _snack(context, describeFailure(r));
      return;
    }
    // In the app the scope is replaced by the guest's (so this point is not
    // reached); kept for hosts that update in place.
    _refresh(ref);
    _snack(context, 'Signed out. Sign in again to open your data.');
  }
}

/// The whole sign-in flow: credentials -> provider -> (if needed) the
/// move-or-new choice -> refresh. Exposed for tests.
Future<void> startSignIn(BuildContext context, WidgetRef ref) async {
  final choice = await showDialog<Object>(
    context: context,
    builder: (_) => const SignInDialog(),
  );
  if (choice == null || !context.mounted) return;
  // AUTH2 (ADR-0112): the dialog's two other ways.
  if (choice is _RegisterChoice) return startRegister(context, ref);
  if (choice is _ForgotChoice) return startPasswordReset(context, ref, email: choice.email);
  final request = choice as SignInRequest;

  final accounts = ref.read(accountServiceProvider);
  final outcome = await runWithSignInProgress(context, accounts.signIn(request),
      waitingForBrowser: request is OAuthSignIn);
  if (!context.mounted) return;
  await finishSignIn(context, ref, outcome);
}

/// After the provider answered: the move-or-new choice if needed, then the
/// refresh and a note ([signedInMessage] instead of the usual one).
Future<void> finishSignIn(BuildContext context, WidgetRef ref, SignInOutcome outcome,
    {String? signedInMessage}) async {
  final accounts = ref.read(accountServiceProvider);
  if (outcome is NeedsBindChoice) {
    final move = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.moveYourDataToThisAccount),
        content: const Text(
          'Move the data you are using now to this account?\n\n'
          'Move: this profile and everything in it now belongs to the account.\n'
          'New space: the account starts empty. Your current data stays on this '
          'device as a separate guest profile.',
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(context.l10n.cancel)),
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(context.l10n.newSpace)),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(context.l10n.moveMyData)),
        ],
      ),
    );
    if (!context.mounted) return;
    if (move == null) {
      await accounts.cancelPendingBind();
      return;
    }
    outcome = await accounts.completeBind(moveData: move);
    if (!context.mounted) return;
  }

  switch (outcome) {
    case SignedIn(:final switchedProfile):
      _refresh(ref);
      _snack(
          context,
          signedInMessage ??
              (switchedProfile
                  ? 'Signed in. Switched to this account\'s profile.'
                  : 'Signed in.'));
    case SignInFailed(:final message):
      _snack(context, message);
    case NeedsBindChoice():
      break; // handled above
  }
}

/// [work] behind a modal "signing in" note.
Future<T> runWithSignInProgress<T>(BuildContext context, Future<T> work,
    {required bool waitingForBrowser}) async {
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => PopScope(
      canPop: false,
      child: AlertDialog(
        content: Row(children: [
          CircularProgressIndicator(semanticsLabel: context.l10n.signingIn),
          const SizedBox(width: 16),
          Expanded(
            child: Text(waitingForBrowser
                ? 'Finish signing in in your browser.'
                : 'Signing in...'),
          ),
        ]),
      ),
    ),
  );
  try {
    return await work;
  } finally {
    if (context.mounted) Navigator.of(context, rootNavigator: true).pop();
  }
}

void _refresh(WidgetRef ref) {
  ref.invalidate(activeProfileProvider);
  ref.invalidate(profilesProvider);
}

void _snack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// AUTH2 (ADR-0112): the sign-in dialog's other answers.
class _RegisterChoice {
  const _RegisterChoice();
}

class _ForgotChoice {
  const _ForgotChoice(this.email);
  final String email;
}

/// Email + password or a provider (a [SignInRequest]), or creating an
/// account or resetting a password. Never stores anything.
class SignInDialog extends StatefulWidget {
  const SignInDialog({super.key});
  @override
  State<SignInDialog> createState() => _SignInDialogState();
}

class _SignInDialogState extends State<SignInDialog> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submitEmail() {
    final email = _email.text.trim();
    if (!email.contains('@') || _password.text.isEmpty) {
      setState(() => _error = 'Enter your email and password.');
      return;
    }
    Navigator.pop(context, EmailPasswordSignIn(email, _password.text));
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: Text(context.l10n.signIn),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // AUTH1 (ADR-0111): every provider the app offers, in order.
              for (final p in oauthProviders)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: FilledButton.tonalIcon(
                    key: Key('sign-in-$p'),
                    onPressed: () => Navigator.pop(context, OAuthSignIn(p)),
                    icon: Icon(providerIcon(p)),
                    label: Text(context.l10n.continueWithProvider(providerLabel(p) ?? p)),
                  ),
                ),
              const SizedBox(height: 8),
              Text(context.l10n.orUseEmail),
              TextField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                autofillHints: const [AutofillHints.email],
                decoration: InputDecoration(labelText: context.l10n.email),
              ),
              TextField(
                controller: _password,
                obscureText: true,
                autofillHints: const [AutofillHints.password],
                decoration: InputDecoration(labelText: context.l10n.password, errorText: _error),
                onSubmitted: (_) => _submitEmail(),
              ),
              // AUTH2 (ADR-0112)
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                children: [
                  TextButton(
                    key: const Key('forgot-password'),
                    onPressed: () => Navigator.pop(context, _ForgotChoice(_email.text.trim())),
                    child: Text(context.l10n.forgotPassword),
                  ),
                  TextButton(
                    key: const Key('create-account'),
                    onPressed: () => Navigator.pop(context, const _RegisterChoice()),
                    child: Text(context.l10n.createAccount),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(context.l10n.cancel)),
          FilledButton(onPressed: _submitEmail, child: Text(context.l10n.signIn)),
        ],
      );
}
