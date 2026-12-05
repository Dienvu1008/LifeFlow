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
