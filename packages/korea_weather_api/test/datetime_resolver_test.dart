import 'package:korea_weather_api/korea_weather_api.dart';
import 'package:test/test.dart';

void main() {
  group('ShortTermDateTimeResolver', () {
    // Helper: creates a DateTime whose KST wall-clock is (y, m, d, h, min)
    DateTime kst(int y, int m, int d, int h, int min) =>
        DateTime.utc(y, m, d, h, min).subtract(KstDateTime.kstOffset);

    group('UltraShortNowcast (HH:10 release)', () {
      test('rolls back to previous day 2300 between 00:00 and 00:09 KST', () {
        final resolved = ShortTermDateTimeResolver.resolveUltraShortNowcast(
          WeatherBaseTime.auto(kst(2026, 12, 24, 0, 9)),
        );
        expect(resolved, DateTime.utc(2026, 12, 23, 23, 0));
      });

      test('uses 0000 at 00:10 KST (never 2400)', () {
        final resolved = ShortTermDateTimeResolver.resolveUltraShortNowcast(
          WeatherBaseTime.auto(kst(2026, 12, 24, 0, 10)),
        );
        expect(KstDateTime.formatDate(resolved), '20261224');
        expect(KstDateTime.formatTime(resolved), '0000');
      });

      test('supports historical dates (Issue #1 regression)', () {
        final yesterday = kst(2025, 3, 1, 0, 5); // rolls back to Feb 28
        final resolved = ShortTermDateTimeResolver.resolveUltraShortNowcast(
          WeatherBaseTime.auto(yesterday),
        );
        expect(resolved, DateTime.utc(2025, 2, 28, 23, 0));
      });
    });

    group('UltraShortForecast (HH:45 release)', () {
      test('rolls back to previous day 2330 at 00:44 KST', () {
        final resolved = ShortTermDateTimeResolver.resolveUltraShortForecast(
          WeatherBaseTime.auto(kst(2026, 12, 24, 0, 44)),
        );
        expect(resolved, DateTime.utc(2026, 12, 23, 23, 30));
      });

      test('uses current hour HH30 at 00:45 KST', () {
        final resolved = ShortTermDateTimeResolver.resolveUltraShortForecast(
          WeatherBaseTime.auto(kst(2026, 12, 24, 0, 45)),
        );
        expect(resolved, DateTime.utc(2026, 12, 24, 0, 30));
      });
    });

    group('ShortTermForecast (02,05,08,11,14,17,20,23 + 10m)', () {
      test('rolls back to previous day 2300 at 02:09 KST', () {
        final resolved = ShortTermDateTimeResolver.resolveShortTermForecast(
          WeatherBaseTime.auto(kst(2026, 1, 1, 2, 9)),
        );
        expect(resolved, DateTime.utc(2025, 12, 31, 23, 0));
      });

      test('snaps to 0200 at 02:10 KST', () {
        final resolved = ShortTermDateTimeResolver.resolveShortTermForecast(
          WeatherBaseTime.auto(kst(2026, 12, 24, 2, 10)),
        );
        expect(resolved, DateTime.utc(2026, 12, 24, 2, 0));
      });

      test('snaps to 0500 at 07:59 KST and 2300 at 23:10 KST', () {
        final morning = ShortTermDateTimeResolver.resolveShortTermForecast(
          WeatherBaseTime.auto(kst(2026, 12, 24, 7, 59)),
        );
        expect(morning, DateTime.utc(2026, 12, 24, 5, 0));

        final lateNight = ShortTermDateTimeResolver.resolveShortTermForecast(
          WeatherBaseTime.auto(kst(2026, 12, 24, 23, 10)),
        );
        expect(lateNight, DateTime.utc(2026, 12, 24, 23, 0));
      });
    });

    group('ForecastVersion & Exact BaseTime', () {
      test('resolves ForecastVersion according to fileType schedule', () {
        final at0700 = WeatherBaseTime.auto(kst(2026, 12, 24, 7, 0));

        expect(
          ShortTermDateTimeResolver.resolveForecastVersion(
            ForecastFileType.odam,
            at0700,
          ).toKmaDateTime(),
          '202612240600',
        );
        expect(
          ShortTermDateTimeResolver.resolveForecastVersion(
            ForecastFileType.vsrt,
            at0700,
          ).toKmaDateTime(),
          '202612240630',
        );
        expect(
          ShortTermDateTimeResolver.resolveForecastVersion(
            ForecastFileType.shrt,
            at0700,
          ).toKmaDateTime(),
          '202612240500',
        );
      });

      test('exact WeatherBaseTime passes through unmodified in KST', () {
        final exact = WeatherBaseTime.exact(kst(2026, 12, 20, 14, 0));
        final resolved = ShortTermDateTimeResolver.resolveShortTermForecast(
          exact,
        );
        expect(resolved, DateTime.utc(2026, 12, 20, 14, 0));
      });
    });
  });
}
