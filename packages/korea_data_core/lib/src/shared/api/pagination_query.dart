import 'package:korea_data_core/src/index.dart' show DataPortalException;

/// Shared boundary validation for common Public Data Portal pagination parameters.
abstract final class PaginationQuery {
  /// Validates [pageNo] and [numOfRows] (`>= 1`).
  ///
  /// Throws [DataPortalException] (`DataPortalErrorType.validation`) on failure.
  static void validate({required int pageNo, required int numOfRows}) {
    if (pageNo < 1) {
      throw DataPortalException.validation(
        'pageNo must be >= 1.',
        value: pageNo,
      );
    }
    if (numOfRows < 1) {
      throw DataPortalException.validation(
        'numOfRows must be >= 1.',
        value: numOfRows,
      );
    }
  }
}
