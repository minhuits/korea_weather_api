import 'package:luthor/luthor.dart';

import 'package:korea_data_core/src/index.dart' show DataPortalException;

/// Shared `luthor` validation rules for common Public Data Portal pagination parameters.
abstract final class PaginationQuery {
  static final _positiveIntValidator = l.int()
      .min(1, message: 'Value must be >= 1.')
      .required(message: 'Value must be >= 1.');

  /// Validates [pageNo] and [numOfRows] (`>= 1`).
  ///
  /// Throws [DataPortalException] (`DataPortalErrorType.validation`) on failure.
  static void validate({required int pageNo, required int numOfRows}) {
    if (_positiveIntValidator.validate(pageNo) case ValidationFailure()) {
      throw DataPortalException.validation(
        'pageNo must be >= 1.',
        value: pageNo,
      );
    }
    if (_positiveIntValidator.validate(numOfRows) case ValidationFailure()) {
      throw DataPortalException.validation(
        'numOfRows must be >= 1.',
        value: numOfRows,
      );
    }
  }
}
