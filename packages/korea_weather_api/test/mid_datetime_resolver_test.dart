import 'package:test/test.dart';

import 'package:korea_weather_api/korea_weather_api.dart';

void main() {
  group('MidTermDateTimeResolver', () {
    test('rolls back to previous day 18:00 between 00:00 and 05:59', () {
      final resolved = MidTermDateTimeResolver.resolve(
        WeatherBaseTime.auto(DateTime(2026, 1, 1, 5, 59)),
      );
      expect(resolved, DateTime(2025, 12, 31, 18, 0));
      expect(resolved.toCompactDateTime(), '202512311800');
    });

    test('snaps to same day 06:00 between 06:00 and 17:59', () {
      final morning = MidTermDateTimeResolver.resolve(
        WeatherBaseTime.auto(DateTime(2026, 12, 24, 6, 0)),
      );
      expect(morning, DateTime(2026, 12, 24, 6, 0));
      expect(morning.toCompactDateTime(), '202612240600');

      final afternoon = MidTermDateTimeResolver.resolve(
        WeatherBaseTime.auto(DateTime(2026, 12, 24, 17, 59)),
      );
      expect(afternoon, DateTime(2026, 12, 24, 6, 0));
    });

    test('snaps to same day 18:00 between 18:00 and 23:59', () {
      final evening = MidTermDateTimeResolver.resolve(
        WeatherBaseTime.auto(DateTime(2026, 12, 24, 18, 0)),
      );
      expect(evening, DateTime(2026, 12, 24, 18, 0));
      expect(evening.toCompactDateTime(), '202612241800');
    });

    test('passes exact WeatherBaseTime through unmodified', () {
      final exact = DateTime(2026, 12, 20, 6, 0);
      expect(
        MidTermDateTimeResolver.resolve(WeatherBaseTime.exact(exact)),
        exact,
      );
    });
  });
}
