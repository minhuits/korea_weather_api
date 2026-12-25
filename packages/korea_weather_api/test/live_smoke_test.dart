import 'dart:io';

import 'package:test/test.dart';

import 'package:korea_weather_api/korea_weather_api.dart';

void main() {
  final serviceKey = Platform.environment['DATA_GO_KR_SERVICE_KEY']?.trim();
  final skipReason = (serviceKey == null || serviceKey.isEmpty)
      ? 'Set DATA_GO_KR_SERVICE_KEY to run live KMA API smoke tests.'
      : null;

  group('KMA Live API Smoke Tests', skip: skipReason, () {
    test('shortTerm.findNowcastByLocation returns Seoul nowcast', () async {
      final client = KoreaWeatherClient(serviceKey: serviceKey ?? '');
      addTearDown(client.close);

      final response = await client.shortTerm
          .findNowcastByLocation(
            location: KoreaLocation.fromLatLng(
              latitude: 37.5665,
              longitude: 126.9780,
            ),
          )
          .runOrThrow();

      expect(response.header.resultCode, '00');
      expect(response.items, isNotEmpty);
    });

    test('midTerm.findOutlookByStation returns nationwide outlook', () async {
      final client = KoreaWeatherClient(serviceKey: serviceKey ?? '');
      addTearDown(client.close);

      final response = await client.midTerm
          .findOutlookByStation(station: MidTermStation.nationwide)
          .runOrThrow();

      expect(response.header.resultCode, '00');
      expect(response.items, isNotEmpty);
    });
  });
}
