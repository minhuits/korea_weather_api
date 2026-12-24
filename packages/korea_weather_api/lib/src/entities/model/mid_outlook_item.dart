import 'package:dart_mappable/dart_mappable.dart';

part 'mid_outlook_item.mapper.dart';

/// Single item from KMA 중기전망조회 (`getMidFcst`).
@MappableClass()
class MidOutlookItem with MidOutlookItemMappable {
  const MidOutlookItem({@MappableField(key: 'wfSv') required this.summary});

  /// 중기 기상전망 서술형 텍스트 (`wfSv`).
  final String summary;

  static const fromMap = MidOutlookItemMapper.fromMap;
  static const fromJson = MidOutlookItemMapper.fromJson;
}
