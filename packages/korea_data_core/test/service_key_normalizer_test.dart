import 'package:test/test.dart';

import 'package:korea_data_core/korea_data_core.dart';

void main() {
  group('ServiceKeyNormalizer', () {
    test('returns decoded key as-is', () {
      const decoded = 'abc+123/def==';
      expect(ServiceKeyNormalizer.normalize(decoded), decoded);
    });

    test('decodes percent-encoded key once to prevent double-encoding', () {
      const encoded = 'abc%2B123%2Fdef%3D%3D';
      expect(ServiceKeyNormalizer.normalize(encoded), 'abc+123/def==');
    });

    test('trims surrounding whitespace', () {
      expect(ServiceKeyNormalizer.normalize('  my-key  '), 'my-key');
    });

    test('throws KoreaDataException.validation on empty or blank key', () {
      expect(
        () => ServiceKeyNormalizer.normalize('   '),
        throwsA(
          isA<KoreaDataException>().having(
            (e) => e.type,
            'type',
            KoreaDataErrorType.validation,
          ),
        ),
      );
    });

    test('UriRedactionX redacts serviceKey and ServiceKey query params', () {
      final uri = Uri.https('apis.data.go.kr', '/test', {
        'serviceKey': 'secret-key',
        'pageNo': '1',
      });
      final redacted = uri.redactServiceKey();
      expect(redacted.queryParameters['serviceKey'], '***');
      expect(redacted.queryParameters['pageNo'], '1');
    });
  });
}
