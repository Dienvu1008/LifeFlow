// UX5 (ADR-0116): a command's place and links, checked before they are
// stored (the store's side of application/places.dart).
import 'package:application/application.dart';

/// The longest stored place and links a restored or pulled row may carry
/// (well above what the rules let a command write).
const maxStoredPlaceLength = 4000;
const maxStoredLinksLength = maxLinks * (maxLinkLength + maxLinkTitleLength + 40);

/// The payload's place as stored (JSON text), or null for none. Rejects a
/// value that is not a place, text that is too long, or coordinates out of
/// range.
String? placeOfPayload(Map<String, Object?> payload) {
  final raw = payload['place'];
  if (raw == null) return null;
  if (raw is! Map) throw DomainRejection('bad place');
  for (final k in raw.keys) {
    if (!const {'name', 'detail', 'lat', 'lng'}.contains(k)) throw DomainRejection('bad place');
  }
  for (final k in const ['name', 'detail']) {
    if (raw[k] != null && raw[k] is! String) throw DomainRejection('bad place');
  }
  for (final k in const ['lat', 'lng']) {
    if (raw[k] != null && raw[k] is! num) throw DomainRejection('bad place');
  }
  final p = PlaceInput(
    name: raw['name'] as String?,
    detail: raw['detail'] as String?,
    latitude: (raw['lat'] as num?)?.toDouble(),
    longitude: (raw['lng'] as num?)?.toDouble(),
  );
  final problem = p.problem;
  if (problem != null) throw DomainRejection(problem);
  return PlaceInput.encode(p.normalized());
}

/// The payload's links as stored (JSON text), or null for none.
String? linksOfPayload(Map<String, Object?> payload) {
  final raw = payload['links'];
  if (raw == null) return null;
  if (raw is! List) throw DomainRejection('bad links');
  final links = <LinkInput>[];
  for (final e in raw) {
    if (e is! Map || e['url'] is! String || (e['title'] != null && e['title'] is! String)) {
      throw DomainRejection('bad links');
    }
    final title = (e['title'] as String?)?.trim();
    links.add(LinkInput(e['url'] as String, title: title == null || title.isEmpty ? null : title));
  }
  final problem = LinkInput.problemOf(links);
  if (problem != null) throw DomainRejection(problem);
  return LinkInput.encodeAll(links);
}
