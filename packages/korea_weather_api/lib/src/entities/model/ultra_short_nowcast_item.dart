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
    required this.obsrValue,
  });

  /// Base KST timestamp combined from KMA `baseDate` and `baseTime`.
  final DateTime baseDateTime;
  final String category;
  final int nx;
  final int ny;
  final String obsrValue;

  static const fromMap = UltraShortNowcastItemMapper.fromMap;
  static const fromJson = UltraShortNowcastItemMapper.fromJson;

  /// Parsed [WeatherCategory] enum, or `null` if unrecognized.
  WeatherCategory? get weatherCategory => WeatherCategory.fromCode(category);

  /// Numeric representation of [obsrValue], or `null` if non-numeric.
  double? get numericValue => double.tryParse(obsrValue.trim());

  /// Parsed [PrecipitationType] when [weatherCategory] is [WeatherCategory.pty].
  PrecipitationType? get precipitationType =>
      weatherCategory == WeatherCategory.pty
      ? PrecipitationType.fromCode(obsrValue)
      : null;
}
