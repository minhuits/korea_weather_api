import 'package:dart_mappable/dart_mappable.dart';

import 'package:korea_weather_api/src/index.dart'
    show
        FlexibleIntHook,
        KmaDateTimeHook,
        PrecipitationType,
        SkyStatus,
        WeatherCategory;

part 'short_term_forecast_item.mapper.dart';

/// Single item from KMA 단기예보조회 (`getVilageFcst`).
@MappableClass(hook: KmaDateTimeHook())
class ShortTermForecastItem with ShortTermForecastItemMappable {
  const ShortTermForecastItem({
    required this.baseDateTime,
    required this.forecastDateTime,
    required this.category,
    required this.fcstValue,
    @MappableField(hook: FlexibleIntHook()) required this.nx,
    @MappableField(hook: FlexibleIntHook()) required this.ny,
  });

  /// Base KST timestamp combined from KMA `baseDate` and `baseTime`.
  final DateTime baseDateTime;

  /// Forecast target KST timestamp combined from KMA `fcstDate` and `fcstTime`.
  final DateTime forecastDateTime;

  final String category;
  final String fcstValue;
  final int nx;
  final int ny;

  static const fromMap = ShortTermForecastItemMapper.fromMap;
  static const fromJson = ShortTermForecastItemMapper.fromJson;

  /// Parsed [WeatherCategory] enum, or `null` if unrecognized.
  WeatherCategory? get weatherCategory => WeatherCategory.fromCode(category);

  /// Numeric representation of [fcstValue], or `null` for text values like `강수없음`/`적설없음`.
  double? get numericValue => double.tryParse(fcstValue.trim());

  /// Parsed [SkyStatus] when [weatherCategory] is [WeatherCategory.sky].
  SkyStatus? get skyStatus => weatherCategory == WeatherCategory.sky
      ? SkyStatus.fromCode(fcstValue)
      : null;

  /// Parsed [PrecipitationType] when [weatherCategory] is [WeatherCategory.pty].
  PrecipitationType? get precipitationType =>
      weatherCategory == WeatherCategory.pty
      ? PrecipitationType.fromCode(fcstValue)
      : null;
}
