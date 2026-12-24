import 'package:dart_mappable/dart_mappable.dart';

part 'forecast_version_item.mapper.dart';

/// Single item from KMA 예보버전조회 (`getFcstVersion`).
@MappableClass()
class ForecastVersionItem with ForecastVersionItemMappable {
  const ForecastVersionItem({required this.filetype, required this.version});

  final String filetype;
  final String version;

  static const fromMap = ForecastVersionItemMapper.fromMap;
  static const fromJson = ForecastVersionItemMapper.fromJson;
}
