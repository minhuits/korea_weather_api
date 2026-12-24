import 'package:dart_mappable/dart_mappable.dart';

import 'package:korea_data_core/korea_data_core.dart';

/// `dart_mappable` field [MappingHook] that coerces both JSON `int` and
/// `xml2json` Parker stringified numbers (e.g. `"60"`) into `int`.
final class FlexibleIntHook extends MappingHook {
  const FlexibleIntHook();

  @override
  Object? beforeDecode(Object? value) => ResponseEnvelope.coerceInt(value) ?? 0;
}

/// Nullable variant of [FlexibleIntHook] that preserves `null` when absent.
final class FlexibleNullableIntHook extends MappingHook {
  const FlexibleNullableIntHook();

  @override
  Object? beforeDecode(Object? value) => ResponseEnvelope.coerceInt(value);
}

/// Nullable double [MappingHook] coercing JSON `num` and XML Parker `String` into `double?`.
final class FlexibleNullableDoubleHook extends MappingHook {
  const FlexibleNullableDoubleHook();

  @override
  Object? beforeDecode(Object? value) => switch (value) {
    final double number => number,
    final num number => number.toDouble(),
    final String text => double.tryParse(text.trim()),
    _ => null,
  };
}

/// `dart_mappable` class-level [MappingHook] that combines KMA's separate
/// `baseDate` + `baseTime` and `fcstDate` + `fcstTime` string fields into
/// strongly-typed [DateTime] fields (`baseDateTime`, `forecastDateTime`).
final class KmaDateTimeHook extends MappingHook {
  const KmaDateTimeHook();

  @override
  Object? beforeDecode(Object? value) {
    if (value is! Map) return value;
    final map = Map<String, dynamic>.from(value);

    if (map case {
      'baseDate': final baseDate?,
      'baseTime': final baseTime?,
    } when !map.containsKey('baseDateTime')) {
      if (DataPortalDateTime.tryParse('$baseDate', '$baseTime')
          case final parsed?) {
        map['baseDateTime'] = parsed;
      }
    }

    if (map case {
      'fcstDate': final fcstDate?,
      'fcstTime': final fcstTime?,
    } when !map.containsKey('forecastDateTime')) {
      if (DataPortalDateTime.tryParse('$fcstDate', '$fcstTime')
          case final parsed?) {
        map['forecastDateTime'] = parsed;
      }
    }

    return map;
  }
}
