import 'package:dart_mappable/dart_mappable.dart';

import 'package:airkorea_api/src/index.dart'
    show AirKoreaNullableDoubleHook, AirKoreaNullableStringHook;

part 'nearby_station_item.mapper.dart';

/// Single nearby monitoring station item from AirKorea (`getNearbyMsrstnList`).
@MappableClass()
class NearbyStationItem with NearbyStationItemMappable {
  const NearbyStationItem({
    required this.stationName,
    @MappableField(key: 'addr', hook: AirKoreaNullableStringHook())
    this.address,
    @MappableField(key: 'tm', hook: AirKoreaNullableDoubleHook())
    this.distanceKm,
  });

  /// Monitoring station name (e.g. `강남구`).
  final String stationName;

  /// Street address of the monitoring station.
  final String? address;

  /// Distance from the requested TM coordinate in kilometers.
  final double? distanceKm;

  static const fromMap = NearbyStationItemMapper.fromMap;
  static const fromJson = NearbyStationItemMapper.fromJson;
}
