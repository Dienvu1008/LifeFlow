// UX5 (ADR-0116): a short map link is followed through redirects to the
// full map link; only https map hosts are followed, no page is read, and
// anything else gives null.
import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:lifeflow_app/maps/short_link.dart';

const full =
    'https://www.google.com/maps/place/Building+D/@21.03,105.85,17z/data=!3d21.0285!4d105.8542';

/// Answers each GET from [hops]: a `Location` value (a redirect) or null
/// (a page).
class _Client implements HttpClient {
  _Client(this.hops);
  final Map<String, String?> hops;
  final asked = <Uri>[];
  final redirectsFollowed = <bool>[];
  var bodiesRead = 0;

  @override
  Duration? connectionTimeout;

  @override
  Future<HttpClientRequest> getUrl(Uri url) async {
    asked.add(url);
    if (!hops.containsKey('$url')) throw const SocketException('offline');
    return _Request(this, hops['$url']);
  }

  @override
  void close({bool force = false}) {}

  @override
  dynamic noSuchMethod(Invocation i) => throw UnimplementedError('${i.memberName}');
}

class _Request implements HttpClientRequest {
  _Request(this.client, this.location);
  final _Client client;
  final String? location;

  @override
  bool followRedirects = true;

  @override
  Future<HttpClientResponse> close() async {
    client.redirectsFollowed.add(followRedirects);
    return _Response(client, location);
  }

  @override
  dynamic noSuchMethod(Invocation i) => throw UnimplementedError('${i.memberName}');
}

class _Response extends Stream<List<int>> implements HttpClientResponse {
  _Response(this.client, this.location);
  final _Client client;
  final String? location;

  @override
  bool get isRedirect => location != null;

  @override
  HttpHeaders get headers => _Headers(location);

  @override
  Future<E> drain<E>([E? futureValue]) async => futureValue as E;

  @override
  StreamSubscription<List<int>> listen(void Function(List<int>)? onData,
      {Function? onError, void Function()? onDone, bool? cancelOnError}) {
    client.bodiesRead++;
    return const Stream<List<int>>.empty().listen(onData, onError: onError, onDone: onDone);
  }

  @override
  dynamic noSuchMethod(Invocation i) => throw UnimplementedError('${i.memberName}');
}

class _Headers implements HttpHeaders {
  _Headers(this.location);
  final String? location;

  @override
  String? value(String name) => name == HttpHeaders.locationHeader ? location : null;

  @override
  dynamic noSuchMethod(Invocation i) => throw UnimplementedError('${i.memberName}');
}

void main() {
  const short = 'https://maps.app.goo.gl/AbCd123';

  test('one redirect to the full map link; redirects are not followed by the client; no page read', () async {
    final c = _Client({short: full});
    expect(await resolveShortMapLink(Uri.parse(short), client: c), Uri.parse(full));
    expect(c.asked, [Uri.parse(short)]);
    expect(c.redirectsFollowed, [false]);
    expect(c.bodiesRead, 0);
  });

  test('a chain through short hosts; a relative redirect', () async {
    final c = _Client({short: 'https://goo.gl/maps/x', 'https://goo.gl/maps/x': '/maps/y', 'https://goo.gl/maps/y': full});
    expect(await resolveShortMapLink(Uri.parse(short), client: c), Uri.parse(full));
    expect(c.asked.length, 3);
  });

  test('a consent page gives its continue address', () async {
    final consent = Uri.https('consent.google.com', '/m', {'continue': full}).toString();
    final c = _Client({short: consent});
    expect(await resolveShortMapLink(Uri.parse(short), client: c), Uri.parse(full));
  });

  test('another site, plain http, or too many hops: null', () async {
    expect(await resolveShortMapLink(Uri.parse(short), client: _Client({short: 'https://evil.example/maps'})), isNull);
    expect(await resolveShortMapLink(Uri.parse(short), client: _Client({short: 'http://www.google.com/maps'})), isNull);
    final loop = _Client({short: short});
    expect(await resolveShortMapLink(Uri.parse(short), client: loop, maxHops: 5), isNull);
    expect(loop.asked.length, 5);
  });

  test('no redirect, offline, or not a short map link: null, and nothing is asked for the last', () async {
    expect(await resolveShortMapLink(Uri.parse(short), client: _Client({short: null})), isNull);
    expect(await resolveShortMapLink(Uri.parse(short), client: _Client({})), isNull);
    final c = _Client({});
    expect(await resolveShortMapLink(Uri.parse('https://example.com/AbCd'), client: c), isNull);
    expect(c.asked, isEmpty);
  });
}
