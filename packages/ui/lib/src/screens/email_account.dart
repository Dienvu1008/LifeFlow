// AUTH2 (ADR-0112): a new email account and a forgotten password, each
// confirmed with the 6-digit code the provider emails. The dialogs stay open
// on a wrong code or a refused password, so the person can try again.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n.dart';
import '../providers.dart';
import 'account_card.dart' show finishSignIn, runWithSignInProgress;

/// A failed step as the person reads it: translated for the kinds the app
/// knows, else the provider's own message.
String authMessage(BuildContext context, AuthFailureKind kind, String message) {
  final l = context.l10n;
  return switch (kind) {
    AuthFailureKind.wrongCode => l.authWrongCode,
    AuthFailureKind.tooManyRequests => l.authTooMany,
    AuthFailureKind.weakPassword => l.authWeakPassword,
    AuthFailureKind.accountExists => l.authAccountExists,
    AuthFailureKind.invalidEmail => l.authInvalidEmail,
    _ => message,
  };
}

/// What the person typed for a new account, once the provider took it.
typedef NewAccount = ({String email, String password, bool needsCode});

/// Create an account, confirm it with the emailed code, then sign in (and
/// the move-or-new choice, as for any sign-in).
Future<void> startRegister(BuildContext context, WidgetRef ref) async {
  final account = await showDialog<NewAccount>(
    context: context,
    builder: (_) => const RegisterDialog(),
  );
  if (account == null || !context.mounted) return;
  final SignInOutcome? outcome;
  if (account.needsCode) {
    outcome = await showDialog<SignInOutcome>(
      context: context,
      barrierDismissible: false,
      builder: (_) => EmailCodeDialog(email: account.email, purpose: EmailCodePurpose.confirmAccount),
    );
  } else {
    // The project confirms nothing: sign in with the new password.
    outcome = await runWithSignInProgress(
        context,
        ref.read(accountServiceProvider).signIn(EmailPasswordSignIn(account.email, account.password)),
        waitingForBrowser: false);
  }
  if (outcome == null || !context.mounted) return;
  await finishSignIn(context, ref, outcome, signedInMessage: context.l10n.accountCreated);
}

/// A forgotten password: the email, the code with a new password, then
/// signed in.
Future<void> startPasswordReset(BuildContext context, WidgetRef ref, {String? email}) async {
  final address = await showDialog<String>(
    context: context,
    builder: (_) => ForgotPasswordDialog(initialEmail: email),
  );
  if (address == null || !context.mounted) return;
  final outcome = await showDialog<SignInOutcome>(
    context: context,
    barrierDismissible: false,
    builder: (_) => EmailCodeDialog(email: address, purpose: EmailCodePurpose.resetPassword),
  );
  if (outcome == null || !context.mounted) return;
  await finishSignIn(context, ref, outcome, signedInMessage: context.l10n.passwordChanged);
}

/// A password field with its rule as a hint.
Widget _passwordField(BuildContext context, TextEditingController c, String label,
        {Key? key, String? error, String? helper, ValueChanged<String>? onSubmitted}) =>
    TextField(
      key: key,
      controller: c,
      obscureText: true,
      autofillHints: const [AutofillHints.newPassword],
      decoration: InputDecoration(labelText: label, helperText: helper, errorText: error),
      onSubmitted: onSubmitted,
    );

/// The name, email and password of a new account. Pops a [NewAccount] once
/// the provider accepted it.
class RegisterDialog extends ConsumerStatefulWidget {
  const RegisterDialog({super.key});
  @override
  ConsumerState<RegisterDialog> createState() => _RegisterDialogState();
}

class _RegisterDialogState extends ConsumerState<RegisterDialog> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  String? _emailError, _passwordError, _confirmError, _error;
  bool _busy = false;

  @override
  void dispose() {
    for (final c in [_name, _email, _password, _confirm]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    final l = context.l10n;
    final email = _email.text.trim();
    setState(() {
      _error = null;
      _emailError = isPlausibleEmail(email) ? null : l.enterValidEmail;
      _passwordError =
          _password.text.length < minPasswordLength ? l.passwordTooShort(minPasswordLength) : null;
      _confirmError = _confirm.text == _password.text ? null : l.passwordsDiffer;
    });
    if (_emailError != null || _passwordError != null || _confirmError != null) return;
    setState(() => _busy = true);
    final outcome = await ref
        .read(accountServiceProvider)
        .register(email: email, password: _password.text, displayName: _name.text);
    if (!mounted) return;
    switch (outcome) {
      case CodeSent(:final email):
        Navigator.pop<NewAccount>(context, (email: email, password: _password.text, needsCode: true));
      case NoCodeNeeded():
        Navigator.pop<NewAccount>(context, (email: email, password: _password.text, needsCode: false));
      case CodeNotSent(:final message, :final kind):
        setState(() {
          _busy = false;
          _error = authMessage(context, kind, message);
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(l.createAccount),
      content: SingleChildScrollView(
        child: AutofillGroup(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                key: const Key('register-name'),
                controller: _name,
                textCapitalization: TextCapitalization.words,
                autofillHints: const [AutofillHints.name],
                decoration: InputDecoration(labelText: l.yourName),
              ),
              TextField(
                key: const Key('register-email'),
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                autofillHints: const [AutofillHints.email],
                decoration: InputDecoration(labelText: l.email, errorText: _emailError),
              ),
              _passwordField(context, _password, l.password,
                  key: const Key('register-password'),
                  error: _passwordError,
                  helper: l.passwordHint(minPasswordLength)),
              _passwordField(context, _confirm, l.confirmPassword,
                  key: const Key('register-confirm'), error: _confirmError, onSubmitted: (_) => _submit()),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(_error!, key: const Key('register-error'),
                    style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ],
              if (_busy) ...[const SizedBox(height: 12), const LinearProgressIndicator()],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: _busy ? null : () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(
            key: const Key('register-submit'),
            onPressed: _busy ? null : _submit,
            child: Text(l.createAccountButton)),
      ],
    );
  }
}

/// The account's email, to send a code for a new password. Pops the email
/// once the code is on its way.
class ForgotPasswordDialog extends ConsumerStatefulWidget {
  const ForgotPasswordDialog({super.key, this.initialEmail});
  final String? initialEmail;
  @override
  ConsumerState<ForgotPasswordDialog> createState() => _ForgotPasswordDialogState();
}

class _ForgotPasswordDialogState extends ConsumerState<ForgotPasswordDialog> {
  late final _email = TextEditingController(text: widget.initialEmail ?? '');
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final email = _email.text.trim();
    if (!isPlausibleEmail(email)) {
      setState(() => _error = context.l10n.enterValidEmail);
      return;
    }
    setState(() {
      _error = null;
      _busy = true;
    });
    final outcome =
        await ref.read(accountServiceProvider).sendEmailCode(email, EmailCodePurpose.resetPassword);
    if (!mounted) return;
    switch (outcome) {
      case CodeSent(:final email):
        Navigator.pop(context, email);
      case NoCodeNeeded():
        Navigator.pop(context, email);
      case CodeNotSent(:final message, :final kind):
        setState(() {
          _busy = false;
          _error = authMessage(context, kind, message);
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(l.resetPasswordTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.resetPasswordIntro),
            TextField(
              key: const Key('forgot-email'),
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              decoration: InputDecoration(labelText: l.email, errorText: _error),
              onSubmitted: (_) => _submit(),
            ),
            if (_busy) ...[const SizedBox(height: 12), const LinearProgressIndicator()],
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: _busy ? null : () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(
            key: const Key('forgot-submit'), onPressed: _busy ? null : _submit, child: Text(l.sendCode)),
      ],
    );
  }
}

/// The emailed code (and, to reset, the new password). Signs in itself and
/// pops the outcome once signed in or a move-or-new choice is needed; a
/// failure stays here to try again.
class EmailCodeDialog extends ConsumerStatefulWidget {
  const EmailCodeDialog({super.key, required this.email, required this.purpose});
  final String email;
  final EmailCodePurpose purpose;
  @override
  ConsumerState<EmailCodeDialog> createState() => _EmailCodeDialogState();
}

class _EmailCodeDialogState extends ConsumerState<EmailCodeDialog> {
  final _code = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  String? _codeError, _passwordError, _confirmError, _error, _note;
  bool _busy = false;

  bool get _reset => widget.purpose == EmailCodePurpose.resetPassword;

  @override
  void dispose() {
    for (final c in [_code, _password, _confirm]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    final l = context.l10n;
    final code = _code.text.trim();
    setState(() {
      _error = null;
      _note = null;
      _codeError = RegExp(r'^\d{6}$').hasMatch(code) ? null : l.enterSixDigits;
      _passwordError = _reset && _password.text.length < minPasswordLength
          ? l.passwordTooShort(minPasswordLength)
          : null;
      _confirmError = _reset && _confirm.text != _password.text ? l.passwordsDiffer : null;
    });
    if (_codeError != null || _passwordError != null || _confirmError != null) return;
    setState(() => _busy = true);
    final request = _reset
        ? PasswordResetSignIn(widget.email, code, _password.text)
        : EmailCodeSignIn(widget.email, code);
    final outcome = await ref.read(accountServiceProvider).signIn(request);
    if (!mounted) return;
    if (outcome case SignInFailed(:final message, :final kind)) {
      setState(() {
        _busy = false;
        _error = authMessage(context, kind, message);
      });
      return;
    }
    Navigator.pop(context, outcome);
  }

  Future<void> _resend() async {
    setState(() {
      _busy = true;
      _error = null;
      _note = null;
    });
    final outcome = await ref.read(accountServiceProvider).sendEmailCode(widget.email, widget.purpose);
    if (!mounted) return;
    setState(() {
      _busy = false;
      switch (outcome) {
        case CodeSent() || NoCodeNeeded():
          _note = context.l10n.newCodeSent;
        case CodeNotSent(:final message, :final kind):
          _error = authMessage(context, kind, message);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return AlertDialog(
      title: Text(_reset ? l.resetPasswordTitle : l.emailCodeTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(_reset ? l.codeSentReset(widget.email) : l.codeSentConfirm(widget.email)),
            const SizedBox(height: 4),
            Text(l.checkSpam, style: Theme.of(context).textTheme.bodySmall),
            TextField(
              key: const Key('email-code'),
              controller: _code,
              autofocus: true,
              keyboardType: TextInputType.number,
              autofillHints: const [AutofillHints.oneTimeCode],
              inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(6)],
              decoration: InputDecoration(labelText: l.emailCode, errorText: _codeError),
              onSubmitted: _reset ? null : (_) => _submit(),
            ),
            if (_reset) ...[
              _passwordField(context, _password, l.newPassword,
                  key: const Key('reset-password'),
                  error: _passwordError,
                  helper: l.passwordHint(minPasswordLength)),
              _passwordField(context, _confirm, l.confirmPassword,
                  key: const Key('reset-confirm'), error: _confirmError, onSubmitted: (_) => _submit()),
            ],
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                  key: const Key('email-code-resend'),
                  onPressed: _busy ? null : _resend,
                  child: Text(l.sendNewCode)),
            ),
            if (_note != null) Text(_note!, key: const Key('email-code-note')),
            if (_error != null)
              Text(_error!, key: const Key('email-code-error'), style: TextStyle(color: scheme.error)),
            if (_busy) ...[const SizedBox(height: 12), const LinearProgressIndicator()],
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: _busy ? null : () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(
          key: const Key('email-code-submit'),
          onPressed: _busy ? null : _submit,
          child: Text(_reset ? l.savePasswordAndSignIn : l.confirmAndSignIn),
        ),
      ],
    );
  }
}
