import 'package:equatable/equatable.dart';

import 'package:korea_data_core/src/index.dart'
    show GeoCoordinate, GeoCoordinateConversion, GridCoordinate;

/// Domain-neutral Korean location model supporting both WGS84 latitude/longitude
/// and KMA DFS grid (`nx`, `ny`) coordinates.
final class KoreaLocation extends Equatable {
  const KoreaLocation({required this.grid, this.geo});

  /// Creates a [KoreaLocation] from WGS84 [latitude] & [longitude] (defaults to Seoul),
  /// automatically validating and computing the corresponding KMA [GridCoordinate].
  factory KoreaLocation.fromLatLng({
    double latitude = GeoCoordinate.seoulLatitude,
    double longitude = GeoCoordinate.seoulLongitude,
  }) {
    final geo = GeoCoordinate.validated(
      latitude: latitude,
      longitude: longitude,
    );
    final grid = geo.toGrid();
    return KoreaLocation(grid: grid, geo: geo);
  }

  /// Creates a [KoreaLocation] directly from validated KMA grid coordinates
  /// (defaults to Seoul `nx: 60, ny: 127`).
  factory KoreaLocation.fromGrid({
    int nx = GridCoordinate.seoulNx,
    int ny = GridCoordinate.seoulNy,
  }) {
    return KoreaLocation(
      grid: GridCoordinate.validated(nx: nx, ny: ny),
    );
  }

  /// Default Seoul City Hall location (`nx: 60, ny: 127`).
  static const KoreaLocation seoul = KoreaLocation(
    grid: GridCoordinate(
      nx: GridCoordinate.seoulNx,
      ny: GridCoordinate.seoulNy,
    ),
    geo: GeoCoordinate(
      latitude: GeoCoordinate.seoulLatitude,
      longitude: GeoCoordinate.seoulLongitude,
    ),
  );

  /// KMA grid coordinate (`nx`, `ny`).
  final GridCoordinate grid;

  /// Original WGS84 coordinate if constructed via [KoreaLocation.fromLatLng].
  final GeoCoordinate? geo;

  /// Convenience getter for KMA grid X (`nx`).
  int get nx => grid.nx;

  /// Convenience getter for KMA grid Y (`ny`).
  int get ny => grid.ny;

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [grid, geo];
}
