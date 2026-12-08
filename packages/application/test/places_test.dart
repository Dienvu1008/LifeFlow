// UX5 (ADR-0116): reading map points, the link rules, places and links as
// stored.
import 'package:application/application.dart';
import 'package:foundation/foundation.dart';
import 'package:test/test.dart';

void main() {
  group('map points', () {
    (double, double)? p(String s) {
      final c = parseCoordinates(s);
      return c == null ? null : (c.lat, c.lng);
    }

    test('typed pairs, with degrees and hemispheres', () {
      expect(p('21.0285, 105.8542'), (21.0285, 105.8542));
      expect(p('21.0285 105.8542'), (21.0285, 105.8542));
      expect(p('  -33.8688;151.2093 '), (-33.8688, 151.2093));
      expect(p('21.0285° N, 105.8542° E'), (21.0285, 105.8542));
      expect(p('33.8688 S, 70.6693 W'), (-33.8688, -70.6693));
      expect(p('21.123456789, 105.1'), (21.123457, 105.1), reason: 'six decimals');
    });

    test('map links: a Google place pin before the view, geo:, Apple, OpenStreetMap', () {
      expect(p('https://www.google.com/maps/place/Hoan+Kiem/@21.03,105.85,15z/data=!3m1!4b1!4m6!3m5!1s0x0:0x0!8m2!3d21.0287!4d105.8524'),
          (21.0287, 105.8524));
      expect(p('https://www.google.com/maps/@21.0285,105.8542,17z'), (21.0285, 105.8542));
      expect(p('https://www.google.com/maps/search/?api=1&query=21.0285%2C105.8542'), (21.0285, 105.8542));
      expect(p('https://maps.google.com/?q=21.0285,105.8542'), (21.0285, 105.8542));
      expect(p('geo:21.0285,105.8542?z=17'), (21.0285, 105.8542));
      expect(p('https://maps.apple.com/?ll=21.0285,105.8542&q=Pin'), (21.0285, 105.8542));
      expect(p('https://www.openstreetmap.org/?mlat=21.0285&mlon=105.8542#map=17/21.0285/105.8542'), (21.0285, 105.8542));
      expect(p('https://www.openstreetmap.org/#map=17/21.03/105.85'), (21.03, 105.85));
    });

    test('nothing to read, or out of range', () {
      for (final s in ['', 'Building A', '91, 10', '10, 181', 'https://example.com/', 'https://maps.app.goo.gl/AbCd', '1 2 3']) {
        expect(parseCoordinates(s), isNull, reason: s);
      }
      expect(validCoordinates(90, 180), isTrue);
      expect(validCoordinates(-90.0001, 0), isFalse);
      expect(validCoordinates(double.nan, 0), isFalse);
    });

    test('short map links are recognised, only over https', () {
      expect(isShortMapLink('https://maps.app.goo.gl/AbCd123'), isTrue);
      expect(isShortMapLink('https://goo.gl/maps/AbCd'), isTrue);
      expect(isShortMapLink('http://maps.app.goo.gl/AbCd'), isFalse);
      expect(isShortMapLink('https://goo.gl/other'), isFalse);
      expect(isShortMapLink('https://evil.example/maps.app.goo.gl'), isFalse);
    });

    test('the map address: the point, else the name searched; nothing without either', () {
      expect(mapUrlOf(const PlaceInput(name: 'A', latitude: 21.0285, longitude: 105.8542)).toString(),
          'https://www.google.com/maps/search/?api=1&query=21.0285%2C105.8542');
      expect(mapUrlOf(const PlaceInput(name: 'Toà nhà A')).toString(),
          'https://www.google.com/maps/search/?api=1&query=To%C3%A0+nh%C3%A0+A');
      expect(mapUrlOf(const PlaceInput(detail: 'floor 10')), isNull);
      expect(formatCoordinates(21.0285, 105.85), '21.0285, 105.85');
      expect(formatCoordinates(-1, 2), '-1, 2');
    });
  });

  group('links', () {
    test('web addresses are kept; a bare host gets https', () {
      expect(normalizeLink(' https://example.com/a?b=1 '), 'https://example.com/a?b=1');
      expect(normalizeLink('http://example.com'), 'http://example.com');
      expect(normalizeLink('example.com/x'), 'https://example.com/x');
      expect(normalizeLink('docs.example.org:8443/p'), 'https://docs.example.org:8443/p');
      expect(normalizeLink('http://localhost:3000/x'), 'http://localhost:3000/x');
    });

    test('anything that is not a plain web address is refused', () {
      for (final s in [
        '', 'javascript:alert(1)', 'mailto:a@b.co', 'file:///C:/x', 'ftp://example.com', 'data:text/html,x',
        'https://', 'https://bank.example@evil.example', 'not a link', 'https://exa mple.com', 'example',
        'https://${'a' * maxLinkLength}.com',
        // Only a bare host gets https: a bare name is not taken as one,
        // even "localhost" (which is accepted when typed in full).
        'localhost/x',
      ]) {
        expect(normalizeLink(s), isNull, reason: s);
      }
    });

    test('stored as JSON; damaged entries are dropped when read; the rules', () {
      final links = [const LinkInput('https://a.example', title: 'Syllabus'), const LinkInput('https://b.example')];
      expect(LinkInput.decodeAll(LinkInput.encodeAll(links)), links);
      expect(LinkInput.encodeAll(const []), isNull);
      expect(LinkInput.decodeAll('[{"url":"javascript:x"},{"url":"https://ok.example"},3,{"title":"x"}]'),
          [const LinkInput('https://ok.example')]);
      expect(LinkInput.decodeAll('{oops'), isEmpty);
      expect(LinkInput.decodeAll(null), isEmpty);
      expect(LinkInput.problemOf(links), isNull);
      expect(LinkInput.problemOf([const LinkInput('example.com')]), isNotNull, reason: 'stored links are normalized');
      expect(LinkInput.problemOf(List.filled(maxLinks + 1, const LinkInput('https://a.example'))), isNotNull);
      expect(LinkInput.problemOf([LinkInput('https://a.example', title: 't' * (maxLinkTitleLength + 1))]), isNotNull);
      expect(links.first.shown, 'Syllabus');
      expect(links.last.shown, 'https://b.example');
    });
  });

  group('places', () {
    test('normalized: trimmed, blank as none, rounded; empty is no place', () {
      expect(const PlaceInput(name: '  Building   A ', detail: ' gate B\nfloor 10 ', latitude: 21.12345678, longitude: 105.1).normalized(),
          const PlaceInput(name: 'Building A', detail: 'gate B\nfloor 10', latitude: 21.123457, longitude: 105.1));
      expect(const PlaceInput(name: ' ', detail: '').normalized(), isNull);
      expect(const PlaceInput(latitude: 1).normalized(), isNull, reason: 'half a point is none');
    });

    test('problems: too long, half a point, out of range', () {
      expect(const PlaceInput(name: 'A').problem, isNull);
      expect(PlaceInput(name: 'n' * (maxPlaceNameLength + 1)).problem, isNotNull);
      expect(PlaceInput(detail: 'd' * (maxPlaceDetailLength + 1)).problem, isNotNull);
      expect(const PlaceInput(latitude: 1).problem, isNotNull);
      expect(const PlaceInput(latitude: 100, longitude: 1).problem, isNotNull);
    });

    test('stored as one JSON value; read leniently', () {
      const place = PlaceInput(name: 'Building D', detail: 'room 505', latitude: 21.0, longitude: 105.8);
      expect(PlaceInput.decode(PlaceInput.encode(place)), place);
      expect(PlaceInput.encode(null), isNull);
      expect(PlaceInput.encode(const PlaceInput()), isNull);
      expect(PlaceInput.decode('{"name": 3, "lat": 200, "lng": 1, "detail": "x"}'), const PlaceInput(detail: 'x'));
      expect(PlaceInput.decode('[1]'), isNull);
      expect(PlaceInput.decode('not json'), isNull);
      expect(PlaceInput.decode(''), isNull);
      expect(place.summary, 'Building D · room 505');
      expect(const PlaceInput(detail: 'room 505').summary, 'room 505');
    });

    test('an event\'s place: the place, else its location name', () {
      final at = SchedulePointInput.date(LocalDate(2026, 12, 5));
      expect(EventInput(title: 'x', start: at, location: ' Room 2 ').effectivePlace, const PlaceInput(name: 'Room 2'));
      expect(EventInput(title: 'x', start: at, location: 'Old', place: const PlaceInput(name: 'New')).effectivePlace,
          const PlaceInput(name: 'New'));
      expect(EventInput(title: 'x', start: at).effectivePlace, isNull);
    });
  });
}
