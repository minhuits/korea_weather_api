import 'package:korea_data_core/src/index.dart'
    show GeoCoordinate, GridCoordinate, LambertConformalConic;

/// Private KMA DFS (5km) domain coordinate converter between WGS84
/// [GeoCoordinate] and KMA [GridCoordinate] (`nx`, `ny`).
///
/// Delegates mathematical projection to [LambertConformalConic] and handles
/// KMA grid offset/rounding and domain validation.
abstract final class _KmaGrid {
  /// KMA grid cell rounding offset (`+1.5` before floor -> 1-indexed cell).
  static const double _gridRoundingOffset = 1.5;

  /// KMA grid 1-indexed origin offset subtracted during inverse projection.
  static const double _gridOriginIndexOffset = 1.0;

  static final LambertConformalConic _kmaProjection = LambertConformalConic(
    earthRadiusKm: 6371.00877,
    gridSpacingKm: 5.0,
    standardParallel1Deg: 30.0,
    standardParallel2Deg: 60.0,
    originLongitudeDeg: 126.0,
    originLatitudeDeg: 38.0,
    originX: 210.0 / 5.0,
    originY: 675.0 / 5.0,
  );

  /// Converts WGS84 [latitude] & [longitude] into a validated KMA [GridCoordinate].
  static GridCoordinate fromLatLng({
    required double latitude,
    required double longitude,
  }) {
    final (:x, :y) = _kmaProjection.forward(
      latitude: latitude,
      longitude: longitude,
    );
    return GridCoordinate.validated(
      nx: (x + _gridRoundingOffset).floor(),
      ny: (y + _gridRoundingOffset).floor(),
    );
  }

  /// Converts a [GeoCoordinate] into a KMA [GridCoordinate].
  static GridCoordinate fromGeo(GeoCoordinate geo) =>
      fromLatLng(latitude: geo.latitude, longitude: geo.longitude);

  /// Converts a KMA [GridCoordinate] back into an approximate WGS84 [GeoCoordinate].
  static GeoCoordinate toGeo(GridCoordinate grid) {
    final (:latitude, :longitude) = _kmaProjection.inverse(
      x: grid.nx - _gridOriginIndexOffset,
      y: grid.ny - _gridOriginIndexOffset,
    );
    return GeoCoordinate.validated(latitude: latitude, longitude: longitude);
  }
}

/// Functional conversion extension interface on [GeoCoordinate].
extension GeoCoordinateX on GeoCoordinate {
  /// Converts this WGS84 coordinate to a KMA [GridCoordinate].
  GridCoordinate toGrid() => _KmaGrid.fromGeo(this);
}

/// Functional conversion extension interface on [GridCoordinate].
extension GridCoordinateX on GridCoordinate {
  /// Converts this KMA grid coordinate back to an approximate [GeoCoordinate].
  GeoCoordinate toGeo() => _KmaGrid.toGeo(this);
}
