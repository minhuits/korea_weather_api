import 'package:test/test.dart';

import 'package:airkorea_api/airkorea_api.dart';

void main() {
  group('AirKoreaClient', () {
    test('initializes airPollution and station namespaces with defaults', () {
      final client = AirKoreaClient(serviceKey: 'air%2Bkey%3D%3D');
      expect(client.airPollution.defaultDataType, DataType.json);
      expect(client.station.defaultDataType, DataType.json);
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
