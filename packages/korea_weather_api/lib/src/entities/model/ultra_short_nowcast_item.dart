import 'package:dart_mappable/dart_mappable.dart';

import 'package:korea_weather_api/src/index.dart'
    show FlexibleIntHook, KmaDateTimeHook, PrecipitationType, WeatherCategory;

part 'ultra_short_nowcast_item.mapper.dart';

/// Single item from KMA 초단기실황조회 (`getUltraSrtNcst`).
@MappableClass(hook: KmaDateTimeHook())
class UltraShortNowcastItem with UltraShortNowcastItemMappable {
  const UltraShortNowcastItem({
    required this.baseDateTime,
    required this.category,
    @MappableField(hook: FlexibleIntHook()) required this.nx,
    @MappableField(hook: FlexibleIntHook()) required this.ny,
    @MappableField(key: 'obsrValue') required this.value,
  });

  /// Base timestamp combined from KMA `baseDate` and `baseTime`.
  final DateTime baseDateTime;
  final String category;
  final int nx;
  final int ny;
  final String value;

  static const fromMap = UltraShortNowcastItemMapper.fromMap;
  static const fromJson = UltraShortNowcastItemMapper.fromJson;

  /// Parsed [WeatherCategory] enum, or `null` if unrecognized.
  WeatherCategory? get weatherCategory => WeatherCategory.fromCode(category);

  /// Numeric representation of [value], or `null` if non-numeric.
  double? get numericValue => double.tryParse(value.trim());

  /// Parsed [PrecipitationType] when [weatherCategory] is [WeatherCategory.pty].
  PrecipitationType? get precipitationType =>
      weatherCategory == WeatherCategory.pty
      ? PrecipitationType.fromCode(value)
      : null;
}
