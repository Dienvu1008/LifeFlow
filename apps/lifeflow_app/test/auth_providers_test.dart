// AUTH1 (ADR-0111): our provider names and Supabase's.
import 'package:application/application.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lifeflow_app/auth/supabase_auth_gateway.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  test('every offered provider maps to Supabase; Microsoft is azure and asks for email', () {
    expect(oauthProviders, ['google', 'microsoft', 'github', 'discord', 'facebook']);
    expect(oauthTargetOf('google'), (provider: OAuthProvider.google, scopes: null));
    expect(oauthTargetOf('microsoft'), (provider: OAuthProvider.azure, scopes: 'email'));
    expect(oauthTargetOf('github'), (provider: OAuthProvider.github, scopes: null));
    expect(oauthTargetOf('discord'), (provider: OAuthProvider.discord, scopes: null));
    expect(oauthTargetOf('facebook'), (provider: OAuthProvider.facebook, scopes: null));
    expect(oauthTargetOf('apple'), isNull);
    expect(oauthTargetOf('email'), isNull);
  });

  // AUTH2 (ADR-0112)
  test('Supabase error codes become failure kinds; a bare 400 is wrong credentials only for a password', () {
    AuthFailureKind kind(String? code, {String? status, bool password = false}) =>
        authFailureOf(code: code, statusCode: status, message: 'm', passwordSignIn: password).kind;
    expect(kind('invalid_credentials'), AuthFailureKind.invalidCredentials);
    expect(kind('email_not_confirmed'), AuthFailureKind.invalidCredentials);
    expect(kind('otp_expired'), AuthFailureKind.wrongCode);
    expect(kind('over_email_send_rate_limit'), AuthFailureKind.tooManyRequests);
    expect(kind('over_request_rate_limit'), AuthFailureKind.tooManyRequests);
    expect(kind(null, status: '429'), AuthFailureKind.tooManyRequests);
    expect(kind('weak_password'), AuthFailureKind.weakPassword);
    expect(kind('same_password'), AuthFailureKind.weakPassword);
    expect(kind('user_already_exists'), AuthFailureKind.accountExists);
    expect(kind('email_exists'), AuthFailureKind.accountExists);
    expect(kind('email_address_invalid'), AuthFailureKind.invalidEmail);
    expect(kind(null, status: '400', password: true), AuthFailureKind.invalidCredentials);
    expect(kind(null, status: '400'), AuthFailureKind.other);
    expect(kind('something_new', status: '500'), AuthFailureKind.other);
    // the provider's own words where the app has none
    expect(authFailureOf(code: 'weak_password', message: 'Password should contain a digit').message,
        'Password should contain a digit');
    expect(authFailureOf(code: 'x', message: 'From the server').message, 'From the server');
  });

  test('Supabase provider names come back as ours; anything else is email', () {
    expect(accountProviderOf('azure'), 'microsoft');
    for (final p in ['google', 'github', 'discord', 'facebook']) {
      expect(accountProviderOf(p), p);
    }
    expect(accountProviderOf('email'), 'email');
    expect(accountProviderOf('phone'), 'email');
    expect(accountProviderOf('apple'), 'email');
    expect(accountProviderOf(null), 'email');
    // every name we produce is one the store can persist
    for (final p in [...oauthProviders, 'email']) {
      expect(accountProviderOf(oauthTargetOf(p)?.provider.name ?? p), p);
    }
  });
}
