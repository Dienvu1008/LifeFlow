// UX5 (ADR-0116): a short map link (maps.app.goo.gl, goo.gl/maps) hides its
// coordinates behind redirects. When the person asks ("Read this short
// link"), the app follows the redirects, without reading any page, to the
// full map link, from which the coordinates are read. Nothing else is sent.
import 'dart:async';
import 'dart:io';

import 'package:application/application.dart' show isShortMapLink;

/// Hosts a short link may redirect through on its way to the map.
const _mapHosts = {'maps.app.goo.gl', 'goo.gl', 'maps.google.com', 'www.google.com', 'google.com', 'consent.google.com'};

/// The full map link [short] stands for, or null (not a short map link,
/// offline, refused, too many redirects, or one to another site).
Future<Uri?> resolveShortMapLink(Uri short, {HttpClient? client, int maxHops = 5}) async {
  if (!isShortMapLink(short.toString())) return null;
  final http = client ?? HttpClient();
  http.connectionTimeout = const Duration(seconds: 10);
  try {
    var at = short;
    for (var hop = 0; hop < maxHops; hop++) {
      final req = await http.getUrl(at).timeout(const Duration(seconds: 10));
      req.followRedirects = false;
      final res = await req.close().timeout(const Duration(seconds: 10));
      final location = res.headers.value(HttpHeaders.locationHeader);
      await res.drain<void>().catchError((_) {}); // never read the page
      if (!res.isRedirect || location == null) return hop == 0 ? null : at;
      final next = at.resolve(location);
      if (next.scheme != 'https' || !_mapHosts.contains(next.host)) return null;
      // A consent page carries the map link as its "continue" address.
      final cont = next.queryParameters['continue'];
      if (next.host == 'consent.google.com' && cont != null) return Uri.tryParse(cont);
      if (next.host != 'maps.app.goo.gl' && next.host != 'goo.gl') return next;
      at = next;
    }
    return null;
  } catch (_) {
    return null;
  } finally {
    if (client == null) http.close(force: true);
  }
}
