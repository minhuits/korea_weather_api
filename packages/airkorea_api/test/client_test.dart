import 'package:test/test.dart';

import 'package:airkorea_api/airkorea_api.dart';

void main() {
  group('AirKoreaClient scaffolding', () {
    test('normalizes serviceKey and exposes default configuration', () {
      final client = AirKoreaClient(serviceKey: 'air%2Bkey%3D%3D');
      expect(client.serviceKey, 'air+key==');
      expect(client.dataType, DataType.json);
      client.close();
    });

    test('throws validation error on blank serviceKey', () {
      expect(
        () => AirKoreaClient(serviceKey: '   '),
        throwsA(
          isA<DataPortalException>().having(
            (e) => e.type,
            'type',
            DataPortalErrorType.validation,
          ),
        ),
      );
    });
  });
}
