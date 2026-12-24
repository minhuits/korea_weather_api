import 'package:korea_weather_api/src/index.dart'
    show
        AutoWeatherBaseTime,
        ExactWeatherBaseTime,
        ForecastFileType,
        WeatherBaseTime;

/// Finds valid KMA `VilageFcstInfoService_2.0` release timestamps.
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

  /// Finds the release [DateTime] for 초단기실황조회 (`getUltraSrtNcst`).
  static DateTime findNowcast(WeatherBaseTime baseTime) => switch (baseTime) {
    ExactWeatherBaseTime(:final dateTime) => dateTime,
    AutoWeatherBaseTime(:final dateTime) => _findNowcast(dateTime),
  };

  /// Finds the release [DateTime] for 초단기예보조회 (`getUltraSrtFcst`).
  static DateTime findUltraForecast(WeatherBaseTime baseTime) =>
      switch (baseTime) {
        ExactWeatherBaseTime(:final dateTime) => dateTime,
        AutoWeatherBaseTime(:final dateTime) => _findUltraForecast(dateTime),
      };

  /// Finds the release [DateTime] for 단기예보조회 (`getVilageFcst`).
  static DateTime findForecast(WeatherBaseTime baseTime) => switch (baseTime) {
    ExactWeatherBaseTime(:final dateTime) => dateTime,
    AutoWeatherBaseTime(:final dateTime) => _findForecast(dateTime),
  };

  /// Finds the release [DateTime] for 예보버전조회 (`getFcstVersion`) according to [fileType].
  static DateTime findVersion(
    ForecastFileType fileType,
    WeatherBaseTime baseTime,
  ) => switch (fileType) {
    ForecastFileType.odam => findNowcast(baseTime),
    ForecastFileType.vsrt => findUltraForecast(baseTime),
    ForecastFileType.shrt => findForecast(baseTime),
  };

  static DateTime _findNowcast(DateTime dateTime) {
    final base = DateTime(
      dateTime.year,
      dateTime.month,
      dateTime.day,
      dateTime.hour,
    );
    return dateTime.minute < _nowcastReleaseMinute
        ? base.subtract(const Duration(hours: 1))
        : base;
  }

  static DateTime _findUltraForecast(DateTime dateTime) {
    final base = DateTime(
      dateTime.year,
      dateTime.month,
      dateTime.day,
      dateTime.hour,
      _ultraForecastBaseMinute,
    );
    return dateTime.minute < _ultraForecastReleaseMinute
        ? base.subtract(const Duration(hours: 1))
        : base;
  }

  static DateTime _findForecast(DateTime dateTime) {
    final totalMinutes = dateTime.hour * 60 + dateTime.minute;
    return switch (_shortTermReleaseHours
        .where(
          (hour) => totalMinutes >= hour * 60 + _shortTermReleaseDelayMinute,
        )
        .lastOrNull) {
      final hour? => DateTime(
        dateTime.year,
        dateTime.month,
        dateTime.day,
        hour,
      ),
      null => DateTime(
        dateTime.year,
        dateTime.month,
        dateTime.day,
        _lastDailyReleaseHour,
      ).subtract(const Duration(days: 1)),
    };
  }
}
