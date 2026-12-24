import 'package:zard/zard.dart';

import 'package:korea_data_core/src/index.dart' show KoreaDataException;

/// Shared `zard` schema validator for common Public Data Portal query parameters.
abstract final class QueryValidator {
  static final _positiveIntSchema = z.int().min(
    1,
    message: 'Value must be >= 1.',
  );

  /// Validates [pageNo] and [numOfRows] (`>= 1`).
  ///
  /// Throws [KoreaDataException] (`KoreaDataErrorType.validation`) on failure.
  static void validatePagination({
    required int pageNo,
    required int numOfRows,
  }) {
    final pageCheck = _positiveIntSchema.safeParse(pageNo);
    if (!pageCheck.success) {
      throw KoreaDataException.validation(
        'pageNo must be >= 1.',
        value: pageNo,
      );
    }
    final rowsCheck = _positiveIntSchema.safeParse(numOfRows);
    if (!rowsCheck.success) {
      throw KoreaDataException.validation(
        'numOfRows must be >= 1.',
        value: numOfRows,
      );
    }
  }
}
