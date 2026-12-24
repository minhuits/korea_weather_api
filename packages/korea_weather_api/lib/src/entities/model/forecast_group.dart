import 'package:fpdart/fpdart.dart';
import 'package:string_extensions/string_extensions.dart';

import 'package:korea_data_core/korea_data_core.dart';
import 'package:korea_weather_api/src/index.dart'
    show PrecipitationType, SkyStatus, WeatherCategory;

/// Domain helper grouping raw KMA forecast items by target [forecastDateTime].
///
/// Preserves raw string values (including non-numeric Korean texts like `강수없음`,
/// `1mm 미만`, `적설없음`) while exposing convenient typed getters.
final class ForecastGroup {
  const ForecastGroup({required this.forecastDateTime, required this.values});

  /// Target forecast KST timestamp.
  final DateTime forecastDateTime;

  /// Raw category-code to value map (e.g. `{'TMP': '12', 'SKY': '3', 'PCP': '강수없음'}`).
  final Map<String, String> values;

  /// Formatted KST date string (`yyyyMMdd`).
  String get fcstDate => forecastDateTime.toCompactDate();

  /// Formatted KST time string (`HHmm`).
  String get fcstTime => forecastDateTime.toCompactTime();

  /// Looks up a raw value by [category] as an `fpdart` [Option].
  Option<String> rawOf(WeatherCategory category) => Option.fromNullable(
    values[category.code],
  ).map((v) => v.trim()).filter((v) => !v.isBlank);

  /// Looks up a numeric value by [category] as an `fpdart` [Option].
  Option<double> numericOptionOf(WeatherCategory category) =>
      rawOf(category).flatMap((v) => Option.fromNullable(double.tryParse(v)));

  /// Looks up a numeric value by [category], returning `null` if missing or non-numeric.
  double? numericOf(WeatherCategory category) =>
      numericOptionOf(category).toNullable();

  /// Temperature in ℃ (`TMP` for short-term, `T1H` for ultra-short-term).
  double? get temperature => numericOptionOf(
    WeatherCategory.tmp,
  ).alt(() => numericOptionOf(WeatherCategory.t1h)).toNullable();

  /// Daily minimum temperature in ℃ (`TMN`, short-term only).
  double? get minTemperature => numericOf(WeatherCategory.tmn);

  /// Daily maximum temperature in ℃ (`TMX`, short-term only).
  double? get maxTemperature => numericOf(WeatherCategory.tmx);

  /// Relative humidity in `%` (`REH`).
  int? get humidity =>
      numericOptionOf(WeatherCategory.reh).map((v) => v.round()).toNullable();

  /// Precipitation probability in `%` (`POP`, short-term only).
  int? get precipitationProbability =>
      numericOptionOf(WeatherCategory.pop).map((v) => v.round()).toNullable();

  /// Sky status (`SKY`).
  SkyStatus? get skyStatus => rawOf(
    WeatherCategory.sky,
  ).flatMap((v) => Option.fromNullable(SkyStatus.fromCode(v))).toNullable();

  /// Precipitation type (`PTY`).
  PrecipitationType? get precipitationType => rawOf(WeatherCategory.pty)
      .flatMap((v) => Option.fromNullable(PrecipitationType.fromCode(v)))
      .toNullable();

  /// Wind speed in m/s (`WSD`).
  double? get windSpeed => numericOf(WeatherCategory.wsd);

  /// Wind direction in degrees (`VEC`).
  int? get windDirection =>
      numericOptionOf(WeatherCategory.vec).map((v) => v.round()).toNullable();

  /// Raw precipitation text (`PCP` for short-term or `RN1` for ultra-short-term),
  /// e.g. `"강수없음"`, `"1mm 미만"`, `"3.0mm"`.
  String? get precipitationText => rawOf(
    WeatherCategory.pcp,
  ).alt(() => rawOf(WeatherCategory.rn1)).toNullable();

  /// Raw snowfall text (`SNO`, short-term only), e.g. `"적설없음"`, `"1.5cm"`.
  String? get snowText => rawOf(WeatherCategory.sno).toNullable();

  @override
  String toString() =>
      'ForecastGroup($fcstDate $fcstTime, temp: $temperature, '
      'sky: ${skyStatus?.label}, pty: ${precipitationType?.label})';
}
