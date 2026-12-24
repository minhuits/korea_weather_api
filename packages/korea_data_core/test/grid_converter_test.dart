import 'package:test/test.dart';

import 'package:korea_data_core/korea_data_core.dart';

void main() {
  group('GridConverter & KoreaLocation', () {
    test('converts Seoul City Hall lat/lng to (60, 127)', () {
      final grid = GridConverter.toGrid(
        latitude: 37.56356944444444,
        longitude: 126.98000833333333,
      );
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
      final grid = GridConverter.toGrid(latitude: 33.4996, longitude: 126.5312);
      expect(grid.nx, 53);
      expect(grid.ny, 38);
    });

    test('round-trips grid to geo via functional extensions', () {
      final geo = GridCoordinate.seoul().toGeo();
      expect(geo.latitude, closeTo(37.56, 0.1));
      expect(geo.longitude, closeTo(126.98, 0.1));
      expect(geo.toGrid(), GridCoordinate.seoul());
    });

    test('validates out-of-range coordinates with KoreaDataException', () {
      expect(
        () => GeoCoordinate.validated(latitude: 100.0, longitude: 127.0),
        throwsA(
          isA<KoreaDataException>().having(
            (e) => e.type,
            'type',
            KoreaDataErrorType.validation,
          ),
        ),
      );
      expect(
        () => KoreaLocation.grid(nx: 0, ny: 127),
        throwsA(
          isA<KoreaDataException>().having(
            (e) => e.type,
            'type',
            KoreaDataErrorType.validation,
          ),
        ),
      );
    });
  });
}
