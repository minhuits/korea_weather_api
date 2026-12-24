import 'package:test/test.dart';

import 'package:korea_weather_api/korea_weather_api.dart';

void main() {
  group('ForecastGroup & Domain Helpers', () {
    final baseTime = DateTime(2026, 12, 24, 5, 0);
    final fcst06 = DateTime(2026, 12, 24, 6, 0);
    final fcst07 = DateTime(2026, 12, 24, 7, 0);

    test(
      'groups ShortTermForecastItem chronologically and parses domain values',
      () {
        final items = [
          ShortTermForecastItem(
            baseDateTime: baseTime,
            forecastDateTime: fcst07,
            category: 'TMP',
            fcstValue: '3',
            nx: 60,
            ny: 127,
          ),
          ShortTermForecastItem(
            baseDateTime: baseTime,
            forecastDateTime: fcst06,
            category: 'TMP',
            fcstValue: '1.5',
            nx: 60,
            ny: 127,
          ),
          ShortTermForecastItem(
            baseDateTime: baseTime,
            forecastDateTime: fcst06,
            category: 'SKY',
            fcstValue: '3',
            nx: 60,
            ny: 127,
          ),
          ShortTermForecastItem(
            baseDateTime: baseTime,
            forecastDateTime: fcst06,
            category: 'PTY',
            fcstValue: '0',
            nx: 60,
            ny: 127,
          ),
          ShortTermForecastItem(
            baseDateTime: baseTime,
            forecastDateTime: fcst06,
            category: 'POP',
            fcstValue: '20',
            nx: 60,
            ny: 127,
          ),
          ShortTermForecastItem(
            baseDateTime: baseTime,
            forecastDateTime: fcst06,
            category: 'PCP',
            fcstValue: '강수없음',
            nx: 60,
            ny: 127,
          ),
          ShortTermForecastItem(
            baseDateTime: baseTime,
            forecastDateTime: fcst06,
            category: 'SNO',
            fcstValue: '적설없음',
            nx: 60,
            ny: 127,
          ),
        ];

        final groups = items.groupedByForecastTime();
        expect(groups, hasLength(2));

        final first = groups.first;
        expect(first.forecastDateTime, fcst06);
        expect(first.forecastDate, '20261224');
        expect(first.forecastTime, '0600');
        expect(first.temperature, 1.5);
        expect(first.skyStatus, SkyStatus.mostlyCloudy);
        expect(first.precipitationType, PrecipitationType.none);
        expect(first.precipitationProbability, 20);
        expect(first.precipitationText, '강수없음');
        expect(first.snowText, '적설없음');

        // Verify dart_mappable copyWith & equality
        final copied = items.first.copyWith(fcstValue: '5');
        expect(copied.fcstValue, '5');
        expect(copied, isNot(equals(items.first)));
      },
    );

    test('converts UltraShortNowcastItem list to category map', () {
      final items = [
        UltraShortNowcastItem(
          baseDateTime: fcst06,
          category: 'T1H',
          nx: 60,
          ny: 127,
          obsrValue: '12.1',
        ),
        UltraShortNowcastItem(
          baseDateTime: fcst06,
          category: 'PTY',
          nx: 60,
          ny: 127,
          obsrValue: '1',
        ),
      ];

      final map = items.indexedByCategory();
      expect(map[WeatherCategory.t1h]?.numericValue, 12.1);
      expect(
        map[WeatherCategory.pty]?.precipitationType,
        PrecipitationType.rain,
      );
    });
  });
}
