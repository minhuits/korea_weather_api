import 'package:test/test.dart';

import 'package:korea_weather_api/korea_weather_api.dart';

void main() {
  group('korea_weather_api Equatable value objects', () {
    test(
      'WeatherBaseTime distinguishes auto vs exact and compares DateTime',
      () {
        final t1 = DateTime(2026, 3, 15, 6, 0);
        final t2 = DateTime(2026, 3, 15, 6, 0);
        final t3 = DateTime(2026, 3, 15, 18, 0);

        expect(WeatherBaseTime.auto(t1), equals(WeatherBaseTime.auto(t2)));
        expect(WeatherBaseTime.exact(t1), equals(WeatherBaseTime.exact(t2)));
        expect(
          WeatherBaseTime.auto(t1),
          isNot(equals(WeatherBaseTime.exact(t1))),
        );
        expect(
          WeatherBaseTime.exact(t1),
          isNot(equals(WeatherBaseTime.exact(t3))),
        );
      },
    );

    test('ForecastGroup compares forecastDateTime and values map deeply', () {
      final dt = DateTime(2026, 3, 15, 12, 0);
      final a = ForecastGroup(
        forecastDateTime: dt,
        values: {'TMP': '12', 'SKY': '1'},
      );
      final b = ForecastGroup(
        forecastDateTime: dt,
        values: {'TMP': '12', 'SKY': '1'},
      );
      final c = ForecastGroup(
        forecastDateTime: dt,
        values: {'TMP': '13', 'SKY': '1'},
      );

      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
      expect(a, isNot(equals(c)));
    });

    test('Mid-term day forecast projections support value equality', () {
      const landA = MidLandDayForecast(
        dayOffset: 3,
        rainProbabilityAm: 20,
        weatherAm: '맑음',
      );
      const landB = MidLandDayForecast(
        dayOffset: 3,
        rainProbabilityAm: 20,
        weatherAm: '맑음',
      );
      const seaA = MidSeaDayForecast(
        dayOffset: 4,
        waveMinAm: 0.5,
        waveMaxAm: 1.5,
      );
      const seaB = MidSeaDayForecast(
        dayOffset: 4,
        waveMinAm: 0.5,
        waveMaxAm: 1.5,
      );
      const tempA = MidTemperatureDayForecast(
        dayOffset: 5,
        minTemperature: 8,
        maxTemperature: 19,
      );
      const tempB = MidTemperatureDayForecast(
        dayOffset: 5,
        minTemperature: 8,
        maxTemperature: 19,
      );

      expect(landA, equals(landB));
      expect(seaA, equals(seaB));
      expect(tempA, equals(tempB));
      expect(
        tempA,
        isNot(
          equals(
            const MidTemperatureDayForecast(
              dayOffset: 5,
              minTemperature: 9,
              maxTemperature: 19,
            ),
          ),
        ),
      );
    });
  });
}
