import 'package:korea_weather_api/src/index.dart'
    show AutoWeatherBaseTime, ExactWeatherBaseTime, WeatherBaseTime;

/// Finds valid KMA `MidFcstInfoService` announcement timestamps (`tmFc`).
///
/// KMA publishes mid-term forecasts twice daily at `06:00` and `18:00`:
/// - `00:00 ~ 05:59` -> previous day `18:00` (`YYYYMMDD1800`)
/// - `06:00 ~ 17:59` -> same day `06:00` (`YYYYMMDD0600`)
/// - `18:00 ~ 23:59` -> same day `18:00` (`YYYYMMDD1800`)
abstract final class MidTermSchedule {
  static const int _morningReleaseHour = 6;
  static const int _eveningReleaseHour = 18;

  /// Finds the announcement [DateTime] via [DateTime.new] for [baseTime].
  static DateTime find(WeatherBaseTime baseTime) => switch (baseTime) {
    ExactWeatherBaseTime(:final dateTime) => dateTime,
    AutoWeatherBaseTime(:final dateTime) => _findAuto(dateTime),
  };

  static DateTime _findAuto(DateTime dateTime) {
    if (dateTime.hour < _morningReleaseHour) {
      return DateTime(
        dateTime.year,
        dateTime.month,
        dateTime.day,
        _eveningReleaseHour,
      ).subtract(const Duration(days: 1));
    }
    if (dateTime.hour < _eveningReleaseHour) {
      return DateTime(
        dateTime.year,
        dateTime.month,
        dateTime.day,
        _morningReleaseHour,
      );
    }
    return DateTime(
      dateTime.year,
      dateTime.month,
      dateTime.day,
      _eveningReleaseHour,
    );
  }
}
