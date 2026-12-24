import 'package:korea_weather_api/src/index.dart'
    show
        AutoWeatherBaseTime,
        ExactWeatherBaseTime,
        ForecastFileType,
        WeatherBaseTime;

/// Resolves valid KMA `VilageFcstInfoService_2.0` release timestamps.
///
/// Every method returns a standard [DateTime] (`DateTime.new`) computed strictly
/// from the provided reference timestamp — supporting both current and historical dates.
abstract final class ShortTermDateTimeResolver {
  /// 초단기실황 API 데이터 제공 시작 분 (매시 10분).
  static const int _nowcastReleaseMinute = 10;

  /// 초단기예보 기준 발표 분 (매시 30분).
  static const int _ultraForecastBaseMinute = 30;

  /// 초단기예보 API 데이터 제공 시작 분 (매시 45분).
  static const int _ultraForecastReleaseMinute = 45;

  /// 단기예보 발표 시각 이후 API 제공 지연 분 (각 발표 시각 + 10분).
  static const int _shortTermReleaseDelayMinute = 10;

  /// 전날 마지막 단기예보 발표 시각 (23시).
  static const int _lastDailyReleaseHour = 23;

  /// Short-term forecast (`getVilageFcst`) release hours.
  static const List<int> _shortTermReleaseHours = [2, 5, 8, 11, 14, 17, 20, 23];

  /// Resolves release [DateTime] for 초단기실황조회 (`getUltraSrtNcst`).
  static DateTime resolveUltraShortNowcast(WeatherBaseTime baseTime) =>
      switch (baseTime) {
        ExactWeatherBaseTime(:final dateTime) => dateTime,
        AutoWeatherBaseTime(:final dateTime) => _resolveNowcast(dateTime),
      };

  /// Resolves release [DateTime] for 초단기예보조회 (`getUltraSrtFcst`).
  static DateTime resolveUltraShortForecast(WeatherBaseTime baseTime) =>
      switch (baseTime) {
        ExactWeatherBaseTime(:final dateTime) => dateTime,
        AutoWeatherBaseTime(:final dateTime) => _resolveUltraForecast(dateTime),
      };

  /// Resolves release [DateTime] for 단기예보조회 (`getVilageFcst`).
  static DateTime resolveShortTermForecast(WeatherBaseTime baseTime) =>
      switch (baseTime) {
        ExactWeatherBaseTime(:final dateTime) => dateTime,
        AutoWeatherBaseTime(:final dateTime) => _resolveShortTerm(dateTime),
      };

  /// Resolves [DateTime] for 예보버전조회 (`getFcstVersion`) according to [fileType].
  static DateTime resolveForecastVersion(
    ForecastFileType fileType,
    WeatherBaseTime baseTime,
  ) => switch (fileType) {
    ForecastFileType.odam => resolveUltraShortNowcast(baseTime),
    ForecastFileType.vsrt => resolveUltraShortForecast(baseTime),
    ForecastFileType.shrt => resolveShortTermForecast(baseTime),
  };

  static DateTime _resolveNowcast(DateTime dt) {
    final base = DateTime(dt.year, dt.month, dt.day, dt.hour);
    return dt.minute < _nowcastReleaseMinute
        ? base.subtract(const Duration(hours: 1))
        : base;
  }

  static DateTime _resolveUltraForecast(DateTime dt) {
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

  static DateTime _resolveShortTerm(DateTime dt) {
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
