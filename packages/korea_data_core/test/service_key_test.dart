import 'package:test/test.dart';

import 'package:korea_data_core/korea_data_core.dart';

void main() {
  group('ServiceKey', () {
    test('returns decoded key as-is', () {
      const decoded = 'abc+123/def==';
      expect(ServiceKey.normalize(decoded), decoded);
    });

    test('decodes percent-encoded key once to prevent double-encoding', () {
      const encoded = 'abc%2B123%2Fdef%3D%3D';
      expect(ServiceKey.normalize(encoded), 'abc+123/def==');
    });

    test('trims surrounding whitespace', () {
      expect(ServiceKey.normalize('  my-key  '), 'my-key');
    });

    test('throws DataPortalException.validation on empty or blank key', () {
      expect(
        () => ServiceKey.normalize('   '),
        throwsA(
          isA<DataPortalException>().having(
            (e) => e.type,
            'type',
            DataPortalErrorType.validation,
          ),
        ),
      );
    });

    test('UriRedactionX redacts serviceKey and ServiceKey query params', () {
      final uri = Uri.https('apis.data.go.kr', '/test', {
        'serviceKey': 'secret-key',
        'pageNo': '1',
      });
      final redacted = uri.redactingServiceKey();
      expect(redacted.queryParameters['serviceKey'], 'REDACTED');
      expect(redacted.queryParameters['pageNo'], '1');
    });
  });
}
