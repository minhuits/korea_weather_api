import 'package:zard/zard.dart';

import 'package:korea_data_core/src/index.dart' show DataPortalException;

/// Shared `zard` schema rules for common Public Data Portal pagination parameters.
abstract final class PaginationQuery {
  static final _positiveIntSchema = z.int().min(
    1,
    message: 'Value must be >= 1.',
  );

  /// Validates [pageNo] and [numOfRows] (`>= 1`).
  ///
  /// Throws [DataPortalException] (`DataPortalErrorType.validation`) on failure.
  static void validate({required int pageNo, required int numOfRows}) {
    final pageCheck = _positiveIntSchema.safeParse(pageNo);
    if (!pageCheck.success) {
      throw DataPortalException.validation(
        'pageNo must be >= 1.',
        value: pageNo,
      );
    }
    final rowsCheck = _positiveIntSchema.safeParse(numOfRows);
    if (!rowsCheck.success) {
      throw DataPortalException.validation(
        'numOfRows must be >= 1.',
        value: numOfRows,
      );
    }
  }
}
