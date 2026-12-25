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
  group('AirPollutionService', () {
    test(
      'findByStation parses direct JSON List items and handles "-" missing values',
      () async {
        final fakeClient = _FakeClient(
          (_) async => DataPortalRawResponse.make(
            statusCode: 200,
            body: '''
            {
              "response": {
                "header": {"resultCode": "00", "resultMsg": "NORMAL_SERVICE"},
                "body": {
                  "totalCount": 1,
                  "items": [
                    {
                      "dataTime": "2026-12-24 14:00",
                      "mangName": "도시대기",
                      "pm10Value": "42",
                      "pm25Value": "-",
                      "khaiValue": "65",
                      "so2Value": "-",
                      "coValue": "0.5",
                      "o3Value": "0.031",
                      "no2Value": "0.024",
                      "pm10Grade": "2",
                      "pm25Grade": null,
                      "khaiGrade": "2"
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

        final result = await client.airPollution
            .findByStation(stationName: '종로구')
            .run();

        expect(fakeClient.lastUri?.path, AirKoreaApiConfig.stationRealtimePath);
        expect(fakeClient.lastUri?.queryParameters['returnType'], 'json');
        expect(fakeClient.lastUri?.queryParameters['stationName'], '종로구');
        expect(fakeClient.lastUri?.queryParameters['dataTerm'], 'DAILY');
        expect(fakeClient.lastUri?.queryParameters['ver'], '1.3');

        result.match((error) => fail('Expected Right, got Left($error)'), (
          response,
        ) {
          expect(response.items, hasLength(1));
          final item = response.items.first;
          expect(item.dataTime, '2026-12-24 14:00');
          expect(item.networkName, '도시대기');
          expect(item.pm10, 42);
          expect(item.pm25, isNull);
          expect(item.khai, 65);
          expect(item.so2, isNull);
          expect(item.co, 0.5);
          expect(item.o3, 0.031);
          expect(item.no2, 0.024);
          expect(item.pm10Grade, AirQualityGrade.moderate);
          expect(item.pm25Grade, isNull);
          expect(item.khaiGrade, AirQualityGrade.moderate);
        });
      },
    );

    test('findBySido parses XML response via xml2json Parker', () async {
      final fakeClient = _FakeClient(
        (_) async => DataPortalRawResponse.make(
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
                  <sidoName>서울</sidoName>
                  <stationName>종로구</stationName>
                  <dataTime>2026-12-24 14:00</dataTime>
                  <pm10Value>28</pm10Value>
                  <pm25Value>14</pm25Value>
                  <pm10Grade>1</pm10Grade>
                  <pm25Grade>1</pm25Grade>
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

      final result = await client.airPollution.findBySido(sidoName: '서울').run();

      expect(fakeClient.lastUri?.path, AirKoreaApiConfig.sidoRealtimePath);
      expect(fakeClient.lastUri?.queryParameters['returnType'], 'xml');
      expect(fakeClient.lastUri?.queryParameters['sidoName'], '서울');
      expect(fakeClient.lastUri?.queryParameters['ver'], '1.0');

      result.match((error) => fail('Expected Right, got Left($error)'), (
        response,
      ) {
        expect(response.items, hasLength(1));
        final item = response.items.first;
        expect(item.sidoName, '서울');
        expect(item.stationName, '종로구');
        expect(item.pm10, 28);
        expect(item.pm25, 14);
        expect(item.pm10Grade, AirQualityGrade.good);
      });
    });

    test(
      'findAllForecasts formats yyyy-MM-dd searchDate and parses regionalGrades',
      () async {
        final fakeClient = _FakeClient(
          (_) async => DataPortalRawResponse.make(
            statusCode: 200,
            body: '''
            {
              "response": {
                "header": {"resultCode": "00", "resultMsg": "NORMAL_SERVICE"},
                "body": {
                  "totalCount": 1,
                  "items": [
                    {
                      "dataTime": "2026-12-24 11시 발표",
                      "informCode": "PM10",
                      "informData": "2026-12-24",
                      "informOverall": "전 권역이 보통으로 예상됩니다.",
                      "informCause": "원활한 대기 확산",
                      "informGrade": "서울 : 보통,제주 : 좋음,부산 : 나쁨",
                      "actionKnack": "-"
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

        final result = await client.airPollution
            .findAllForecasts(
              searchDate: DateTime(2026, 12, 24),
              informCode: AirPollutantCode.pm10,
            )
            .run();

        expect(fakeClient.lastUri?.path, AirKoreaApiConfig.airForecastPath);
        expect(fakeClient.lastUri?.queryParameters['searchDate'], '2026-12-24');
        expect(fakeClient.lastUri?.queryParameters['informCode'], 'PM10');

        result.match((error) => fail('Expected Right, got Left($error)'), (
          response,
        ) {
          final item = response.items.first;
          expect(item.forecastDate, '2026-12-24');
          expect(item.actionGuide, isNull);
          expect(item.regionalGrades, {'서울': '보통', '제주': '좋음', '부산': '나쁨'});
        });
      },
    );

    test(
      'returns Left(DataPortalException.validation) on blank stationName or sidoName',
      () async {
        final client = AirKoreaClient(
          serviceKey: 'test-key',
          client: _FakeClient(
            (_) async => DataPortalRawResponse.make(statusCode: 200, body: ''),
          ),
        );

        final stationResult = await client.airPollution
            .findByStation(stationName: '   ')
            .run();
        stationResult.match(
          (error) => expect(error.type, DataPortalErrorType.validation),
          (_) => fail('Expected Left'),
        );

        final sidoResult = await client.airPollution
            .findBySido(sidoName: '')
            .run();
        sidoResult.match(
          (error) => expect(error.type, DataPortalErrorType.validation),
          (_) => fail('Expected Left'),
        );
      },
    );

    test(
      'findBySido supports both AirSido and raw String and validates conflicts',
      () async {
        var requestCount = 0;
        final fakeClient = _FakeClient((_) async {
          requestCount++;
          return DataPortalRawResponse.make(
            statusCode: 200,
            body: '''
            {
              "response": {
                "header": {"resultCode": "00", "resultMsg": "NORMAL_SERVICE"},
                "body": {
                  "totalCount": 0,
                  "items": [],
                  "pageNo": 1,
                  "numOfRows": 100
                }
              }
            }
            ''',
          );
        });

        final client = AirKoreaClient(
          serviceKey: 'test-key',
          client: fakeClient,
        );

        final response = await client.airPollution
            .findBySido(sido: AirSido.seoul)
            .runOrThrow();

        expect(fakeClient.lastUri?.queryParameters['sidoName'], '서울');
        expect(response.items, isEmpty);

        final bothProvided = await client.airPollution
            .findBySido(sido: AirSido.seoul, sidoName: '부산')
            .run();
        bothProvided.match(
          (err) => expect(err.type, DataPortalErrorType.validation),
          (_) => fail('Expected Left when both sido and sidoName provided'),
        );

        final neitherProvided = await client.airPollution.findBySido().run();
        neitherProvided.match(
          (err) => expect(err.type, DataPortalErrorType.validation),
          (_) => fail('Expected Left when neither sido nor sidoName provided'),
        );

        expect(requestCount, 1);
        expect(AirSido.fromName('부산'), AirSido.busan);
        expect(AirSido.fromName('전국'), AirSido.nationwide);
        expect(AirSido.fromName('알수없음'), isNull);
      },
    );
  });
}
