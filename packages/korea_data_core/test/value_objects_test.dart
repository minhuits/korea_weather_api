import 'package:test/test.dart';

import 'package:korea_data_core/korea_data_core.dart';

void main() {
  group('korea_data_core Equatable value objects', () {
    test('GeoCoordinate compares latitude and longitude by value', () {
      const a = GeoCoordinate(latitude: 37.56, longitude: 126.98);
      const b = GeoCoordinate(latitude: 37.56, longitude: 126.98);
      const c = GeoCoordinate(latitude: 35.18, longitude: 129.07);

      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
      expect(a, isNot(equals(c)));
    });

    test('GridCoordinate compares nx and ny by value', () {
      const a = GridCoordinate(nx: 60, ny: 127);
      const b = GridCoordinate(nx: 60, ny: 127);
      const c = GridCoordinate(nx: 98, ny: 76);

      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
      expect(a, isNot(equals(c)));
    });

    test('KoreaLocation compares grid and geo by value', () {
      final a = KoreaLocation.fromLatLng();
      final b = KoreaLocation.fromLatLng();
      final c = KoreaLocation.fromGrid(nx: 60, ny: 127);

      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
      expect(a, isNot(equals(c)));
    });

    test('ResponseHeader and PaginationInfo support value equality', () {
      const h1 = ResponseHeader(
        resultCode: '00',
        resultMessage: 'NORMAL_SERVICE',
      );
      const h2 = ResponseHeader(
        resultCode: '00',
        resultMessage: 'NORMAL_SERVICE',
      );
      const p1 = PaginationInfo(pageNo: 1, numOfRows: 10, totalCount: 25);
      const p2 = PaginationInfo(pageNo: 1, numOfRows: 10, totalCount: 25);

      expect(h1, equals(h2));
      expect(p1, equals(p2));
      expect(p1.hasMore, isTrue);
    });

    test('DataPortalResponse compares items list deeply', () {
      const header = ResponseHeader(resultCode: '00', resultMessage: 'OK');
      const pagination = PaginationInfo(
        pageNo: 1,
        numOfRows: 10,
        totalCount: 2,
      );
      final r1 = DataPortalResponse<String>(
        header: header,
        pagination: pagination,
        dataType: DataType.json,
        items: List<String>.of(['a', 'b']),
      );
      final r2 = DataPortalResponse<String>(
        header: header,
        pagination: pagination,
        dataType: DataType.json,
        items: List<String>.of(['a', 'b']),
      );
      final r3 = DataPortalResponse<String>(
        header: header,
        pagination: pagination,
        dataType: DataType.json,
        items: List<String>.of(['a', 'c']),
      );

      expect(r1, equals(r2));
      expect(r1.hashCode, equals(r2.hashCode));
      expect(r1, isNot(equals(r3)));
    });

    test('DataPortalRawResponse compares headers map deeply', () {
      final a = const DataPortalRawResponse(
        statusCode: 200,
        body: '{}',
        headers: {'content-type': 'application/json'},
      );
      final b = const DataPortalRawResponse(
        statusCode: 200,
        body: '{}',
        headers: {'content-type': 'application/json'},
      );
      final c = const DataPortalRawResponse(
        statusCode: 200,
        body: '{}',
        headers: {'content-type': 'application/xml'},
      );

      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
      expect(a, isNot(equals(c)));
    });
  });
}
