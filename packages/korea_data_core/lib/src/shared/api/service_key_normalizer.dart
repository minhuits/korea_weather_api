import 'package:string_extensions/string_extensions.dart';
import 'package:zard/zard.dart';

import 'package:korea_data_core/src/index.dart' show KoreaDataException;

/// Normalizes Korean Public Data Portal (`data.go.kr`) service keys so that
/// passing either the **Encoding** key or the **Decoding** key works safely
/// with Dart's `Uri.https` query encoding without double-encoding `%2B`/`%2F`/`%3D`.
abstract final class ServiceKeyNormalizer {
  static final _keySchema = z.string().min(1, message: 'serviceKey is empty.');

  static final _percentEncodedPattern = RegExp(r'%[0-9A-Fa-f]{2}');

  /// Validates and returns a decoded service key suitable for `Uri.https`.
  ///
  /// Throws [KoreaDataException] (`type: KoreaDataErrorType.validation`) when
  /// [rawKey] is blank.
  static String normalize(String rawKey) {
    final trimmed = rawKey.trim();
    if (trimmed.isBlank) {
      throw KoreaDataException.validation(
        'serviceKey must not be empty or blank.',
        value: '[REDACTED]',
      );
    }

    final parsed = _keySchema.safeParse(trimmed);
    if (!parsed.success) {
      throw KoreaDataException.validation(
        parsed.error?.issues.firstOrNull?.message ?? 'Invalid serviceKey.',
        value: '[REDACTED]',
      );
    }

    if (_percentEncodedPattern.hasMatch(trimmed)) {
      try {
        return Uri.decodeComponent(trimmed);
      } on ArgumentError {
        return trimmed;
      }
    }

    return trimmed;
  }
}
