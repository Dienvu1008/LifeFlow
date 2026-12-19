// S5-4d (ADR-0161): what Storage's answers to a file mean to the sync.
//   402  a Free project over its quota is restricted: no room
//   413  above the bucket's limit (Storage may say it as 400 with the real
//        status in its body): no room
//   507  no room
//   503  out of reach (the file goes at the next sync), not "no room"
//   listFiles reads each file's size; names that are not file ids are left out
import 'dart:convert';
import 'dart:typed_data';
import 'package:application/application.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:test/test.dart';

void main() {
  final id = 'a' * 64;
  HttpRemoteGateway answering(http.Response Function(http.Request r) answer) => HttpRemoteGateway(
      baseUrl: 'https://example.test', anonKey: 'anon', accessToken: () async => 'token', client: MockClient((r) async => answer(r)));

  Future<RemoteFailure> putFails(http.Response res) async {
    try {
      await answering((_) => res).putFile('ws', id, Uint8List.fromList([1, 2, 3]));
    } on RemoteFailure catch (e) {
      return e;
    }
    fail('no failure');
  }

  test('no room: 402, 413 (also as 400 with it in the body), 507', () async {
    for (final res in [
      http.Response('{"message":"exceed_storage_size_quota"}', 402),
      http.Response('', 413),
      http.Response(jsonEncode({'statusCode': '413', 'error': 'Payload too large'}), 400),
      http.Response('', 507),
    ]) {
      expect(await putFails(res), isA<NoRoomForFiles>(), reason: '${res.statusCode} ${res.body}');
    }
  });

  test('out of reach is not "no room"', () async {
    final e = await putFails(http.Response('', 503));
    expect(e, isNot(isA<NoRoomForFiles>()));
    expect(e.kind, RemoteFailureKind.unavailable);
  });

  test('listFiles: each file with its size; other names left out', () async {
    late http.Request asked;
    final g = answering((r) {
      asked = r;
      return http.Response(
          jsonEncode([
            {'name': id, 'metadata': {'size': 70000}},
            {'name': 'b' * 64, 'metadata': {'size': '12'}},
            {'name': '.emptyFolderPlaceholder', 'metadata': {'size': 0}},
          ]),
          200);
    });
    expect(await g.listFiles('ws'), {id: 70000, 'b' * 64: 12});
    expect(asked.url.path, endsWith('/storage/v1/object/list/sync-files'));
    expect((jsonDecode(asked.body) as Map)['prefix'], 'ws');
  });

  test('deleteFiles: the objects of the workspace, by name', () async {
    late http.Request asked;
    final g = answering((r) {
      asked = r;
      return http.Response('[]', 200);
    });
    await g.deleteFiles('ws', [id]);
    expect(asked.method, 'DELETE');
    expect((jsonDecode(asked.body) as Map)['prefixes'], ['ws/$id']);
  });
}
