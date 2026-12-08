// UX5 (ADR-0116): where a task or an event happens, and its web links. Pure
// Dart (foundation types only, FF-ARCH-04): the UI and the store use the same
// rules.
import 'dart:convert';

const maxPlaceNameLength = 200;
const maxPlaceDetailLength = 500;
const maxLinks = 20;
const maxLinkLength = 2048;
const maxLinkTitleLength = 200;

/// A place: a name ("Building A"), its details ("gate B, floor 10, room
/// 1016"), and optionally its coordinates (WGS 84 degrees, 6 decimals).
class PlaceInput {
  const PlaceInput({this.name, this.detail, this.latitude, this.longitude});
  final String? name;
  final String? detail;
  final double? latitude;
  final double? longitude;

  bool get hasCoordinates => latitude != null && longitude != null;
  bool get isEmpty => _blank(name) && _blank(detail) && !hasCoordinates;

  /// Trimmed, blank text as none, coordinates rounded; null when empty.
  PlaceInput? normalized() {
    final p = PlaceInput(
      name: _clean(name),
      detail: _clean(detail, multiline: true),
      latitude: latitude == null || longitude == null ? null : _round(latitude!),
      longitude: latitude == null || longitude == null ? null : _round(longitude!),
    );
    return p.isEmpty ? null : p;
  }

  /// Why it cannot be stored, or null.
  String? get problem {
    if ((name?.length ?? 0) > maxPlaceNameLength) return 'the place name is too long';
    if ((detail?.length ?? 0) > maxPlaceDetailLength) return 'the place details are too long';
    if ((latitude == null) != (longitude == null)) return 'both coordinates are needed';
    if (hasCoordinates && !validCoordinates(latitude!, longitude!)) return 'the coordinates are out of range';
    return null;
  }

  Map<String, Object?> toJson() => {
        if (name != null) 'name': name,
        if (detail != null) 'detail': detail,
        if (latitude != null) 'lat': latitude,
        if (longitude != null) 'lng': longitude,
      };

  /// Read leniently (a damaged value is no place, never an error).
  static PlaceInput? fromJson(Object? json) {
    if (json is! Map) return null;
    String? text(String k) => json[k] is String ? json[k] as String : null;
    double? number(String k) => json[k] is num ? (json[k] as num).toDouble() : null;
    final lat = number('lat'), lng = number('lng');
    final ok = lat != null && lng != null && validCoordinates(lat, lng);
    final p = PlaceInput(name: text('name'), detail: text('detail'), latitude: ok ? lat : null, longitude: ok ? lng : null);
    return p.isEmpty ? null : p;
  }

  static String? encode(PlaceInput? p) => p == null || p.isEmpty ? null : jsonEncode(p.toJson());

  static PlaceInput? decode(String? s) {
    if (s == null || s.isEmpty) return null;
    try {
      return fromJson(jsonDecode(s));
    } on FormatException {
      return null;
    }
  }

  /// One line: the name, then the details.
  String get summary => [if (!_blank(name)) name!.trim(), if (!_blank(detail)) detail!.trim()].join(' · ');

  @override
  bool operator ==(Object o) =>
      o is PlaceInput && o.name == name && o.detail == detail && o.latitude == latitude && o.longitude == longitude;
  @override
  int get hashCode => Object.hash(name, detail, latitude, longitude);
  @override
  String toString() => 'PlaceInput(${toJson()})';
}

/// A web link, with an optional title shown instead of the address.
class LinkInput {
  const LinkInput(this.url, {this.title});
  final String url;
  final String? title;

  String get shown => _blank(title) ? url : title!.trim();

  Map<String, Object?> toJson() => {'url': url, if (title != null) 'title': title};

  @override
  bool operator ==(Object o) => o is LinkInput && o.url == url && o.title == title;
  @override
  int get hashCode => Object.hash(url, title);
  @override
  String toString() => 'LinkInput($url)';

  static String? encodeAll(List<LinkInput> links) => links.isEmpty ? null : jsonEncode([for (final l in links) l.toJson()]);

  /// Read leniently: entries that are not a valid http(s) link are dropped.
  static List<LinkInput> decodeAll(String? s) {
    if (s == null || s.isEmpty) return const [];
    try {
      final raw = jsonDecode(s);
      if (raw is! List) return const [];
      return [
        for (final e in raw)
          if (e is Map && e['url'] is String && normalizeLink(e['url'] as String) == e['url'])
            LinkInput(e['url'] as String, title: e['title'] is String ? e['title'] as String : null),
      ];
    } on FormatException {
      return const [];
    }
  }

  /// Why the list cannot be stored, or null.
  static String? problemOf(List<LinkInput> links) {
    if (links.length > maxLinks) return 'too many links';
    for (final l in links) {
      if (normalizeLink(l.url) != l.url) return 'not a web link: ${l.url}';
      if ((l.title?.length ?? 0) > maxLinkTitleLength) return 'a link title is too long';
    }
    return null;
  }
}

/// A typed web address as stored: http or https only (no javascript:, file:,
/// ...), a host, at most [maxLinkLength]; "example.com/x" becomes
/// "https://example.com/x". Null when it is not a web link.
String? normalizeLink(String typed) {
  var t = typed.trim();
  if (t.isEmpty || t.length > maxLinkLength || t.contains(RegExp(r'\s'))) return null;
  if (!t.contains('://')) {
    // Only a bare host ("example.com", "example.com:8080/x"): never
    // "mailto:…" or "javascript:…".
    if (!RegExp(r'^[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)+(:\d+)?([/?#].*)?$').hasMatch(t)) return null;
    t = 'https://$t';
  }
  final u = Uri.tryParse(t);
  if (u == null || (u.scheme != 'https' && u.scheme != 'http') || u.host.isEmpty || !u.host.contains('.') && u.host != 'localhost') {
    return null;
  }
  if (u.userInfo.isNotEmpty) return null; // "https://bank.com@evil.example" hides the real host
  final s = u.toString();
  return s.length > maxLinkLength ? null : s;
}

bool validCoordinates(double lat, double lng) =>
    lat.isFinite && lng.isFinite && lat >= -90 && lat <= 90 && lng >= -180 && lng <= 180;

/// Coordinates in typed or pasted text: "21.0285, 105.8542", "21.0285 N
/// 105.8542 E", a geo: link, or a map link (Google Maps, Apple Maps,
/// OpenStreetMap). A Google place link's pin (!3d…!4d…) comes before the
/// view's centre (@…). Null when none is found.
({double lat, double lng})? parseCoordinates(String text) {
  final t = text.trim();
  if (t.isEmpty) return null;
  ({double lat, double lng})? of(String a, String b) {
    final lat = double.tryParse(a), lng = double.tryParse(b);
    if (lat == null || lng == null || !validCoordinates(lat, lng)) return null;
    return (lat: _round(lat), lng: _round(lng));
  }

  const n = r'(-?\d{1,3}(?:\.\d+)?)';
  // A plain pair, optionally with degrees and hemispheres.
  final plain = RegExp('^$n\\s*°?\\s*([NSns])?\\s*[,; ]\\s*$n\\s*°?\\s*([EWew])?\$').firstMatch(t);
  if (plain != null) {
    var lat = plain[1]!, lng = plain[3]!;
    if ((plain[2] ?? '').toUpperCase() == 'S' && !lat.startsWith('-')) lat = '-$lat';
    if ((plain[4] ?? '').toUpperCase() == 'W' && !lng.startsWith('-')) lng = '-$lng';
    return of(lat, lng);
  }
  final decoded = Uri.decodeFull(t.replaceAll('+', ' '));
  for (final p in [
    RegExp('!3d$n!4d$n'),
    RegExp('^geo:$n,$n', caseSensitive: false),
    RegExp('[?&](?:q|query|ll|sll|center|destination|daddr)=(?:loc:)?$n\\s*,\\s*$n'),
    RegExp('[?&]mlat=$n&mlon=$n'),
    RegExp('#map=\\d+(?:\\.\\d+)?/$n/$n'),
    RegExp('@$n,$n'),
  ]) {
    final m = p.firstMatch(decoded);
    if (m != null) {
      final c = of(m[1]!, m[2]!);
      if (c != null) return c;
    }
  }
  return null;
}

/// A short map link (Google's maps.app.goo.gl, goo.gl/maps) hides its
/// coordinates until it is opened; it can be followed on request.
bool isShortMapLink(String text) {
  final u = Uri.tryParse(text.trim());
  if (u == null || u.scheme != 'https') return false;
  return u.host == 'maps.app.goo.gl' || (u.host == 'goo.gl' && u.path.startsWith('/maps'));
}

/// The address that shows [place] on a map: its coordinates, else its name
/// searched. Opens the map app on a phone, the browser on a computer.
Uri? mapUrlOf(PlaceInput place) {
  final String query;
  if (place.hasCoordinates) {
    query = '${place.latitude},${place.longitude}';
  } else if (!_blank(place.name)) {
    query = place.name!.trim();
  } else {
    return null;
  }
  return Uri.https('www.google.com', '/maps/search/', {'api': '1', 'query': query});
}

/// "21.028500, 105.854200" as typed back.
String formatCoordinates(double lat, double lng) => '${_trim(lat)}, ${_trim(lng)}';

String _trim(double v) {
  var s = v.toStringAsFixed(6);
  s = s.replaceFirst(RegExp(r'0+$'), '');
  return s.endsWith('.') ? s.substring(0, s.length - 1) : s;
}

bool _blank(String? s) => s == null || s.trim().isEmpty;

String? _clean(String? s, {bool multiline = false}) {
  if (s == null) return null;
  final t = multiline ? s.trim() : s.replaceAll(RegExp(r'\s+'), ' ').trim();
  return t.isEmpty ? null : t;
}

double _round(double v) => (v * 1e6).roundToDouble() / 1e6;
