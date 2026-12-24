import 'dart:math' as math;

/// Pure mathematical Lambert Conformal Conic (LCC) projection calculator.
///
/// Decoupled from domain coordinate models so it can be reused with any
/// ellipsoid/grid parameter set (e.g. KMA 5km DFS grid).
final class LambertConformalConic {
  factory LambertConformalConic({
    required double earthRadiusKm,
    required double gridSpacingKm,
    required double standardParallel1Deg,
    required double standardParallel2Deg,
    required double originLongitudeDeg,
    required double originLatitudeDeg,
    required double originX,
    required double originY,
  }) {
    final re = earthRadiusKm / gridSpacingKm;
    final slat1 = standardParallel1Deg * _degToRad;
    final slat2 = standardParallel2Deg * _degToRad;
    final oLon = originLongitudeDeg * _degToRad;
    final oLat = originLatitudeDeg * _degToRad;
    final sn = _computeSn(slat1, slat2);
    final sf =
        math.pow(math.tan(math.pi * 0.25 + slat1 * 0.5), sn) *
        math.cos(slat1) /
        sn;
    final ro = re * sf / math.pow(math.tan(math.pi * 0.25 + oLat * 0.5), sn);

    return LambertConformalConic._(
      earthRadiusKm: earthRadiusKm,
      gridSpacingKm: gridSpacingKm,
      standardParallel1Deg: standardParallel1Deg,
      standardParallel2Deg: standardParallel2Deg,
      originLongitudeDeg: originLongitudeDeg,
      originLatitudeDeg: originLatitudeDeg,
      originX: originX,
      originY: originY,
      re: re,
      oLon: oLon,
      sn: sn,
      sf: sf,
      ro: ro,
    );
  }

  const LambertConformalConic._({
    required this.earthRadiusKm,
    required this.gridSpacingKm,
    required this.standardParallel1Deg,
    required this.standardParallel2Deg,
    required this.originLongitudeDeg,
    required this.originLatitudeDeg,
    required this.originX,
    required this.originY,
    required double re,
    required double oLon,
    required double sn,
    required double sf,
    required double ro,
  }) : _re = re,
       _oLon = oLon,
       _sn = sn,
       _sf = sf,
       _ro = ro;

  static const double _degToRad = math.pi / 180.0;
  static const double _radToDeg = 180.0 / math.pi;

  final double earthRadiusKm;
  final double gridSpacingKm;
  final double standardParallel1Deg;
  final double standardParallel2Deg;
  final double originLongitudeDeg;
  final double originLatitudeDeg;
  final double originX;
  final double originY;

  final double _re;
  final double _oLon;
  final double _sn;
  final double _sf;
  final double _ro;

  static double _computeSn(double slat1, double slat2) =>
      math.log(math.cos(slat1) / math.cos(slat2)) /
      math.log(
        math.tan(math.pi * 0.25 + slat2 * 0.5) /
            math.tan(math.pi * 0.25 + slat1 * 0.5),
      );

  /// Forward projection: geographic `(latitude, longitude)` in degrees -> projected `(x, y)`.
  ({double x, double y}) forward({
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

    return (
      x: ra * math.sin(theta) + originX,
      y: _ro - ra * math.cos(theta) + originY,
    );
  }

  /// Inverse projection: projected `(x, y)` -> geographic `(latitude, longitude)` in degrees.
  ({double latitude, double longitude}) inverse({
    required double x,
    required double y,
  }) {
    final xn = x - originX;
    final yn = _ro - (y - originY);
    var ra = math.sqrt(xn * xn + yn * yn);
    if (_sn < 0.0) ra = -ra;

    final alat =
        2.0 * math.atan(math.pow(_re * _sf / ra, 1.0 / _sn)) - math.pi * 0.5;

    final theta = switch ((xn.abs() <= 0.0, yn.abs() <= 0.0)) {
      (true, _) => 0.0,
      (_, true) => xn < 0.0 ? -math.pi * 0.5 : math.pi * 0.5,
      _ => math.atan2(xn, yn),
    };

    final alon = theta / _sn + _oLon;
    return (latitude: alat * _radToDeg, longitude: alon * _radToDeg);
  }
}
