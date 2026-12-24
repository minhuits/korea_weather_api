import 'package:korea_weather_api/src/index.dart'
    show
        AutoWeatherBaseTime,
        ExactWeatherBaseTime,
        ForecastFileType,
        WeatherBaseTime;

/// Matches valid KMA `VilageFcstInfoService_2.0` release timestamps.
///
/// Every method returns a local [DateTime] via [DateTime.new] computed strictly
/// from the provided reference timestamp, supporting both current and historical dates.
abstract final class ShortTermSchedule {
  static const int _nowcastReleaseMinute = 10;
  static const int _ultraForecastBaseMinute = 30;
  static const int _ultraForecastReleaseMinute = 45;
  static const int _shortTermReleaseDelayMinute = 10;
  static const int _lastDailyReleaseHour = 23;
  static const List<int> _shortTermReleaseHours = [2, 5, 8, 11, 14, 17, 20, 23];

  /// Matches the release [DateTime] for 초단기실황조회 (`getUltraSrtNcst`).
  static DateTime matchNowcast(WeatherBaseTime baseTime) => switch (baseTime) {
    ExactWeatherBaseTime(:final dateTime) => dateTime,
    AutoWeatherBaseTime(:final dateTime) => _matchNowcast(dateTime),
  };

  /// Matches the release [DateTime] for 초단기예보조회 (`getUltraSrtFcst`).
  static DateTime matchUltraForecast(WeatherBaseTime baseTime) =>
      switch (baseTime) {
        ExactWeatherBaseTime(:final dateTime) => dateTime,
        AutoWeatherBaseTime(:final dateTime) => _matchUltraForecast(dateTime),
      };

  /// Matches the release [DateTime] for 단기예보조회 (`getVilageFcst`).
  static DateTime matchForecast(WeatherBaseTime baseTime) => switch (baseTime) {
    ExactWeatherBaseTime(:final dateTime) => dateTime,
    AutoWeatherBaseTime(:final dateTime) => _matchForecast(dateTime),
  };

  /// Matches the release [DateTime] for 예보버전조회 (`getFcstVersion`) according to [fileType].
  static DateTime matchVersion(
    ForecastFileType fileType,
    WeatherBaseTime baseTime,
  ) => switch (fileType) {
    ForecastFileType.odam => matchNowcast(baseTime),
    ForecastFileType.vsrt => matchUltraForecast(baseTime),
    ForecastFileType.shrt => matchForecast(baseTime),
  };

  static DateTime _matchNowcast(DateTime dt) {
    final base = DateTime(dt.year, dt.month, dt.day, dt.hour);
    return dt.minute < _nowcastReleaseMinute
        ? base.subtract(const Duration(hours: 1))
        : base;
  }

  static DateTime _matchUltraForecast(DateTime dt) {
    final base = DateTime(
      dt.year,
      dt.month,
      dt.day,
      dt.hour,
      _ultraForecastBaseMinute,
    );
    return dt.minute < _ultraForecastReleaseMinute
        ? base.subtract(const Duration(hours: 1))
        : base;
  }

  static DateTime _matchForecast(DateTime dt) {
    final totalMinutes = dt.hour * 60 + dt.minute;
    return switch (_shortTermReleaseHours
        .where(
          (hour) => totalMinutes >= hour * 60 + _shortTermReleaseDelayMinute,
        )
        .lastOrNull) {
      final hour? => DateTime(dt.year, dt.month, dt.day, hour),
      null => DateTime(
        dt.year,
        dt.month,
        dt.day,
        _lastDailyReleaseHour,
      ).subtract(const Duration(days: 1)),
    };
  }
}
