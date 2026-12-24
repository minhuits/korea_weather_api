import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:string_extensions/string_extensions.dart';

import 'package:korea_data_core/korea_data_core.dart';
import 'package:korea_weather_api/src/index.dart'
    show PrecipitationType, SkyStatus, WeatherCategory;

/// Domain helper grouping raw KMA forecast items by target [forecastDateTime].
///
/// Preserves raw string values (including non-numeric Korean texts like `강수없음`,
/// `1mm 미만`, `적설없음`) while exposing convenient typed getters.
final class ForecastGroup extends Equatable {
  const ForecastGroup({required this.forecastDateTime, required this.values});

  /// Target forecast timestamp.
  final DateTime forecastDateTime;

  /// Raw category-code to value map (e.g. `{'TMP': '12', 'SKY': '3', 'PCP': '강수없음'}`).
  final Map<String, String> values;

  /// Formatted date string (`yyyyMMdd`).
  String get forecastDate => forecastDateTime.toDate();

  /// Formatted time string (`HHmm`).
  String get forecastTime => forecastDateTime.toTime();

  /// Looks up a raw value by [category] as an `fpdart` [Option].
  Option<String> rawValue(WeatherCategory category) => Option.fromNullable(
    values[category.code],
  ).map((v) => v.trim()).filter((v) => !v.isBlank);

  /// Looks up a numeric value by [category] as an `fpdart` [Option].
  Option<double> numericOption(WeatherCategory category) => rawValue(
    category,
  ).flatMap((v) => Option.fromNullable(double.tryParse(v)));

  /// Looks up a numeric value by [category], returning `null` if missing or non-numeric.
  double? numericValue(WeatherCategory category) =>
      numericOption(category).toNullable();

  /// Temperature in ℃ (`TMP` for short-term, `T1H` for ultra-short-term).
  double? get temperature => numericOption(
    WeatherCategory.tmp,
  ).alt(() => numericOption(WeatherCategory.t1h)).toNullable();

  /// Daily minimum temperature in ℃ (`TMN`, short-term only).
  double? get minTemperature => numericValue(WeatherCategory.tmn);

  /// Daily maximum temperature in ℃ (`TMX`, short-term only).
  double? get maxTemperature => numericValue(WeatherCategory.tmx);

  /// Relative humidity in `%` (`REH`).
  int? get humidity =>
      numericOption(WeatherCategory.reh).map((v) => v.round()).toNullable();

  /// Precipitation probability in `%` (`POP`, short-term only).
  int? get precipitationProbability =>
      numericOption(WeatherCategory.pop).map((v) => v.round()).toNullable();

  /// Sky status (`SKY`).
  SkyStatus? get skyStatus => rawValue(
    WeatherCategory.sky,
  ).flatMap((v) => Option.fromNullable(SkyStatus.fromCode(v))).toNullable();

  /// Precipitation type (`PTY`).
  PrecipitationType? get precipitationType => rawValue(WeatherCategory.pty)
      .flatMap((v) => Option.fromNullable(PrecipitationType.fromCode(v)))
      .toNullable();

  /// Wind speed in m/s (`WSD`).
  double? get windSpeed => numericValue(WeatherCategory.wsd);

  /// Wind direction in degrees (`VEC`).
  int? get windDirection =>
      numericOption(WeatherCategory.vec).map((v) => v.round()).toNullable();

  /// Raw precipitation text (`PCP` for short-term or `RN1` for ultra-short-term),
  /// e.g. `"강수없음"`, `"1mm 미만"`, `"3.0mm"`.
  String? get precipitationText => rawValue(
    WeatherCategory.pcp,
  ).alt(() => rawValue(WeatherCategory.rn1)).toNullable();

  /// Raw snowfall text (`SNO`, short-term only), e.g. `"적설없음"`, `"1.5cm"`.
  String? get snowText => rawValue(WeatherCategory.sno).toNullable();

  @override
  List<Object?> get props => [forecastDateTime, values];

  @override
  String toString() =>
      'ForecastGroup($forecastDate $forecastTime, temp: $temperature, '
      'sky: ${skyStatus?.label}, pty: ${precipitationType?.label})';
}
