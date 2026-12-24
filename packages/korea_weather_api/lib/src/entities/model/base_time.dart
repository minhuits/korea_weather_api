import 'package:equatable/equatable.dart';

/// Represents how `base_date` and `base_time` should be determined for a KMA request.
sealed class WeatherBaseTime extends Equatable {
  const WeatherBaseTime();

  /// Automatically resolves the latest valid KMA release time for [dateTime].
  /// Defaults to `DateTime.now()` when `null`.
  ///
  /// Works for both current and historical dates (e.g. yesterday's weather).
  factory WeatherBaseTime.auto([DateTime? dateTime]) =>
      AutoWeatherBaseTime.now(dateTime);

  /// Uses the exact [dateTime] without automatic release-time snapping.
  const factory WeatherBaseTime.exact(DateTime dateTime) = ExactWeatherBaseTime;

  @override
  bool get stringify => true;
}

/// Automatic release-time resolution mode.
final class AutoWeatherBaseTime extends WeatherBaseTime {
  const AutoWeatherBaseTime(this.dateTime);

  /// Creates an [AutoWeatherBaseTime], defaulting to `DateTime.now()` when [dateTime] is `null`.
  factory AutoWeatherBaseTime.now([DateTime? dateTime]) =>
      AutoWeatherBaseTime(dateTime ?? DateTime.now());

  /// Target reference timestamp.
  final DateTime dateTime;

  @override
  List<Object?> get props => [dateTime];
}

/// Exact timestamp mode without automatic snapping.
final class ExactWeatherBaseTime extends WeatherBaseTime {
  const ExactWeatherBaseTime(this.dateTime);

  /// Exact timestamp to format as `base_date` (`yyyyMMdd`) and `base_time` (`HHmm`).
  final DateTime dateTime;

  @override
  List<Object?> get props => [dateTime];
}
