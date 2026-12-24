import 'package:test/test.dart';

import 'package:korea_data_core/korea_data_core.dart';

void main() {
  group('KmaGrid & KoreaLocation', () {
    test('converts Seoul City Hall lat/lng to (60, 127)', () {
      final grid = GeoCoordinate.validated(
        latitude: 37.56356944444444,
        longitude: 126.98000833333333,
      ).toGrid();
      expect(grid, GridCoordinate.seoul());
    });

    test('converts Busan Haeundae lat/lng to (99, 75)', () {
      final location = KoreaLocation.fromLatLng(
        latitude: 35.1631,
        longitude: 129.1635,
      );
      expect(location.nx, 99);
      expect(location.ny, 75);
      expect(location.geo?.latitude, 35.1631);
    });

    test('converts Jeju City lat/lng to (53, 38)', () {
      final grid = GeoCoordinate.validated(
        latitude: 33.4996,
        longitude: 126.5312,
      ).toGrid();
      expect(grid.nx, 53);
      expect(grid.ny, 38);
    });

    test('round-trips grid to geo via functional extensions', () {
      final geo = GridCoordinate.seoul().toGeo();
      expect(geo.latitude, closeTo(37.56, 0.1));
      expect(geo.longitude, closeTo(126.98, 0.1));
      expect(geo.toGrid(), GridCoordinate.seoul());
    });

    test('validates out-of-range coordinates with DataPortalException', () {
      expect(
        () => GeoCoordinate.validated(latitude: 100.0, longitude: 127.0),
        throwsA(
          isA<DataPortalException>().having(
            (e) => e.type,
            'type',
            DataPortalErrorType.validation,
          ),
        ),
      );
      expect(
        () => KoreaLocation.fromGrid(nx: 0, ny: 127),
        throwsA(
          isA<DataPortalException>().having(
            (e) => e.type,
            'type',
            DataPortalErrorType.validation,
          ),
        ),
      );
    });
  });
}
