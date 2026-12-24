import 'package:luthor/luthor.dart';
import 'package:string_extensions/string_extensions.dart';

import 'package:korea_data_core/src/index.dart' show DataPortalException;

/// Normalizes Korean Public Data Portal (`data.go.kr`) service keys so that
/// passing either the **Encoding** key or the **Decoding** key works safely
/// with Dart's `Uri.https` query encoding without double-encoding `%2B`/`%2F`/`%3D`.
abstract final class ServiceKey {
  static final _keyValidator = l
      .string()
      .min(1, message: 'serviceKey must not be empty or blank.')
      .required(message: 'serviceKey must not be empty or blank.');

  static final _percentEncodedPattern = RegExp(r'%[0-9A-Fa-f]{2}');

  /// Validates and returns a decoded service key suitable for `Uri.https`.
  ///
  /// Throws [DataPortalException] (`type: DataPortalErrorType.validation`) when
  /// [rawKey] is blank.
  static String normalize(String rawKey) {
    final trimmed = rawKey.trim();
    if (trimmed.isBlank) {
      throw DataPortalException.validation(
        'serviceKey must not be empty or blank.',
        value: '[REDACTED]',
      );
    }

    if (_keyValidator.validate(trimmed) case ValidationFailure(
      :final messages,
    )) {
      throw DataPortalException.validation(
        messages.firstOrNull ?? 'Invalid serviceKey.',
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
