import 'dart:io';

import 'package:test/test.dart';

import 'package:airkorea_api/airkorea_api.dart';

void main() {
  final serviceKey = Platform.environment['DATA_GO_KR_SERVICE_KEY']?.trim();
  final skipReason = (serviceKey == null || serviceKey.isEmpty)
      ? 'Set DATA_GO_KR_SERVICE_KEY to run live AirKorea API smoke tests.'
      : null;

  group('AirKorea Live API Smoke Tests', skip: skipReason, () {
    test('airPollution.findBySido returns Seoul measurements', () async {
      final client = AirKoreaClient(serviceKey: serviceKey ?? '');
      addTearDown(client.close);

      final response = await client.airPollution
          .findBySido(sido: AirSido.seoul, numOfRows: 10)
          .runOrThrow();

      expect(response.header.resultCode, '00');
      expect(response.items, isNotEmpty);
    });

    test('station.findAll returns stations in Seoul', () async {
      final client = AirKoreaClient(serviceKey: serviceKey ?? '');
      addTearDown(client.close);

      final response = await client.station
          .findAll(address: '서울', numOfRows: 10)
          .runOrThrow();

      expect(response.header.resultCode, '00');
      expect(response.items, isNotEmpty);
    });
  });
}
