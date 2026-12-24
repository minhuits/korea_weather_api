import 'package:dart_mappable/dart_mappable.dart';
import 'package:equatable/equatable.dart';

import 'package:korea_weather_api/src/index.dart' show FlexibleNullableIntHook;

part 'mid_land_item.mapper.dart';

/// Daily projection for a single day (`dayOffset` 3..10) from [MidLandItem].
final class MidLandDayForecast extends Equatable {
  const MidLandDayForecast({
    required this.dayOffset,
    this.rainProbabilityAm,
    this.rainProbabilityPm,
    this.rainProbability,
    this.weatherAm,
    this.weatherPm,
    this.weather,
  });

  /// Days after base announcement date (`3`..`10`).
  final int dayOffset;
  final int? rainProbabilityAm;
  final int? rainProbabilityPm;
  final int? rainProbability;
  final String? weatherAm;
  final String? weatherPm;
  final String? weather;

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [
    dayOffset,
    rainProbabilityAm,
    rainProbabilityPm,
    rainProbability,
    weatherAm,
    weatherPm,
    weather,
  ];
}

/// Single item from KMA 중기육상예보조회 (`getMidLandFcst`).
///
/// Supports both 3–10 day and updated 4–10 day KMA responses cleanly by
/// keeping day-offset fields nullable.
@MappableClass()
class MidLandItem with MidLandItemMappable {
  const MidLandItem({
    @MappableField(key: 'regId') required this.regionId,
    @MappableField(hook: FlexibleNullableIntHook()) this.rnSt3Am,
    @MappableField(hook: FlexibleNullableIntHook()) this.rnSt3Pm,
    @MappableField(hook: FlexibleNullableIntHook()) this.rnSt4Am,
    @MappableField(hook: FlexibleNullableIntHook()) this.rnSt4Pm,
    @MappableField(hook: FlexibleNullableIntHook()) this.rnSt5Am,
    @MappableField(hook: FlexibleNullableIntHook()) this.rnSt5Pm,
    @MappableField(hook: FlexibleNullableIntHook()) this.rnSt6Am,
    @MappableField(hook: FlexibleNullableIntHook()) this.rnSt6Pm,
    @MappableField(hook: FlexibleNullableIntHook()) this.rnSt7Am,
    @MappableField(hook: FlexibleNullableIntHook()) this.rnSt7Pm,
    @MappableField(hook: FlexibleNullableIntHook()) this.rnSt8,
    @MappableField(hook: FlexibleNullableIntHook()) this.rnSt9,
    @MappableField(hook: FlexibleNullableIntHook()) this.rnSt10,
    this.wf3Am,
    this.wf3Pm,
    this.wf4Am,
    this.wf4Pm,
    this.wf5Am,
    this.wf5Pm,
    this.wf6Am,
    this.wf6Pm,
    this.wf7Am,
    this.wf7Pm,
    this.wf8,
    this.wf9,
    this.wf10,
  });

  final String regionId;
  final int? rnSt3Am;
  final int? rnSt3Pm;
  final int? rnSt4Am;
  final int? rnSt4Pm;
  final int? rnSt5Am;
  final int? rnSt5Pm;
  final int? rnSt6Am;
  final int? rnSt6Pm;
  final int? rnSt7Am;
  final int? rnSt7Pm;
  final int? rnSt8;
  final int? rnSt9;
  final int? rnSt10;
  final String? wf3Am;
  final String? wf3Pm;
  final String? wf4Am;
  final String? wf4Pm;
  final String? wf5Am;
  final String? wf5Pm;
  final String? wf6Am;
  final String? wf6Pm;
  final String? wf7Am;
  final String? wf7Pm;
  final String? wf8;
  final String? wf9;
  final String? wf10;

  static const fromMap = MidLandItemMapper.fromMap;
  static const fromJson = MidLandItemMapper.fromJson;

  /// Converts flat day-offset fields into a clean ordered list of [MidLandDayForecast].
  List<MidLandDayForecast> toDailyForecasts() => [
    if (rnSt3Am != null || rnSt3Pm != null || wf3Am != null || wf3Pm != null)
      MidLandDayForecast(
        dayOffset: 3,
        rainProbabilityAm: rnSt3Am,
        rainProbabilityPm: rnSt3Pm,
        weatherAm: wf3Am,
        weatherPm: wf3Pm,
      ),
    MidLandDayForecast(
      dayOffset: 4,
      rainProbabilityAm: rnSt4Am,
      rainProbabilityPm: rnSt4Pm,
      weatherAm: wf4Am,
      weatherPm: wf4Pm,
    ),
    MidLandDayForecast(
      dayOffset: 5,
      rainProbabilityAm: rnSt5Am,
      rainProbabilityPm: rnSt5Pm,
      weatherAm: wf5Am,
      weatherPm: wf5Pm,
    ),
    MidLandDayForecast(
      dayOffset: 6,
      rainProbabilityAm: rnSt6Am,
      rainProbabilityPm: rnSt6Pm,
      weatherAm: wf6Am,
      weatherPm: wf6Pm,
    ),
    MidLandDayForecast(
      dayOffset: 7,
      rainProbabilityAm: rnSt7Am,
      rainProbabilityPm: rnSt7Pm,
      weatherAm: wf7Am,
      weatherPm: wf7Pm,
    ),
    MidLandDayForecast(dayOffset: 8, rainProbability: rnSt8, weather: wf8),
    MidLandDayForecast(dayOffset: 9, rainProbability: rnSt9, weather: wf9),
    MidLandDayForecast(dayOffset: 10, rainProbability: rnSt10, weather: wf10),
  ];
}
