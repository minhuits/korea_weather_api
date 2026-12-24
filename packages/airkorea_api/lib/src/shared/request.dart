import 'package:zard/zard.dart';

import 'package:korea_data_core/korea_data_core.dart'
    show DataPortalException, DataType;

/// Base query parameters shared across AirKorea Open APIs.
class AirKoreaBaseRequest {
  const AirKoreaBaseRequest({
    required this.serviceKey,
    required this.returnType,
    required this.pageNo,
    required this.numOfRows,
  });

  final String serviceKey;
  final DataType returnType;
  final int pageNo;
  final int numOfRows;
}

/// Shared `zard`-backed query text validation helpers for AirKorea endpoints.
abstract final class AirKoreaQueryValidation {
  static final _nonBlankTextSchema = z.string().min(
    1,
    message: 'Value must not be empty',
  );

  /// Validates and trims a required non-blank query string [rawValue].
  ///
  /// Throws [DataPortalException] (`DataPortalErrorType.validation`) when blank.
  static String requireNonBlank(String rawValue, {required String fieldName}) {
    final trimmed = rawValue.trim();
    final result = _nonBlankTextSchema.safeParse(trimmed);
    if (!result.success) {
      throw DataPortalException.validation(
        '$fieldName must not be empty.',
        value: rawValue,
      );
    }
    return trimmed;
  }

  /// Trims an optional query string, returning `null` when absent or blank.
  static String? normalizeOptional(String? rawValue) {
    final trimmed = rawValue?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
