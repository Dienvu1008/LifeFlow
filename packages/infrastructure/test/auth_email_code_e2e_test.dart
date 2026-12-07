// AUTH2 (ADR-0112): the emailed 6-digit code, end to end on a local Supabase
// with the project's email templates (supabase/templates) and its mail
// catcher (Mailpit): the reset email carries the code; a wrong code is
// refused with otp_expired (the app's "wrong code"); the right one signs in
// and the new password replaces the old. The app's gateway makes the same
// calls through the SDK (verifyOTP, updateUser, resetPasswordForEmail).
// Runs only with LIFEFLOW_TEST_SUPABASE_URL and LIFEFLOW_TEST_SUPABASE_ANON_KEY
// (CI job supabase-db); LIFEFLOW_TEST_MAILPIT_URL defaults to the local port.
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:test/test.dart';
import 'package:uuid/uuid.dart';

void main() {
  final url = Platform.environment['LIFEFLOW_TEST_SUPABASE_URL'];
  final anon = Platform.environment['LIFEFLOW_TEST_SUPABASE_ANON_KEY'];
  if (url == null || anon == null) {
    test('email codes on local Supabase', () {},
        skip: 'set LIFEFLOW_TEST_SUPABASE_URL and LIFEFLOW_TEST_SUPABASE_ANON_KEY');
    return;
  }
  final mail = Platform.environment['LIFEFLOW_TEST_MAILPIT_URL'] ?? 'http://127.0.0.1:55324';
  final client = http.Client();
  tearDownAll(client.close);
  final headers = {'apikey': anon, 'Content-Type': 'application/json'};

  Future<http.Response> post(String path, Map<String, Object?> body, {String? token}) => client.post(
        Uri.parse('$url/auth/v1/$path'),
        headers: {...headers, if (token != null) 'Authorization': 'Bearer $token'},
        body: jsonEncode(body),
      );

  /// The newest email to [to] whose subject contains [subject], from Mailpit.
  Future<({String subject, String html})> mailTo(String to, String subject) async {
    for (var i = 0; i < 40; i++) {
      final res = await client.get(Uri.parse('$mail/api/v1/search?query=${Uri.encodeQueryComponent('to:"$to"')}'));
      if (res.statusCode == 200) {
        final list = ((jsonDecode(res.body) as Map)['messages'] as List?) ?? const [];
        for (final m in list.cast<Map>()) {
          if ((m['Subject'] as String).contains(subject)) {
            final full = await client.get(Uri.parse('$mail/api/v1/message/${m['ID']}'));
            final body = jsonDecode(full.body) as Map;
            return (subject: m['Subject'] as String, html: body['HTML'] as String? ?? '');
          }
        }
      }
      await Future<void>.delayed(const Duration(milliseconds: 250));
    }
    throw StateError('no email to $to with "$subject" in $mail');
  }

  String codeIn(String html) {
    final m = RegExp(r'<span id="code">\s*(\d{6})\s*</span>').firstMatch(html);
    if (m == null) throw StateError('no 6-digit code in the email: $html');
    return m.group(1)!;
  }

  test('reset a password with the emailed code', () async {
    final email = 'e2e-auth-${const Uuid().v4()}@example.test';
    const oldPassword = 'correct horse battery staple';
    const newPassword = 'a brand new password 42';
    final signup = await post('signup', {'email': email, 'password': oldPassword});
    expect(signup.statusCode, 200, reason: signup.body);

    final recover = await post('recover', {'email': email});
    expect(recover.statusCode, 200, reason: recover.body);
    final letter = await mailTo(email, 'LifeFlow');
    expect(letter.subject, contains('LifeFlow'), reason: 'the project template');
    expect(letter.html, contains('Mã ở trên'), reason: 'the Vietnamese part');
    final code = codeIn(letter.html);

    final wrong = await post('verify', {'type': 'recovery', 'email': email, 'token': code == '000000' ? '111111' : '000000'});
    expect(wrong.statusCode, anyOf(400, 401, 403), reason: wrong.body);
    expect((jsonDecode(wrong.body) as Map)['error_code'], 'otp_expired');

    final verified = await post('verify', {'type': 'recovery', 'email': email, 'token': code});
    expect(verified.statusCode, 200, reason: verified.body);
    final token = (jsonDecode(verified.body) as Map)['access_token'] as String;

    final changed = await client.put(Uri.parse('$url/auth/v1/user'),
        headers: {...headers, 'Authorization': 'Bearer $token'}, body: jsonEncode({'password': newPassword}));
    expect(changed.statusCode, 200, reason: changed.body);

    final withNew = await post('token?grant_type=password', {'email': email, 'password': newPassword});
    expect(withNew.statusCode, 200, reason: withNew.body);
    final withOld = await post('token?grant_type=password', {'email': email, 'password': oldPassword});
    expect(withOld.statusCode, 400);
    expect((jsonDecode(withOld.body) as Map)['error_code'], 'invalid_credentials');

    // a used code does not work twice
    final again = await post('verify', {'type': 'recovery', 'email': email, 'token': code});
    expect((jsonDecode(again.body) as Map)['error_code'], 'otp_expired');
  });

  test('a reset for an unknown email answers the same and sends nothing', () async {
    final email = 'e2e-nobody-${const Uuid().v4()}@example.test';
    final recover = await post('recover', {'email': email});
    expect(recover.statusCode, 200, reason: recover.body);
    await Future<void>.delayed(const Duration(seconds: 2));
    final res = await client.get(Uri.parse('$mail/api/v1/search?query=${Uri.encodeQueryComponent('to:"$email"')}'));
    expect(((jsonDecode(res.body) as Map)['messages'] as List?) ?? const [], isEmpty);
  });
}
