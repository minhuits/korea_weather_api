/// Represents how `base_date` and `base_time` should be determined for a KMA request.
sealed class WeatherBaseTime {
  const WeatherBaseTime();

  /// Automatically resolves the latest valid KMA release time for [dateTime]
  /// (converted to KST UTC+9). Defaults to `DateTime.now()` when `null`.
  ///
  /// Works for both current and historical dates (e.g. yesterday's weather).
  factory WeatherBaseTime.auto([DateTime? dateTime]) =>
      AutoWeatherBaseTime.now(dateTime);

  /// Uses the exact [dateTime] (converted to KST UTC+9) without automatic
  /// release-time snapping.
  const factory WeatherBaseTime.exact(DateTime dateTime) = ExactWeatherBaseTime;
}

/// Automatic KST release-time resolution mode.
final class AutoWeatherBaseTime extends WeatherBaseTime {
  const AutoWeatherBaseTime(this.dateTime);

  /// Creates an [AutoWeatherBaseTime], defaulting to `DateTime.now()` when [dateTime] is `null`.
  factory AutoWeatherBaseTime.now([DateTime? dateTime]) =>
      AutoWeatherBaseTime(dateTime ?? DateTime.now());

  /// Target reference timestamp.
  final DateTime dateTime;
}

/// Exact KST timestamp mode without automatic snapping.
final class ExactWeatherBaseTime extends WeatherBaseTime {
  const ExactWeatherBaseTime(this.dateTime);

  /// Exact timestamp to format as `base_date` (`yyyyMMdd`) and `base_time` (`HHmm`).
  final DateTime dateTime;
}
