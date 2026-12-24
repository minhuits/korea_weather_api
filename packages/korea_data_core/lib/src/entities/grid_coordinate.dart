import 'package:equatable/equatable.dart';

import 'package:korea_data_core/src/index.dart' show DataPortalException;

/// KMA DFS (Digital Forecast System) grid coordinate (`nx`, `ny`).
final class GridCoordinate extends Equatable {
  const GridCoordinate({required this.nx, required this.ny});

  /// Default Seoul City Hall grid X (`60`).
  static const int seoulNx = 60;

  /// Default Seoul City Hall grid Y (`127`).
  static const int seoulNy = 127;

  static const int _minNx = 1;
  static const int _maxNx = 149;
  static const int _minNy = 1;
  static const int _maxNy = 253;

  /// Creates a validated [GridCoordinate] (defaults to Seoul `60, 127`).
  ///
  /// Throws [DataPortalException] (`DataPortalErrorType.validation`) when out of KMA grid bounds.
  factory GridCoordinate.validated({int nx = seoulNx, int ny = seoulNy}) {
    if (nx < _minNx || nx > _maxNx) {
      throw DataPortalException.validation(
        'nx must be between $_minNx and $_maxNx.',
        value: nx,
      );
    }
    if (ny < _minNy || ny > _maxNy) {
      throw DataPortalException.validation(
        'ny must be between $_minNy and $_maxNy.',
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
