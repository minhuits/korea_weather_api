import 'package:dart_mappable/dart_mappable.dart';

import 'package:airkorea_api/src/index.dart'
    show
        AirKoreaNullableDoubleHook,
        AirKoreaNullableIntHook,
        AirKoreaNullableStringHook,
        AirQualityGrade;

part 'air_measurement_item.mapper.dart';

/// Single real-time measurement item from AirKorea
/// (`getMsrstnAcctoRltmMesureDnsty` / `getCtprvnRltmMesureDnsty`).
@MappableClass()
class AirMeasurementItem with AirMeasurementItemMappable {
  const AirMeasurementItem({
    @MappableField(hook: AirKoreaNullableStringHook()) this.stationName,
    @MappableField(hook: AirKoreaNullableStringHook()) this.sidoName,
    @MappableField(hook: AirKoreaNullableStringHook()) this.dataTime,
    @MappableField(key: 'mangName', hook: AirKoreaNullableStringHook())
    this.networkName,
    @MappableField(key: 'pm10Value', hook: AirKoreaNullableIntHook()) this.pm10,
    @MappableField(key: 'pm25Value', hook: AirKoreaNullableIntHook()) this.pm25,
    @MappableField(key: 'khaiValue', hook: AirKoreaNullableIntHook()) this.khai,
    @MappableField(key: 'so2Value', hook: AirKoreaNullableDoubleHook())
    this.so2,
    @MappableField(key: 'coValue', hook: AirKoreaNullableDoubleHook()) this.co,
    @MappableField(key: 'o3Value', hook: AirKoreaNullableDoubleHook()) this.o3,
    @MappableField(key: 'no2Value', hook: AirKoreaNullableDoubleHook())
    this.no2,
    @MappableField(key: 'pm10Grade', hook: AirKoreaNullableStringHook())
    this.pm10GradeCode,
    @MappableField(key: 'pm25Grade', hook: AirKoreaNullableStringHook())
    this.pm25GradeCode,
    @MappableField(key: 'khaiGrade', hook: AirKoreaNullableStringHook())
    this.khaiGradeCode,
    @MappableField(key: 'so2Grade', hook: AirKoreaNullableStringHook())
    this.so2GradeCode,
    @MappableField(key: 'coGrade', hook: AirKoreaNullableStringHook())
    this.coGradeCode,
    @MappableField(key: 'o3Grade', hook: AirKoreaNullableStringHook())
    this.o3GradeCode,
    @MappableField(key: 'no2Grade', hook: AirKoreaNullableStringHook())
    this.no2GradeCode,
  });

  /// Monitoring station name (present in sido-level responses).
  final String? stationName;

  /// Province/city name (present in sido-level responses).
  final String? sidoName;

  /// Measurement timestamp string (e.g. `2026-12-24 14:00`).
  final String? dataTime;

  /// Monitoring network type (e.g. `도시대기`, `도로변대기`).
  final String? networkName;

  /// PM10 concentration in `µg/m³`, or `null` when unavailable (`-`).
  final int? pm10;

  /// PM2.5 concentration in `µg/m³`, or `null` when unavailable (`-`).
  final int? pm25;

  /// Comprehensive Air-quality Index (KHAI) value, or `null` when unavailable.
  final int? khai;

  /// Sulfur dioxide (SO₂) concentration in `ppm`.
  final double? so2;

  /// Carbon monoxide (CO) concentration in `ppm`.
  final double? co;

  /// Ozone (O₃) concentration in `ppm`.
  final double? o3;

  /// Nitrogen dioxide (NO₂) concentration in `ppm`.
  final double? no2;

  final String? pm10GradeCode;
  final String? pm25GradeCode;
  final String? khaiGradeCode;
  final String? so2GradeCode;
  final String? coGradeCode;
  final String? o3GradeCode;
  final String? no2GradeCode;

  static const fromMap = AirMeasurementItemMapper.fromMap;
  static const fromJson = AirMeasurementItemMapper.fromJson;

  /// Parsed PM10 [AirQualityGrade], or `null` if unavailable.
  AirQualityGrade? get pm10Grade => AirQualityGrade.fromCode(pm10GradeCode);

  /// Parsed PM2.5 [AirQualityGrade], or `null` if unavailable.
  AirQualityGrade? get pm25Grade => AirQualityGrade.fromCode(pm25GradeCode);

  /// Parsed KHAI [AirQualityGrade], or `null` if unavailable.
  AirQualityGrade? get khaiGrade => AirQualityGrade.fromCode(khaiGradeCode);

  /// Parsed SO₂ [AirQualityGrade], or `null` if unavailable.
  AirQualityGrade? get so2Grade => AirQualityGrade.fromCode(so2GradeCode);

  /// Parsed CO [AirQualityGrade], or `null` if unavailable.
  AirQualityGrade? get coGrade => AirQualityGrade.fromCode(coGradeCode);

  /// Parsed O₃ [AirQualityGrade], or `null` if unavailable.
  AirQualityGrade? get o3Grade => AirQualityGrade.fromCode(o3GradeCode);

  /// Parsed NO₂ [AirQualityGrade], or `null` if unavailable.
  AirQualityGrade? get no2Grade => AirQualityGrade.fromCode(no2GradeCode);
}
