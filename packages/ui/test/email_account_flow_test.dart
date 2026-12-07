// AUTH2 (ADR-0112): a new email account and a forgotten password, through the
// dialogs, each confirmed with the emailed 6-digit code.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_world.dart';

FakeWorld world() => FakeWorld(
      tasks: {'A': []},
      profiles: [profile('A', 'Guest')],
      activeId: 'A',
    );

Future<void> openSignIn(WidgetTester tester, FakeWorld w) async {
  tester.view.physicalSize = const Size(1000, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const Key('rail-profile')));
  await tester.pumpAndSettle();
  await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
  await tester.pumpAndSettle();
}

Future<void> enter(WidgetTester tester, String key, String text) async {
  await tester.enterText(find.byKey(Key(key)), text);
  await tester.pump();
}

Future<void> tapKey(WidgetTester tester, String key) async {
  await tester.ensureVisible(find.byKey(Key(key)));
  await tester.tap(find.byKey(Key(key)));
  await tester.pumpAndSettle();
}

Future<void> fillRegister(WidgetTester tester,
    {String name = 'An Nguyen', String email = 'an@example.com', String password = 'a long password', String? confirm}) async {
  await tapKey(tester, 'create-account');
  await enter(tester, 'register-name', name);
  await enter(tester, 'register-email', email);
  await enter(tester, 'register-password', password);
  await enter(tester, 'register-confirm', confirm ?? password);
  await tapKey(tester, 'register-submit');
}

void main() {
  testWidgets('the sign-in dialog offers to create an account and to reset a password', (tester) async {
    await openSignIn(tester, world());
    expect(find.text('Create an account'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
  });

  testWidgets('create an account: the code, a wrong one, then signed in', (tester) async {
    final w = world();
    await openSignIn(tester, w);
    await fillRegister(tester);
    expect(w.calls, ['register:an@example.com:An Nguyen:15']);
    expect(find.text('Enter the code'), findsOneWidget);
    expect(find.textContaining('an@example.com'), findsOneWidget);

    await enter(tester, 'email-code', '000000');
    await tapKey(tester, 'email-code-submit');
    expect(find.byKey(const Key('email-code-error')), findsOneWidget);
    expect(find.text('The code is wrong or has expired. Send a new one.'), findsOneWidget);
    expect(find.text('Enter the code'), findsOneWidget, reason: 'the dialog stays');

    await enter(tester, 'email-code', '123456');
    await tapKey(tester, 'email-code-submit');
    expect(find.text('Enter the code'), findsNothing);
    expect(find.text('Account created. You are signed in.'), findsOneWidget);
    expect(find.text('Signed in with email.'), findsOneWidget);
    expect(w.calls.skip(1), ['signIn:code:000000', 'signIn:code:123456']);
  });

  testWidgets('the code field takes six digits only', (tester) async {
    final w = world();
    await openSignIn(tester, w);
    await fillRegister(tester);
    await enter(tester, 'email-code', '12a3456789');
    expect(tester.widget<TextField>(find.byKey(const Key('email-code'))).controller!.text, '123456');
    await enter(tester, 'email-code', '123');
    await tapKey(tester, 'email-code-submit');
    expect(find.text('Enter the 6 digits from the email.'), findsOneWidget);
    expect(w.calls, hasLength(1), reason: 'nothing sent for 3 digits');
  });

  testWidgets('a new code can be asked for', (tester) async {
    final w = world();
    await openSignIn(tester, w);
    await fillRegister(tester);
    await tapKey(tester, 'email-code-resend');
    expect(w.calls.last, 'sendCode:confirmAccount:an@example.com');
    expect(find.text('A new code is on its way.'), findsOneWidget);
  });

  testWidgets('register checks the email, the length and the second password first', (tester) async {
    final w = world();
    await openSignIn(tester, w);
    await fillRegister(tester, email: 'an.example.com', password: 'short', confirm: 'other');
    expect(find.text('Enter a valid email address.'), findsOneWidget);
    expect(find.text('Use at least 8 characters.'), findsOneWidget);
    expect(find.text('The two passwords are not the same.'), findsOneWidget);
    expect(w.calls, isEmpty);
    expect(find.text('At least 8 characters'), findsNothing, reason: 'the error replaces the hint');
  });

  testWidgets('a refusal from the provider stays in the dialog, translated', (tester) async {
    final w = world()
      ..codeFailure = const CodeNotSent('exists', kind: AuthFailureKind.accountExists);
    await openSignIn(tester, w);
    await fillRegister(tester);
    expect(find.text('An account with this email already exists. Sign in, or reset its password.'),
        findsOneWidget);
    expect(find.byKey(const Key('register-submit')), findsOneWidget);
  });

  testWidgets('a project that confirms nothing signs in with the new password', (tester) async {
    final w = world()..confirmsEmail = false;
    await openSignIn(tester, w);
    await fillRegister(tester);
    expect(find.text('Enter the code'), findsNothing);
    expect(w.calls, ['register:an@example.com:An Nguyen:15', 'signIn:email']);
    expect(find.text('Account created. You are signed in.'), findsOneWidget);
  });

  testWidgets('forgot password: the email carries over, then the code and a new password', (tester) async {
    final w = world();
    await openSignIn(tester, w);
    await tester.enterText(find.widgetWithText(TextField, 'Email'), 'an@example.com');
    await tapKey(tester, 'forgot-password');
    expect(find.text('Reset your password'), findsOneWidget);
    expect(tester.widget<TextField>(find.byKey(const Key('forgot-email'))).controller!.text, 'an@example.com');
    await tapKey(tester, 'forgot-submit');
    expect(w.calls, ['sendCode:resetPassword:an@example.com']);
    expect(find.textContaining('a 6-digit code to choose a new password'), findsOneWidget);

    await enter(tester, 'email-code', '123456');
    await enter(tester, 'reset-password', 'a new password');
    await enter(tester, 'reset-confirm', 'a new passwork');
    await tapKey(tester, 'email-code-submit');
    expect(find.text('The two passwords are not the same.'), findsOneWidget);
    expect(w.calls, hasLength(1));

    await enter(tester, 'reset-confirm', 'a new password');
    await tapKey(tester, 'email-code-submit');
    expect(w.calls.last, 'signIn:reset:123456:14');
    expect(find.text('Password changed. You are signed in.'), findsOneWidget);
    expect(find.text('Signed in with email.'), findsOneWidget);
  });

  testWidgets('forgot password refuses a bad email before sending', (tester) async {
    final w = world();
    await openSignIn(tester, w);
    await tapKey(tester, 'forgot-password');
    await enter(tester, 'forgot-email', 'nope');
    await tapKey(tester, 'forgot-submit');
    expect(find.text('Enter a valid email address.'), findsOneWidget);
    expect(w.calls, isEmpty);
  });

  testWidgets('cancel at the code leaves the guest as it was', (tester) async {
    final w = world();
    await openSignIn(tester, w);
    await fillRegister(tester);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Using LifeFlow as a guest'), findsOneWidget);
    expect(w.calls, hasLength(1));
  });
}
