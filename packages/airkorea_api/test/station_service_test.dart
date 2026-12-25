import 'package:test/test.dart';

import 'package:airkorea_api/airkorea_api.dart';

final class _FakeClient implements DataPortalClient {
  _FakeClient(this._handler);

  final Future<DataPortalRawResponse> Function(Uri uri) _handler;
  Uri? lastUri;

  @override
  Future<DataPortalRawResponse> request(
    Uri uri, {
    Map<String, String>? headers,
    Duration? timeout,
  }) {
    lastUri = uri;
    return _handler(uri);
  }

  @override
  void close() {}
}

void main() {
  group('StationService', () {
    test('findAllNearby parses nearby station list in JSON', () async {
      final fakeClient = _FakeClient(
        (_) async => const DataPortalRawResponse(
          statusCode: 200,
          body: '''
          {
            "response": {
              "header": {"resultCode": "00", "resultMsg": "NORMAL_SERVICE"},
              "body": {
                "totalCount": 1,
                "items": [
                  {
                    "stationName": "강남구",
                    "addr": "서울 강남구 학동로 426",
                    "tm": 0.8
                  }
                ],
                "pageNo": 1,
                "numOfRows": 10
              }
            }
          }
          ''',
        ),
      );

      final client = AirKoreaClient(serviceKey: 'test-key', client: fakeClient);

      final result = await client.station
          .findAllNearby(tmX: 203528.4, tmY: 446431.2)
          .run();

      expect(fakeClient.lastUri?.path, AirKoreaApiConfig.nearbyStationPath);
      expect(fakeClient.lastUri?.queryParameters['returnType'], 'json');
      expect(fakeClient.lastUri?.queryParameters['tmX'], '203528.4');
      expect(fakeClient.lastUri?.queryParameters['tmY'], '446431.2');
      expect(fakeClient.lastUri?.queryParameters['ver'], '1.1');

      result.match((error) => fail('Expected Right, got Left($error)'), (
        response,
      ) {
        final item = response.items.first;
        expect(item.stationName, '강남구');
        expect(item.address, '서울 강남구 학동로 426');
        expect(item.distanceKm, 0.8);
      });
    });

    test(
      'findAll omits null optional filters and parses StationItem',
      () async {
        final fakeClient = _FakeClient(
          (_) async => const DataPortalRawResponse(
            statusCode: 200,
            body: '''
          {
            "response": {
              "header": {"resultCode": "00", "resultMsg": "NORMAL_SERVICE"},
              "body": {
                "totalCount": 1,
                "items": [
                  {
                    "stationName": "종로구",
                    "addr": "서울 종로구 종로35가길 19",
                    "year": "1997",
                    "item": "SO2, CO, O3, NO2, PM10, PM2.5",
                    "mangName": "도시대기",
                    "dmX": "37.572016",
                    "dmY": "127.005008"
                  }
                ],
                "pageNo": 1,
                "numOfRows": 100
              }
            }
          }
          ''',
          ),
        );

        final client = AirKoreaClient(
          serviceKey: 'test-key',
          client: fakeClient,
        );

        final result = await client.station.findAll(address: '서울').run();

        expect(fakeClient.lastUri?.path, AirKoreaApiConfig.stationListPath);
        expect(fakeClient.lastUri?.queryParameters['addr'], '서울');
        expect(
          fakeClient.lastUri?.queryParameters.containsKey('stationName'),
          isFalse,
        );

        result.match((error) => fail('Expected Right, got Left($error)'), (
          response,
        ) {
          final item = response.items.first;
          expect(item.stationName, '종로구');
          expect(item.installedYear, 1997);
          expect(item.latitude, closeTo(37.572, 0.001));
          expect(item.longitude, closeTo(127.005, 0.001));
        });
      },
    );

    test(
      'findTmCoordinateByUmd parses XML response via xml2json Parker',
      () async {
        final fakeClient = _FakeClient(
          (_) async => const DataPortalRawResponse(
            statusCode: 200,
            body: '''
          <?xml version="1.0" encoding="UTF-8"?>
          <response>
            <header>
              <resultCode>00</resultCode>
              <resultMsg>NORMAL_SERVICE</resultMsg>
            </header>
            <body>
              <items>
                <item>
                  <sidoName>서울특별시</sidoName>
                  <sggName>강남구</sggName>
                  <umdName>역삼동</umdName>
                  <tmX>203528.4</tmX>
                  <tmY>446431.2</tmY>
                </item>
              </items>
              <numOfRows>100</numOfRows>
              <pageNo>1</pageNo>
              <totalCount>1</totalCount>
            </body>
          </response>
          ''',
          ),
        );

        final client = AirKoreaClient(
          serviceKey: 'test-key',
          dataType: DataType.xml,
          client: fakeClient,
        );

        final result = await client.station
            .findTmCoordinateByUmd(umdName: '역삼동')
            .run();

        expect(fakeClient.lastUri?.path, AirKoreaApiConfig.tmCoordinatePath);
        expect(fakeClient.lastUri?.queryParameters['returnType'], 'xml');
        expect(fakeClient.lastUri?.queryParameters['umdName'], '역삼동');

        result.match((error) => fail('Expected Right, got Left($error)'), (
          response,
        ) {
          final item = response.items.first;
          expect(item.sidoName, '서울특별시');
          expect(item.sggName, '강남구');
          expect(item.umdName, '역삼동');
          expect(item.tmX, 203528.4);
          expect(item.tmY, 446431.2);
        });
      },
    );

    test(
      'returns Left(DataPortalException.validation) on invalid umdName or non-finite TM coordinates',
      () async {
        final client = AirKoreaClient(
          serviceKey: 'test-key',
          client: _FakeClient(
            (_) async => const DataPortalRawResponse(statusCode: 200, body: ''),
          ),
        );

        final umdResult = await client.station
            .findTmCoordinateByUmd(umdName: ' ')
            .run();
        umdResult.match(
          (error) => expect(error.type, DataPortalErrorType.validation),
          (_) => fail('Expected Left'),
        );

        final nearbyResult = await client.station
            .findAllNearby(tmX: double.nan, tmY: 446431.2)
            .run();
        nearbyResult.match(
          (error) => expect(error.type, DataPortalErrorType.validation),
          (_) => fail('Expected Left'),
        );
      },
    );
  });
}
