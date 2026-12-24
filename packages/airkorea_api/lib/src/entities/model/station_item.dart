import 'package:dart_mappable/dart_mappable.dart';

import 'package:airkorea_api/src/index.dart'
    show
        AirKoreaNullableDoubleHook,
        AirKoreaNullableIntHook,
        AirKoreaNullableStringHook;

part 'station_item.mapper.dart';

/// Single monitoring station detail item from AirKorea (`getMsrstnList`).
@MappableClass()
class StationItem with StationItemMappable {
  const StationItem({
    required this.stationName,
    @MappableField(key: 'addr', hook: AirKoreaNullableStringHook())
    this.address,
    @MappableField(key: 'year', hook: AirKoreaNullableIntHook())
    this.installedYear,
    @MappableField(key: 'item', hook: AirKoreaNullableStringHook())
    this.measuredItems,
    @MappableField(key: 'mangName', hook: AirKoreaNullableStringHook())
    this.networkName,
    @MappableField(key: 'dmX', hook: AirKoreaNullableDoubleHook())
    this.latitude,
    @MappableField(key: 'dmY', hook: AirKoreaNullableDoubleHook())
    this.longitude,
  });

  /// Monitoring station name.
  final String stationName;

  /// Street address of the station.
  final String? address;

  /// Installation year.
  final int? installedYear;

  /// Comma-separated measured pollutant items (e.g. `SO2, CO, O3, NO2, PM10, PM2.5`).
  final String? measuredItems;

  /// Monitoring network name (e.g. `도시대기`).
  final String? networkName;

  /// Station latitude (`dmX`).
  final double? latitude;

  /// Station longitude (`dmY`).
  final double? longitude;

  static const fromMap = StationItemMapper.fromMap;
  static const fromJson = StationItemMapper.fromJson;
}
