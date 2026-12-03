import 'package:foundation/foundation.dart';
import 'package:test/test.dart';

void main() {
  group('LanguageCode', () {
    test('is the lower-case primary subtag: a region, a script or a case is dropped', () {
      expect(LanguageCode.parse('EN'), LanguageCode.en);
      expect(LanguageCode.parse('en-US'), LanguageCode.en);
      expect(LanguageCode.parse('vi_VN'), LanguageCode.vi);
      expect(LanguageCode.parse(' zh-Hant '), LanguageCode.parse('zh'));
      expect(LanguageCode.parse('fil').value, 'fil');
    });

    test('anything else is refused, and tryParse says null', () {
      for (final bad in ['', 'e', 'english', 'e1', '-US', '12', 'v i']) {
        expect(() => LanguageCode.parse(bad), throwsFormatException, reason: bad);
        expect(LanguageCode.tryParse(bad), isNull, reason: bad);
      }
      expect(LanguageCode.tryParse(null), isNull);
      expect(LanguageCode.tryParse('vi-VN'), LanguageCode.vi);
    });

    test('equal by value, usable as a map key', () {
      expect(LanguageCode.parse('vi').hashCode, LanguageCode.vi.hashCode);
      expect({LanguageCode.vi: 1}[LanguageCode.parse('VI')], 1);
      expect(LanguageCode.en == LanguageCode.vi, isFalse);
    });
  });

  group('LanguagePair', () {
    test('two different languages, with a stable key and a reverse', () {
      final p = LanguagePair(LanguageCode.en, LanguageCode.vi);
      expect(p.key, 'en>vi');
      expect(p.reversed, LanguagePair(LanguageCode.vi, LanguageCode.en));
      expect(p.reversed.reversed, p);
      expect(p == p.reversed, isFalse);
      expect(p.toString(), 'en>vi');
    });

    test('the same language twice is refused', () {
      expect(() => LanguagePair(LanguageCode.en, LanguageCode.parse('en-GB')), throwsArgumentError);
    });
  });
}