import 'package:dart_mappable/dart_mappable.dart';

import 'package:airkorea_api/src/index.dart' show AirKoreaNullableStringHook;

part 'air_forecast_item.mapper.dart';

/// Single air quality forecast notification from AirKorea
/// (`getMinuDustFrcstDspth`).
@MappableClass()
class AirForecastItem with AirForecastItemMappable {
  const AirForecastItem({
    @MappableField(hook: AirKoreaNullableStringHook()) this.dataTime,
    @MappableField(hook: AirKoreaNullableStringHook()) this.informCode,
    @MappableField(key: 'informData', hook: AirKoreaNullableStringHook())
    this.forecastDate,
    @MappableField(key: 'informOverall', hook: AirKoreaNullableStringHook())
    this.overall,
    @MappableField(key: 'informCause', hook: AirKoreaNullableStringHook())
    this.cause,
    @MappableField(key: 'informGrade', hook: AirKoreaNullableStringHook())
    this.rawGrades,
    @MappableField(key: 'actionKnack', hook: AirKoreaNullableStringHook())
    this.actionGuide,
  });

  /// Announcement timestamp (e.g. `2026-12-24 11시 발표`).
  final String? dataTime;

  /// Pollutant notification code (`PM10`, `PM25`, `O3`).
  final String? informCode;

  /// Target forecast date (`yyyy-MM-dd`).
  final String? forecastDate;

  /// Overall forecast summary text.
  final String? overall;

  /// Forecasted cause description.
  final String? cause;

  /// Raw regional grade string (e.g. `서울 : 보통,제주 : 좋음`).
  final String? rawGrades;

  /// Recommended public action guidelines, if provided.
  final String? actionGuide;

  static const fromMap = AirForecastItemMapper.fromMap;
  static const fromJson = AirForecastItemMapper.fromJson;

  /// Parses [rawGrades] into an unmodifiable region-to-grade map.
  Map<String, String> get regionalGrades {
    final source = rawGrades;
    if (source == null || source.isEmpty) return const {};

    final result = <String, String>{};
    for (final entry in source.split(',')) {
      final separatorIndex = entry.indexOf(':');
      if (separatorIndex <= 0) continue;
      final region = entry.substring(0, separatorIndex).trim();
      final grade = entry.substring(separatorIndex + 1).trim();
      if (region.isNotEmpty && grade.isNotEmpty) {
        result[region] = grade;
      }
    }
    return Map.unmodifiable(result);
  }
}
