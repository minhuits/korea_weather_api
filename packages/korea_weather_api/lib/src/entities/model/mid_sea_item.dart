import 'package:dart_mappable/dart_mappable.dart';
import 'package:equatable/equatable.dart';

import 'package:korea_weather_api/src/index.dart'
    show FlexibleNullableDoubleHook;

part 'mid_sea_item.mapper.dart';

/// Daily sea forecast projection (`dayOffset` 3..10) from [MidSeaItem].
final class MidSeaDayForecast extends Equatable {
  const MidSeaDayForecast({
    required this.dayOffset,
    this.weatherAm,
    this.weatherPm,
    this.weather,
    this.waveMinAm,
    this.waveMaxAm,
    this.waveMinPm,
    this.waveMaxPm,
    this.waveMin,
    this.waveMax,
  });

  /// Days after base announcement date (`3`..`10`).
  final int dayOffset;
  final String? weatherAm;
  final String? weatherPm;
  final String? weather;
  final double? waveMinAm;
  final double? waveMaxAm;
  final double? waveMinPm;
  final double? waveMaxPm;
  final double? waveMin;
  final double? waveMax;

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [
    dayOffset,
    weatherAm,
    weatherPm,
    weather,
    waveMinAm,
    waveMaxAm,
    waveMinPm,
    waveMaxPm,
    waveMin,
    waveMax,
  ];
}

/// Single item from KMA 중기해상예보조회 (`getMidSeaFcst`).
@MappableClass()
class MidSeaItem with MidSeaItemMappable {
  const MidSeaItem({
    @MappableField(key: 'regId') required this.regionId,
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
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh3AAm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh3BAm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh3APm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh3BPm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh4AAm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh4BAm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh4APm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh4BPm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh5AAm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh5BAm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh5APm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh5BPm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh6AAm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh6BAm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh6APm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh6BPm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh7AAm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh7BAm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh7APm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh7BPm,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh8A,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh8B,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh9A,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh9B,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh10A,
    @MappableField(hook: FlexibleNullableDoubleHook()) this.wh10B,
  });

  final String regionId;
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
  final double? wh3AAm;
  final double? wh3BAm;
  final double? wh3APm;
  final double? wh3BPm;
  final double? wh4AAm;
  final double? wh4BAm;
  final double? wh4APm;
  final double? wh4BPm;
  final double? wh5AAm;
  final double? wh5BAm;
  final double? wh5APm;
  final double? wh5BPm;
  final double? wh6AAm;
  final double? wh6BAm;
  final double? wh6APm;
  final double? wh6BPm;
  final double? wh7AAm;
  final double? wh7BAm;
  final double? wh7APm;
  final double? wh7BPm;
  final double? wh8A;
  final double? wh8B;
  final double? wh9A;
  final double? wh9B;
  final double? wh10A;
  final double? wh10B;

  static const fromMap = MidSeaItemMapper.fromMap;
  static const fromJson = MidSeaItemMapper.fromJson;

  /// Converts flat sea forecast fields into an ordered list of [MidSeaDayForecast].
  List<MidSeaDayForecast> toDailyForecasts() => [
    if (wf3Am != null || wf3Pm != null || wh3AAm != null || wh3BAm != null)
      MidSeaDayForecast(
        dayOffset: 3,
        weatherAm: wf3Am,
        weatherPm: wf3Pm,
        waveMinAm: wh3AAm,
        waveMaxAm: wh3BAm,
        waveMinPm: wh3APm,
        waveMaxPm: wh3BPm,
      ),
    MidSeaDayForecast(
      dayOffset: 4,
      weatherAm: wf4Am,
      weatherPm: wf4Pm,
      waveMinAm: wh4AAm,
      waveMaxAm: wh4BAm,
      waveMinPm: wh4APm,
      waveMaxPm: wh4BPm,
    ),
    MidSeaDayForecast(
      dayOffset: 5,
      weatherAm: wf5Am,
      weatherPm: wf5Pm,
      waveMinAm: wh5AAm,
      waveMaxAm: wh5BAm,
      waveMinPm: wh5APm,
      waveMaxPm: wh5BPm,
    ),
    MidSeaDayForecast(
      dayOffset: 6,
      weatherAm: wf6Am,
      weatherPm: wf6Pm,
      waveMinAm: wh6AAm,
      waveMaxAm: wh6BAm,
      waveMinPm: wh6APm,
      waveMaxPm: wh6BPm,
    ),
    MidSeaDayForecast(
      dayOffset: 7,
      weatherAm: wf7Am,
      weatherPm: wf7Pm,
      waveMinAm: wh7AAm,
      waveMaxAm: wh7BAm,
      waveMinPm: wh7APm,
      waveMaxPm: wh7BPm,
    ),
    MidSeaDayForecast(dayOffset: 8, weather: wf8, waveMin: wh8A, waveMax: wh8B),
    MidSeaDayForecast(dayOffset: 9, weather: wf9, waveMin: wh9A, waveMax: wh9B),
    MidSeaDayForecast(
      dayOffset: 10,
      weather: wf10,
      waveMin: wh10A,
      waveMax: wh10B,
    ),
  ];
}
