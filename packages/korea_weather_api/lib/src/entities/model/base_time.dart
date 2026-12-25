import 'package:equatable/equatable.dart';

import 'package:korea_data_core/korea_data_core.dart' show DataPortalException;

/// Strategy for determining `base_date` and `base_time` in a KMA request.
sealed class WeatherBaseTime extends Equatable {
  const WeatherBaseTime();

  /// Automatically resolves the latest valid KMA release time for [dateTime].
  ///
  /// Defaults to [DateTime.now] when [dateTime] is `null`. Supports both
  /// current and historical dates.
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

  /// Creates an [AutoWeatherBaseTime], defaulting to [DateTime.now] when [dateTime] is `null`.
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

/// Package-internal bridge resolving optional [DateTime] and [WeatherBaseTime].
extension WeatherBaseTimeResolution on WeatherBaseTime? {
  /// Returns `WeatherBaseTime.auto(dateTime)` when [dateTime] is provided,
  /// or `this` otherwise; throws [DataPortalException] if both are non-null.
  WeatherBaseTime? resolveWith(DateTime? dateTime) =>
      switch ((this, dateTime)) {
        (_?, _?) => throw DataPortalException.validation(
          'Specify either dateTime or baseTime, not both.',
        ),
        (null, final dt?) => WeatherBaseTime.auto(dt),
        (final baseTime, null) => baseTime,
      };
}
