import 'dart:math' as math;

import 'geo_coordinate.dart';
import 'grid_coordinate.dart';

/// Lambert Conformal Conic (LCC) projection converter between WGS84
/// [GeoCoordinate] (`latitude`, `longitude`) and KMA [GridCoordinate] (`nx`, `ny`).
///
/// Projection constants are precomputed once and cached statically.
abstract final class GridConverter {
  static const double _earthRadiusKm = 6371.00877;
  static const double _gridSpacingKm = 5.0;
  static const double _slat1Deg = 30.0;
  static const double _slat2Deg = 60.0;
  static const double _oLonDeg = 126.0;
  static const double _oLatDeg = 38.0;
  static const double _xo = 210.0 / _gridSpacingKm; // 42.0
  static const double _yo = 675.0 / _gridSpacingKm; // 135.0

  static const double _degToRad = math.pi / 180.0;
  static const double _radToDeg = 180.0 / math.pi;

  static final double _re = _earthRadiusKm / _gridSpacingKm;
  static final double _slat1 = _slat1Deg * _degToRad;
  static final double _slat2 = _slat2Deg * _degToRad;
  static final double _oLon = _oLonDeg * _degToRad;
  static final double _oLat = _oLatDeg * _degToRad;

  static final double _sn =
      math.log(math.cos(_slat1) / math.cos(_slat2)) /
      math.log(
        math.tan(math.pi * 0.25 + _slat2 * 0.5) /
            math.tan(math.pi * 0.25 + _slat1 * 0.5),
      );

  static final double _sf =
      math.pow(math.tan(math.pi * 0.25 + _slat1 * 0.5), _sn) *
      math.cos(_slat1) /
      _sn;

  static final double _ro =
      _re * _sf / math.pow(math.tan(math.pi * 0.25 + _oLat * 0.5), _sn);

  /// Converts WGS84 [latitude] & [longitude] into a KMA [GridCoordinate].
  static GridCoordinate toGrid({
    required double latitude,
    required double longitude,
  }) {
    final ra =
        _re *
        _sf /
        math.pow(math.tan(math.pi * 0.25 + latitude * _degToRad * 0.5), _sn);
    var theta = longitude * _degToRad - _oLon;
    if (theta > math.pi) theta -= 2.0 * math.pi;
    if (theta < -math.pi) theta += 2.0 * math.pi;
    theta *= _sn;

    final nx = (ra * math.sin(theta) + _xo + 1.5).floor();
    final ny = (_ro - ra * math.cos(theta) + _yo + 1.5).floor();

    return GridCoordinate.validated(nx: nx, ny: ny);
  }

  /// Converts a [GeoCoordinate] into a KMA [GridCoordinate].
  static GridCoordinate fromGeo(GeoCoordinate geo) =>
      toGrid(latitude: geo.latitude, longitude: geo.longitude);

  /// Converts a KMA [GridCoordinate] back into an approximate WGS84 [GeoCoordinate].
  static GeoCoordinate toGeo(GridCoordinate grid) {
    final xn = grid.nx - _xo - 1.0;
    final yn = _ro - (grid.ny - _yo - 1.0);
    var ra = math.sqrt(xn * xn + yn * yn);
    if (_sn < 0.0) ra = -ra;

    final alat =
        2.0 * math.atan(math.pow(_re * _sf / ra, 1.0 / _sn)) - math.pi * 0.5;

    final double theta;
    if (xn.abs() <= 0.0) {
      theta = 0.0;
    } else if (yn.abs() <= 0.0) {
      theta = xn < 0.0 ? -math.pi * 0.5 : math.pi * 0.5;
    } else {
      theta = math.atan2(xn, yn);
    }

    final alon = theta / _sn + _oLon;
    return GeoCoordinate.validated(
      latitude: alat * _radToDeg,
      longitude: alon * _radToDeg,
    );
  }
}

/// Functional conversion extensions on [GeoCoordinate].
extension GeoCoordinateX on GeoCoordinate {
  /// Converts this WGS84 coordinate to a KMA [GridCoordinate].
  GridCoordinate toGrid() => GridConverter.fromGeo(this);
}

/// Functional conversion extensions on [GridCoordinate].
extension GridCoordinateX on GridCoordinate {
  /// Converts this KMA grid coordinate back to an approximate [GeoCoordinate].
  GeoCoordinate toGeo() => GridConverter.toGeo(this);
}
