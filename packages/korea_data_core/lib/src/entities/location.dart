import 'package:korea_data_core/src/index.dart'
    show GeoCoordinate, GridConverter, GridCoordinate;

/// Domain-neutral Korean location model supporting both WGS84 latitude/longitude
/// and KMA DFS grid (`nx`, `ny`) coordinates.
final class KoreaLocation {
  const KoreaLocation({required this.grid, this.geo});

  /// Creates a [KoreaLocation] from WGS84 [latitude] & [longitude] (defaults to Seoul),
  /// automatically validating and computing the corresponding KMA [GridCoordinate].
  factory KoreaLocation.fromLatLng({
    double latitude = 37.5635694,
    double longitude = 126.9800083,
  }) {
    final geo = GeoCoordinate.validated(
      latitude: latitude,
      longitude: longitude,
    );
    final grid = GridConverter.fromGeo(geo);
    return KoreaLocation(grid: grid, geo: geo);
  }

  /// Creates a [KoreaLocation] directly from validated KMA grid coordinates
  /// (defaults to Seoul `nx: 60, ny: 127`).
  factory KoreaLocation.grid({int nx = 60, int ny = 127}) {
    return KoreaLocation(
      grid: GridCoordinate.validated(nx: nx, ny: ny),
    );
  }

  /// Default Seoul City Hall location (`nx: 60, ny: 127`).
  static const KoreaLocation seoul = KoreaLocation(
    grid: GridCoordinate(nx: 60, ny: 127),
    geo: GeoCoordinate(latitude: 37.5635694, longitude: 126.9800083),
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
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is KoreaLocation && grid == other.grid && geo == other.geo;

  @override
  int get hashCode => Object.hash(grid, geo);

  @override
  String toString() => 'KoreaLocation(grid: $grid, geo: $geo)';
}
