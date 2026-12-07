// AUTH1 (ADR-0111): our provider names and Supabase's.
import 'dart:io';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:infrastructure/infrastructure.dart' show maxAvatarBytes;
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

  // AUTH3 (ADR-0113)
  group('account identity', () {
    test('the name, email and https picture from the provider metadata', () {
      final g = identityOf({'full_name': ' An Nguyen ', 'name': 'An', 'avatar_url': 'https://lh3.example.com/a.png'},
          'an@example.com');
      expect((g.name, g.email, g.avatar), ('An Nguyen', 'an@example.com', Uri.parse('https://lh3.example.com/a.png')));
      // fallbacks: name, then the GitHub login, then preferred_username; picture
      expect(identityOf({'name': 'An'}, null).name, 'An');
      expect(identityOf({'user_name': 'dienvu'}, null).name, 'dienvu');
      expect(identityOf({'preferred_username': 'an@live.com'}, null).name, 'an@live.com');
      expect(identityOf({'picture': 'https://x.example/p.jpg'}, null).avatar, Uri.parse('https://x.example/p.jpg'));
      // the user's email first, the metadata's otherwise
      expect(identityOf({'email': 'meta@x.co'}, 'user@x.co').email, 'user@x.co');
      expect(identityOf({'email': 'meta@x.co'}, ' ').email, 'meta@x.co');
    });

    test('nothing usable is nothing; only https pictures', () {
      final none = identityOf(null, null);
      expect((none.name, none.email, none.avatar), (null, null, null));
      final blank = identityOf({'full_name': '  ', 'name': 3, 'avatar_url': 'http://x.example/p.png'}, null);
      expect((blank.name, blank.avatar), (null, null));
      expect(identityOf({'avatar_url': 'javascript:alert(1)'}, null).avatar, isNull);
      expect(identityOf({'avatar_url': 'https:///nohost'}, null).avatar, isNull);
    });

    group('fetching a picture', () {
      late HttpServer server;
      late Uri base;
      setUp(() async {
        server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
        base = Uri.parse('http://127.0.0.1:${server.port}');
        server.listen((req) async {
          final res = req.response;
          switch (req.uri.path) {
            case '/ok.png':
              res.headers.contentType = ContentType('image', 'png');
              res.add([0x89, 0x50, 0x4E, 0x47]);
            case '/page':
              res.headers.contentType = ContentType.html;
              res.write('<html></html>');
            case '/big':
              res.headers.contentType = ContentType('image', 'jpeg');
              res.contentLength = maxAvatarBytes + 1;
              res.add(List.filled(maxAvatarBytes + 1, 0xFF));
            case '/chunked':
              res.headers.contentType = ContentType('image', 'jpeg');
              for (var i = 0; i < 5; i++) {
                res.add(List.filled(maxAvatarBytes ~/ 4, 0xFF));
              }
            default:
              res.statusCode = 404;
          }
          await res.close();
        });
      });
      tearDown(() => server.close(force: true));

      Future<Uint8List?> get(String path) => fetchAvatarOverHttps(base.resolve(path), allowPlainHttp: true);

      test('an image comes back', () async {
        expect(await get('/ok.png'), [0x89, 0x50, 0x4E, 0x47]);
      });
      test('not an image, not found, too large (declared or streamed): null', () async {
        expect(await get('/page'), isNull);
        expect(await get('/missing'), isNull);
        expect(await get('/big'), isNull);
        expect(await get('/chunked'), isNull);
      });
      test('plain http is refused outside tests; nothing listening is null', () async {
        expect(await fetchAvatarOverHttps(base.resolve('/ok.png')), isNull);
        expect(await fetchAvatarOverHttps(Uri.parse('https://127.0.0.1:1/x.png')), isNull);
      });
    });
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
