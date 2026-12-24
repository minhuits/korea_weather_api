import 'package:equatable/equatable.dart';
import 'package:luthor/luthor.dart';

import 'package:korea_data_core/src/index.dart' show DataPortalException;

/// KMA DFS (Digital Forecast System) grid coordinate (`nx`, `ny`).
final class GridCoordinate extends Equatable {
  const GridCoordinate({required this.nx, required this.ny});

  /// Default Seoul City Hall grid X (`60`).
  static const int seoulNx = 60;

  /// Default Seoul City Hall grid Y (`127`).
  static const int seoulNy = 127;

  static final _nxValidator = l.int()
      .min(1, message: 'nx must be >= 1')
      .max(149, message: 'nx must be <= 149')
      .required();

  static final _nyValidator = l.int()
      .min(1, message: 'ny must be >= 1')
      .max(253, message: 'ny must be <= 253')
      .required();

  /// Creates a `luthor`-validated [GridCoordinate] (defaults to Seoul `60, 127`).
  ///
  /// Throws [DataPortalException] (`DataPortalErrorType.validation`) when out of KMA grid bounds.
  factory GridCoordinate.validated({int nx = seoulNx, int ny = seoulNy}) {
    if (_nxValidator.validate(nx) case ValidationFailure(:final messages)) {
      throw DataPortalException.validation(
        messages.firstOrNull ?? 'Invalid nx.',
        value: nx,
      );
    }
    if (_nyValidator.validate(ny) case ValidationFailure(:final messages)) {
      throw DataPortalException.validation(
        messages.firstOrNull ?? 'Invalid ny.',
        value: ny,
      );
    }
    return GridCoordinate(nx: nx, ny: ny);
  }

  /// Seoul City Hall grid coordinate (`nx: 60, ny: 127`).
  factory GridCoordinate.seoul() =>
      const GridCoordinate(nx: seoulNx, ny: seoulNy);

  /// Grid X coordinate (`1`..`149`).
  final int nx;

  /// Grid Y coordinate (`1`..`253`).
  final int ny;

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [nx, ny];
}
