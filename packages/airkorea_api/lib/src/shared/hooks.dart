import 'package:dart_mappable/dart_mappable.dart';

import 'package:korea_data_core/korea_data_core.dart' show Payload;

/// `dart_mappable` field [MappingHook] that safely coerces JSON `int`,
/// XML Parker `String`, and AirKorea missing placeholders (`"-"`, `""`)
/// into `int?`.
final class AirKoreaNullableIntHook extends MappingHook {
  const AirKoreaNullableIntHook();

  @override
  Object? beforeDecode(Object? value) {
    if (value is String) {
      final trimmed = value.trim();
      if (trimmed.isEmpty || trimmed == '-') return null;
      return int.tryParse(trimmed);
    }
    return Payload.coerceInt(value);
  }
}

/// `dart_mappable` field [MappingHook] that safely coerces JSON `num`,
/// XML Parker `String`, and AirKorea missing placeholders (`"-"`, `""`)
/// into `double?`.
final class AirKoreaNullableDoubleHook extends MappingHook {
  const AirKoreaNullableDoubleHook();

  @override
  Object? beforeDecode(Object? value) => switch (value) {
    final double number => number,
    final num number => number.toDouble(),
    final String text => switch (text.trim()) {
      '' || '-' => null,
      final normalized => double.tryParse(normalized),
    },
    _ => null,
  };
}

/// `dart_mappable` field [MappingHook] that normalizes blank or `"-"` strings
/// into `null`.
final class AirKoreaNullableStringHook extends MappingHook {
  const AirKoreaNullableStringHook();

  @override
  Object? beforeDecode(Object? value) {
    if (value == null) return null;
    final trimmed = value.toString().trim();
    if (trimmed.isEmpty || trimmed == '-') return null;
    return trimmed;
  }
}
