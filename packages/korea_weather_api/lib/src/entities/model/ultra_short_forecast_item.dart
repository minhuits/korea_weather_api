import 'package:dart_mappable/dart_mappable.dart';

import 'package:korea_weather_api/src/index.dart'
    show
        FlexibleIntHook,
        KmaDateTimeHook,
        PrecipitationType,
        SkyStatus,
        WeatherCategory;

part 'ultra_short_forecast_item.mapper.dart';

/// Single item from KMA 초단기예보조회 (`getUltraSrtFcst`).
@MappableClass(hook: KmaDateTimeHook())
class UltraShortForecastItem with UltraShortForecastItemMappable {
  const UltraShortForecastItem({
    required this.baseDateTime,
    required this.forecastDateTime,
    required this.category,
    @MappableField(key: 'fcstValue') required this.value,
    @MappableField(hook: FlexibleIntHook()) required this.nx,
    @MappableField(hook: FlexibleIntHook()) required this.ny,
  });

  /// Base timestamp combined from KMA `baseDate` and `baseTime`.
  final DateTime baseDateTime;

  /// Forecast target timestamp combined from KMA `fcstDate` and `fcstTime`.
  final DateTime forecastDateTime;

  final String category;
  final String value;
  final int nx;
  final int ny;

  static const fromMap = UltraShortForecastItemMapper.fromMap;
  static const fromJson = UltraShortForecastItemMapper.fromJson;

  /// Parsed [WeatherCategory] enum, or `null` if unrecognized.
  WeatherCategory? get weatherCategory => WeatherCategory.fromCode(category);

  /// Numeric representation of [value], or `null` for text values like `강수없음`.
  double? get numericValue => double.tryParse(value.trim());

  /// Parsed [SkyStatus] when [weatherCategory] is [WeatherCategory.sky].
  SkyStatus? get skyStatus =>
      weatherCategory == WeatherCategory.sky ? SkyStatus.fromCode(value) : null;

  /// Parsed [PrecipitationType] when [weatherCategory] is [WeatherCategory.pty].
  PrecipitationType? get precipitationType =>
      weatherCategory == WeatherCategory.pty
      ? PrecipitationType.fromCode(value)
      : null;
}
