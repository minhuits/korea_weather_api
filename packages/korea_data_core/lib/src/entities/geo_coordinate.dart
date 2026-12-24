import 'package:zard/zard.dart';

import 'package:korea_data_core/src/index.dart' show KoreaDataException;

/// WGS84 geographic coordinate (latitude / longitude in decimal degrees).
final class GeoCoordinate {
  const GeoCoordinate({required this.latitude, required this.longitude});

  static final _latSchema = z.double()
      .min(-90.0, message: 'latitude must be >= -90')
      .max(90.0, message: 'latitude must be <= 90');

  static final _lngSchema = z.double()
      .min(-180.0, message: 'longitude must be >= -180')
      .max(180.0, message: 'longitude must be <= 180');

  /// Default Seoul City Hall latitude (`37.5635694`).
  static const double seoulLatitude = 37.5635694;

  /// Default Seoul City Hall longitude (`126.9800083`).
  static const double seoulLongitude = 126.9800083;

  /// Creates a `zard`-validated [GeoCoordinate] (defaults to Seoul City Hall).
  ///
  /// Throws [KoreaDataException] (`KoreaDataErrorType.validation`) when out of range.
  factory GeoCoordinate.validated({
    double latitude = seoulLatitude,
    double longitude = seoulLongitude,
  }) {
    final latResult = _latSchema.safeParse(latitude);
    if (!latResult.success) {
      throw KoreaDataException.validation(
        latResult.error?.issues.firstOrNull?.message ?? 'Invalid latitude.',
        value: latitude,
      );
    }
    final lngResult = _lngSchema.safeParse(longitude);
    if (!lngResult.success) {
      throw KoreaDataException.validation(
        lngResult.error?.issues.firstOrNull?.message ?? 'Invalid longitude.',
        value: longitude,
      );
    }
    return GeoCoordinate(latitude: latitude, longitude: longitude);
  }

  /// Seoul City Hall default coordinate (`37.5635694, 126.9800083`).
  factory GeoCoordinate.seoul() =>
      const GeoCoordinate(latitude: seoulLatitude, longitude: seoulLongitude);

  /// Latitude in degrees (`-90.0` to `90.0`).
  final double latitude;

  /// Longitude in degrees (`-180.0` to `180.0`).
  final double longitude;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GeoCoordinate &&
          latitude == other.latitude &&
          longitude == other.longitude;

  @override
  int get hashCode => Object.hash(latitude, longitude);

  @override
  String toString() =>
      'GeoCoordinate(latitude: $latitude, longitude: $longitude)';
}
