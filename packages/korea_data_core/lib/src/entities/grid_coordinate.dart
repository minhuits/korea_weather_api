import 'package:zard/zard.dart';

import 'package:korea_data_core/src/index.dart' show KoreaDataException;

/// KMA DFS (Digital Forecast System) grid coordinate (`nx`, `ny`).
final class GridCoordinate {
  const GridCoordinate({required this.nx, required this.ny});

  static final _nxSchema = z.int()
      .min(1, message: 'nx must be >= 1')
      .max(149, message: 'nx must be <= 149');
  static final _nySchema = z.int()
      .min(1, message: 'ny must be >= 1')
      .max(253, message: 'ny must be <= 253');

  /// Default Seoul City Hall grid X (`60`).
  static const int seoulNx = 60;

  /// Default Seoul City Hall grid Y (`127`).
  static const int seoulNy = 127;

  /// Creates a `zard`-validated [GridCoordinate] (defaults to Seoul `60, 127`).
  ///
  /// Throws [KoreaDataException] (`KoreaDataErrorType.validation`) when out of KMA grid bounds.
  factory GridCoordinate.validated({int nx = seoulNx, int ny = seoulNy}) {
    final nxResult = _nxSchema.safeParse(nx);
    if (!nxResult.success) {
      throw KoreaDataException.validation(
        nxResult.error?.issues.firstOrNull?.message ?? 'Invalid nx.',
        value: nx,
      );
    }
    final nyResult = _nySchema.safeParse(ny);
    if (!nyResult.success) {
      throw KoreaDataException.validation(
        nyResult.error?.issues.firstOrNull?.message ?? 'Invalid ny.',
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
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GridCoordinate && nx == other.nx && ny == other.ny;

  @override
  int get hashCode => Object.hash(nx, ny);

  @override
  String toString() => 'GridCoordinate(nx: $nx, ny: $ny)';
}
