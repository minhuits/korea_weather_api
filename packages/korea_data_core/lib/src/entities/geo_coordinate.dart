import 'package:equatable/equatable.dart';

import 'package:korea_data_core/src/index.dart' show DataPortalException;

/// WGS84 geographic coordinate (latitude / longitude in decimal degrees).
final class GeoCoordinate extends Equatable {
  const GeoCoordinate({required this.latitude, required this.longitude});

  /// Default Seoul City Hall latitude (`37.5635694`).
  static const double seoulLatitude = 37.5635694;

  /// Default Seoul City Hall longitude (`126.9800083`).
  static const double seoulLongitude = 126.9800083;

  static const double _minLatitude = -90.0;
  static const double _maxLatitude = 90.0;
  static const double _minLongitude = -180.0;
  static const double _maxLongitude = 180.0;

  /// Creates a validated [GeoCoordinate] (defaults to Seoul City Hall).
  ///
  /// Throws [DataPortalException] (`DataPortalErrorType.validation`) when out of range.
  factory GeoCoordinate.validated({
    double latitude = seoulLatitude,
    double longitude = seoulLongitude,
  }) {
    if (!latitude.isFinite ||
        latitude < _minLatitude ||
        latitude > _maxLatitude) {
      throw DataPortalException.validation(
        'latitude must be between $_minLatitude and $_maxLatitude.',
        value: latitude,
      );
    }
    if (!longitude.isFinite ||
        longitude < _minLongitude ||
        longitude > _maxLongitude) {
      throw DataPortalException.validation(
        'longitude must be between $_minLongitude and $_maxLongitude.',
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
  bool get stringify => true;

  @override
  List<Object?> get props => [latitude, longitude];
}
