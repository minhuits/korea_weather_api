import 'package:korea_weather_api/src/index.dart'
    show AutoWeatherBaseTime, ExactWeatherBaseTime, WeatherBaseTime;

/// Resolves valid KMA `MidFcstInfoService` announcement timestamps (`tmFc`).
///
/// KMA publishes mid-term forecasts twice daily at `06:00` and `18:00`:
/// - `00:00 ~ 05:59` -> previous day `18:00` (`YYYYMMDD1800`)
/// - `06:00 ~ 17:59` -> same day `06:00` (`YYYYMMDD0600`)
/// - `18:00 ~ 23:59` -> same day `18:00` (`YYYYMMDD1800`)
abstract final class MidTermDateTimeResolver {
  static const int _morningReleaseHour = 6;
  static const int _eveningReleaseHour = 18;

  /// Resolves the announcement [DateTime] (`DateTime.new`) for [baseTime].
  static DateTime resolve(WeatherBaseTime baseTime) => switch (baseTime) {
    ExactWeatherBaseTime(:final dateTime) => dateTime,
    AutoWeatherBaseTime(:final dateTime) => _resolveAuto(dateTime),
  };

  static DateTime _resolveAuto(DateTime dt) {
    if (dt.hour < _morningReleaseHour) {
      return DateTime(
        dt.year,
        dt.month,
        dt.day,
        _eveningReleaseHour,
      ).subtract(const Duration(days: 1));
    }
    if (dt.hour < _eveningReleaseHour) {
      return DateTime(dt.year, dt.month, dt.day, _morningReleaseHour);
    }
    return DateTime(dt.year, dt.month, dt.day, _eveningReleaseHour);
  }
}
