import 'package:dart_mappable/dart_mappable.dart';
import 'package:equatable/equatable.dart';

import 'package:korea_weather_api/src/index.dart' show FlexibleNullableIntHook;

part 'mid_temperature_item.mapper.dart';

/// Daily temperature projection (`dayOffset` 3..10) from [MidTemperatureItem].
final class MidTemperatureDayForecast extends Equatable {
  const MidTemperatureDayForecast({
    required this.dayOffset,
    this.minTemperature,
    this.maxTemperature,
  });

  /// Days after base announcement date (`3`..`10`).
  final int dayOffset;
  final int? minTemperature;
  final int? maxTemperature;

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [dayOffset, minTemperature, maxTemperature];
}

/// Single item from KMA 중기기온조회 (`getMidTa`).
@MappableClass()
class MidTemperatureItem with MidTemperatureItemMappable {
  const MidTemperatureItem({
    @MappableField(key: 'regId') required this.regionId,
    @MappableField(hook: FlexibleNullableIntHook()) this.taMin3,
    @MappableField(hook: FlexibleNullableIntHook()) this.taMax3,
    @MappableField(hook: FlexibleNullableIntHook()) this.taMin4,
    @MappableField(hook: FlexibleNullableIntHook()) this.taMax4,
    @MappableField(hook: FlexibleNullableIntHook()) this.taMin5,
    @MappableField(hook: FlexibleNullableIntHook()) this.taMax5,
    @MappableField(hook: FlexibleNullableIntHook()) this.taMin6,
    @MappableField(hook: FlexibleNullableIntHook()) this.taMax6,
    @MappableField(hook: FlexibleNullableIntHook()) this.taMin7,
    @MappableField(hook: FlexibleNullableIntHook()) this.taMax7,
    @MappableField(hook: FlexibleNullableIntHook()) this.taMin8,
    @MappableField(hook: FlexibleNullableIntHook()) this.taMax8,
    @MappableField(hook: FlexibleNullableIntHook()) this.taMin9,
    @MappableField(hook: FlexibleNullableIntHook()) this.taMax9,
    @MappableField(hook: FlexibleNullableIntHook()) this.taMin10,
    @MappableField(hook: FlexibleNullableIntHook()) this.taMax10,
  });

  final String regionId;
  final int? taMin3;
  final int? taMax3;
  final int? taMin4;
  final int? taMax4;
  final int? taMin5;
  final int? taMax5;
  final int? taMin6;
  final int? taMax6;
  final int? taMin7;
  final int? taMax7;
  final int? taMin8;
  final int? taMax8;
  final int? taMin9;
  final int? taMax9;
  final int? taMin10;
  final int? taMax10;

  static const fromMap = MidTemperatureItemMapper.fromMap;
  static const fromJson = MidTemperatureItemMapper.fromJson;

  /// Converts flat `taMin*`/`taMax*` fields into an ordered list of [MidTemperatureDayForecast].
  List<MidTemperatureDayForecast> toDailyForecasts() => [
    if (taMin3 != null || taMax3 != null)
      MidTemperatureDayForecast(
        dayOffset: 3,
        minTemperature: taMin3,
        maxTemperature: taMax3,
      ),
    MidTemperatureDayForecast(
      dayOffset: 4,
      minTemperature: taMin4,
      maxTemperature: taMax4,
    ),
    MidTemperatureDayForecast(
      dayOffset: 5,
      minTemperature: taMin5,
      maxTemperature: taMax5,
    ),
    MidTemperatureDayForecast(
      dayOffset: 6,
      minTemperature: taMin6,
      maxTemperature: taMax6,
    ),
    MidTemperatureDayForecast(
      dayOffset: 7,
      minTemperature: taMin7,
      maxTemperature: taMax7,
    ),
    MidTemperatureDayForecast(
      dayOffset: 8,
      minTemperature: taMin8,
      maxTemperature: taMax8,
    ),
    MidTemperatureDayForecast(
      dayOffset: 9,
      minTemperature: taMin9,
      maxTemperature: taMax9,
    ),
    MidTemperatureDayForecast(
      dayOffset: 10,
      minTemperature: taMin10,
      maxTemperature: taMax10,
    ),
  ];
}
