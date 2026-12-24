import 'package:equatable/equatable.dart';
import 'package:luthor/luthor.dart';

import 'package:korea_data_core/src/index.dart' show DataPortalException;

/// WGS84 geographic coordinate (latitude / longitude in decimal degrees).
final class GeoCoordinate extends Equatable {
  const GeoCoordinate({required this.latitude, required this.longitude});

  /// Default Seoul City Hall latitude (`37.5635694`).
  static const double seoulLatitude = 37.5635694;

  /// Default Seoul City Hall longitude (`126.9800083`).
  static const double seoulLongitude = 126.9800083;

  static final _latValidator = l.double()
      .min(-90.0, message: 'latitude must be >= -90')
      .max(90.0, message: 'latitude must be <= 90')
      .required();

  static final _lngValidator = l.double()
      .min(-180.0, message: 'longitude must be >= -180')
      .max(180.0, message: 'longitude must be <= 180')
      .required();

  /// Creates a `luthor`-validated [GeoCoordinate] (defaults to Seoul City Hall).
  ///
  /// Throws [DataPortalException] (`DataPortalErrorType.validation`) when out of range.
  factory GeoCoordinate.validated({
    double latitude = seoulLatitude,
    double longitude = seoulLongitude,
  }) {
    if (!latitude.isFinite) {
      throw DataPortalException.validation(
        'latitude must be a finite number.',
        value: latitude,
      );
    }
    if (_latValidator.validate(latitude) case ValidationFailure(
      :final messages,
    )) {
      throw DataPortalException.validation(
        messages.firstOrNull ?? 'Invalid latitude.',
        value: latitude,
      );
    }
    if (!longitude.isFinite) {
      throw DataPortalException.validation(
        'longitude must be a finite number.',
        value: longitude,
      );
    }
    if (_lngValidator.validate(longitude) case ValidationFailure(
      :final messages,
    )) {
      throw DataPortalException.validation(
        messages.firstOrNull ?? 'Invalid longitude.',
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
