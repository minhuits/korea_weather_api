import 'package:korea_data_core/korea_data_core.dart' show KstDateTime;

import 'package:korea_weather_api/src/index.dart'
    show
        AutoWeatherBaseTime,
        ExactWeatherBaseTime,
        ForecastFileType,
        WeatherBaseTime;

/// Resolves valid KMA `VilageFcstInfoService_2.0` release timestamps in KST (UTC+9).
///
/// Every method returns a KST wall-clock [DateTime] computed strictly from the
/// provided reference timestamp — supporting both current and historical dates.
abstract final class ShortTermDateTimeResolver {
  /// Short-term forecast (`getVilageFcst`) release hours in KST.
  static const List<int> _shortTermReleaseHours = [2, 5, 8, 11, 14, 17, 20, 23];

  /// Resolves KST release [DateTime] for 초단기실황조회 (`getUltraSrtNcst`).
  ///
  /// KMA publishes hourly at `HH:00` and provides stable API data after `HH:10`.
  /// - If `minute < 10`: rolls back 1 hour (`00:00~00:09` -> previous day `23:00`).
  /// - Otherwise: uses current hour `HH:00`.
  static DateTime resolveUltraShortNowcast(WeatherBaseTime baseTime) {
    return switch (baseTime) {
      ExactWeatherBaseTime(:final dateTime) => KstDateTime.from(dateTime),
      AutoWeatherBaseTime(:final dateTime) => _resolveNowcastKst(
        KstDateTime.from(dateTime),
      ),
    };
  }

  /// Resolves KST release [DateTime] for 초단기예보조회 (`getUltraSrtFcst`).
  ///
  /// KMA publishes hourly at `HH:30` and provides API data after `HH:45`.
  /// - If `minute < 45`: rolls back 1 hour to `(HH-1):30` (`00:00~00:44` -> previous day `23:30`).
  /// - Otherwise: uses current hour `HH:30`.
  static DateTime resolveUltraShortForecast(WeatherBaseTime baseTime) {
    return switch (baseTime) {
      ExactWeatherBaseTime(:final dateTime) => KstDateTime.from(dateTime),
      AutoWeatherBaseTime(:final dateTime) => _resolveUltraForecastKst(
        KstDateTime.from(dateTime),
      ),
    };
  }

  /// Resolves KST release [DateTime] for 단기예보조회 (`getVilageFcst`).
  ///
  /// KMA publishes 8 times daily (`02, 05, 08, 11, 14, 17, 20, 23` KST),
  /// available 10 minutes after each release hour (`02:10`, `05:10`, ...).
  /// - `00:00~02:09` rolls back to previous day `23:00`.
  static DateTime resolveShortTermForecast(WeatherBaseTime baseTime) {
    return switch (baseTime) {
      ExactWeatherBaseTime(:final dateTime) => KstDateTime.from(dateTime),
      AutoWeatherBaseTime(:final dateTime) => _resolveShortTermKst(
        KstDateTime.from(dateTime),
      ),
    };
  }

  /// Resolves KST [DateTime] for 예보버전조회 (`getFcstVersion`) according to [fileType]:
  /// - [ForecastFileType.odam]: 초단기실황 발표시각 기준
  /// - [ForecastFileType.vsrt]: 초단기예보 발표시각 기준
  /// - [ForecastFileType.shrt]: 단기예보 발표시각 기준
  static DateTime resolveForecastVersion(
    ForecastFileType fileType,
    WeatherBaseTime baseTime,
  ) => switch (fileType) {
    ForecastFileType.odam => resolveUltraShortNowcast(baseTime),
    ForecastFileType.vsrt => resolveUltraShortForecast(baseTime),
    ForecastFileType.shrt => resolveShortTermForecast(baseTime),
  };

  static DateTime _resolveNowcastKst(DateTime kst) {
    return kst.minute < 10
        ? DateTime.utc(
            kst.year,
            kst.month,
            kst.day,
            kst.hour,
          ).subtract(const Duration(hours: 1))
        : DateTime.utc(kst.year, kst.month, kst.day, kst.hour);
  }

  static DateTime _resolveUltraForecastKst(DateTime kst) {
    return kst.minute < 45
        ? DateTime.utc(
            kst.year,
            kst.month,
            kst.day,
            kst.hour,
            30,
          ).subtract(const Duration(hours: 1))
        : DateTime.utc(kst.year, kst.month, kst.day, kst.hour, 30);
  }

  static DateTime _resolveShortTermKst(DateTime kst) {
    final totalMinutes = kst.hour * 60 + kst.minute;
    return switch (_shortTermReleaseHours
        .where((hour) => totalMinutes >= hour * 60 + 10)
        .lastOrNull) {
      final hour? => DateTime.utc(kst.year, kst.month, kst.day, hour),
      null => DateTime.utc(
        kst.year,
        kst.month,
        kst.day,
        23,
      ).subtract(const Duration(days: 1)),
    };
  }
}
