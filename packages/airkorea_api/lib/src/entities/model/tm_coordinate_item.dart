import 'package:dart_mappable/dart_mappable.dart';

import 'package:airkorea_api/src/index.dart'
    show AirKoreaNullableDoubleHook, AirKoreaNullableStringHook;

part 'tm_coordinate_item.mapper.dart';

/// Single TM reference coordinate item from AirKorea (`getTMStdrCrdnt`).
@MappableClass()
class TmCoordinateItem with TmCoordinateItemMappable {
  const TmCoordinateItem({
    @MappableField(hook: AirKoreaNullableStringHook()) this.sidoName,
    @MappableField(hook: AirKoreaNullableStringHook()) this.sggName,
    @MappableField(hook: AirKoreaNullableStringHook()) this.umdName,
    @MappableField(hook: AirKoreaNullableDoubleHook()) this.tmX,
    @MappableField(hook: AirKoreaNullableDoubleHook()) this.tmY,
  });

  /// Province/city name (`시도명`).
  final String? sidoName;

  /// District/county name (`시군구명`).
  final String? sggName;

  /// Town/neighborhood name (`읍면동명`).
  final String? umdName;

  /// TM X coordinate.
  final double? tmX;

  /// TM Y coordinate.
  final double? tmY;

  static const fromMap = TmCoordinateItemMapper.fromMap;
  static const fromJson = TmCoordinateItemMapper.fromJson;
}
