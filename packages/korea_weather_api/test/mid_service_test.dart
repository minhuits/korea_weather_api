import 'package:test/test.dart';

import 'package:korea_weather_api/korea_weather_api.dart';

final class _FakeHttpClient implements DataPortalClient {
  _FakeHttpClient(this._handler);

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
  group('MidTermForecastService', () {
    test(
      'fetches and parses MidOutlookItem JSON response (getMidFcst)',
      () async {
        final fakeHttp = _FakeHttpClient(
          (_) async => DataPortalRawResponse.make(
            statusCode: 200,
            body: '''
          {
            "response": {
              "header": {"resultCode": "00", "resultMsg": "NORMAL_SERVICE"},
              "body": {
                "dataType": "JSON",
                "items": {
                  "item": [
                    {"wfSv": "○ (하늘상태) 이번 예보기간에는 전국이 대체로 맑겠습니다."}
                  ]
                },
                "pageNo": 1,
                "numOfRows": 10,
                "totalCount": 1
              }
            }
          }
          ''',
          ),
        );

        final client = KoreaWeatherClient(
          serviceKey: 'test-key',
          client: fakeHttp,
        );

        final result = await client.midTerm
            .findOutlookByStation(
              stationId: '108',
              baseTime: WeatherBaseTime.exact(DateTime(2026, 12, 24, 6, 0)),
            )
            .run();

        expect(fakeHttp.lastUri?.path, KmaApiConfig.midTermOutlookPath);
        expect(fakeHttp.lastUri?.queryParameters['stnId'], '108');
        expect(fakeHttp.lastUri?.queryParameters['tmFc'], '202612240600');

        result.match((err) => fail('Expected Right, got Left($err)'), (res) {
          expect(res.items, hasLength(1));
          expect(res.items.first.summary, contains('대체로 맑겠습니다'));
        });
      },
    );

    test(
      'fetches and parses MidLandItem JSON and converts to daily forecasts',
      () async {
        final fakeHttp = _FakeHttpClient(
          (_) async => DataPortalRawResponse.make(
            statusCode: 200,
            body: '''
          {
            "response": {
              "header": {"resultCode": "00", "resultMsg": "NORMAL_SERVICE"},
              "body": {
                "dataType": "JSON",
                "items": {
                  "item": [
                    {
                      "regId": "11B00000",
                      "rnSt4Am": 20,
                      "rnSt4Pm": 30,
                      "rnSt5Am": 10,
                      "rnSt5Pm": 10,
                      "rnSt6Am": 0,
                      "rnSt6Pm": 0,
                      "rnSt7Am": 20,
                      "rnSt7Pm": 40,
                      "rnSt8": 30,
                      "rnSt9": 20,
                      "rnSt10": 10,
                      "wf4Am": "구름많음",
                      "wf4Pm": "흐림",
                      "wf8": "맑음"
                    }
                  ]
                },
                "pageNo": 1,
                "numOfRows": 10,
                "totalCount": 1
              }
            }
          }
          ''',
          ),
        );

        final client = KoreaWeatherClient(
          serviceKey: 'test-key',
          client: fakeHttp,
        );

        final result = await client.midTerm
            .findLandByRegion(
              regionId: '11B00000',
              baseTime: WeatherBaseTime.exact(DateTime(2026, 12, 24, 18, 0)),
            )
            .run();

        expect(fakeHttp.lastUri?.queryParameters['regId'], '11B00000');
        expect(fakeHttp.lastUri?.queryParameters['tmFc'], '202612241800');

        result.match((err) => fail('Expected Right, got Left($err)'), (res) {
          final days = res.items.first.toDailyForecasts();
          expect(days, hasLength(7)); // 4..10 (day 3 omitted when absent)
          expect(days.first.dayOffset, 4);
          expect(days.first.rainProbabilityAm, 20);
          expect(days.first.weatherAm, '구름많음');
          expect(days.last.dayOffset, 10);
          expect(days.last.rainProbability, 10);
        });
      },
    );

    test(
      'fetches and parses MidTemperatureItem XML (Parker int coercion)',
      () async {
        final fakeHttp = _FakeHttpClient(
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
              <dataType>XML</dataType>
              <items>
                <item>
                  <regId>11B10101</regId>
                  <taMin4>-5</taMin4>
                  <taMax4>3</taMax4>
                  <taMin10>-2</taMin10>
                  <taMax10>6</taMax10>
                </item>
              </items>
              <pageNo>1</pageNo>
              <numOfRows>10</numOfRows>
              <totalCount>1</totalCount>
            </body>
          </response>
          ''',
          ),
        );

        final client = KoreaWeatherClient(
          serviceKey: 'test-key',
          dataType: DataType.xml,
          client: fakeHttp,
        );

        final result = await client.midTerm
            .findTemperatureByRegion(
              regionId: '11B10101',
              baseTime: WeatherBaseTime.exact(DateTime(2026, 12, 24, 6, 0)),
            )
            .run();

        result.match((err) => fail('Expected Right, got Left($err)'), (res) {
          final item = res.items.first;
          expect(item.regionId, '11B10101');
          expect(item.taMin3, isNull);
          expect(item.taMin4, -5);
          expect(item.taMax4, 3);
          final days = item.toDailyForecasts();
          expect(days.first.dayOffset, 4);
          expect(days.first.minTemperature, -5);
          expect(days.last.maxTemperature, 6);
        });
      },
    );

    test(
      'fetches and parses MidSeaItem XML (Parker double coercion)',
      () async {
        final fakeHttp = _FakeHttpClient(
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
              <dataType>XML</dataType>
              <items>
                <item>
                  <regId>12A20000</regId>
                  <wf4Am>구름많음</wf4Am>
                  <wh4AAm>1.0</wh4AAm>
                  <wh4BAm>2.5</wh4BAm>
                  <wh10A>0.5</wh10A>
                  <wh10B>1.5</wh10B>
                </item>
              </items>
              <pageNo>1</pageNo>
              <numOfRows>10</numOfRows>
              <totalCount>1</totalCount>
            </body>
          </response>
          ''',
          ),
        );

        final client = KoreaWeatherClient(
          serviceKey: 'test-key',
          dataType: DataType.xml,
          client: fakeHttp,
        );

        final result = await client.midTerm
            .findSeaByRegion(
              regionId: '12A20000',
              baseTime: WeatherBaseTime.exact(DateTime(2026, 12, 24, 6, 0)),
            )
            .run();

        result.match((err) => fail('Expected Right, got Left($err)'), (res) {
          final days = res.items.first.toDailyForecasts();
          expect(days.first.waveMinAm, 1.0);
          expect(days.first.waveMaxAm, 2.5);
          expect(days.last.waveMax, 1.5);
        });
      },
    );

    test(
      'returns Left(DataPortalException.validation) on blank regId or stnId',
      () async {
        final client = KoreaWeatherClient(
          serviceKey: 'test-key',
          client: _FakeHttpClient(
            (_) async => DataPortalRawResponse.make(statusCode: 200, body: ''),
          ),
        );

        final blankStn = await client.midTerm
            .findOutlookByStation(stationId: '  ')
            .run();
        blankStn.match(
          (err) => expect(err.type, DataPortalErrorType.validation),
          (_) => fail('Expected Left on blank stnId'),
        );

        final blankReg = await client.midTerm
            .findTemperatureByRegion(regionId: '')
            .run();
        blankReg.match(
          (err) => expect(err.type, DataPortalErrorType.validation),
          (_) => fail('Expected Left on blank regId'),
        );
      },
    );

    test(
      'supports both enum and raw String parameters via private bridge and validates conflicts',
      () async {
        var requestCount = 0;
        final fakeHttp = _FakeHttpClient((_) async {
          requestCount++;
          return DataPortalRawResponse.make(
            statusCode: 200,
            body: '''
          {
            "response": {
              "header": {"resultCode": "00", "resultMsg": "NORMAL_SERVICE"},
              "body": {
                "dataType": "JSON",
                "items": {"item": []},
                "pageNo": 1,
                "numOfRows": 10,
                "totalCount": 0
              }
            }
          }
          ''',
          );
        });

        final client = KoreaWeatherClient(
          serviceKey: 'test-key',
          client: fakeHttp,
        );
        final baseTime = WeatherBaseTime.exact(DateTime(2026, 12, 24, 6, 0));

        // Defaults to nationwide ('108') when both omitted
        await client.midTerm
            .findOutlookByStation(baseTime: baseTime)
            .runOrThrow();
        expect(fakeHttp.lastUri?.queryParameters['stnId'], '108');

        // Typed enum parameters directly
        await client.midTerm
            .findOutlookByStation(
              station: MidTermStation.seoulIncheonGyeonggi,
              baseTime: baseTime,
            )
            .runOrThrow();
        expect(fakeHttp.lastUri?.queryParameters['stnId'], '109');

        await client.midTerm
            .findLandByRegion(
              region: MidTermLandRegion.busanUlsanGyeongnam,
              baseTime: baseTime,
            )
            .runOrThrow();
        expect(fakeHttp.lastUri?.queryParameters['regId'], '11H20000');

        await client.midTerm
            .findTemperatureByRegion(
              region: MidTermTemperatureRegion.seoul,
              baseTime: baseTime,
            )
            .runOrThrow();
        expect(fakeHttp.lastUri?.queryParameters['regId'], '11B10101');

        await client.midTerm
            .findSeaByRegion(
              region: MidTermSeaRegion.eastSeaCentral,
              baseTime: baseTime,
            )
            .runOrThrow();
        expect(fakeHttp.lastUri?.queryParameters['regId'], '12C20000');

        final countBeforeErrors = requestCount;

        // Both provided -> Left(validation) without HTTP call
        final bothProvided = await client.midTerm
            .findLandByRegion(
              region: MidTermLandRegion.jeju,
              regionId: '11B00000',
            )
            .run();
        bothProvided.match(
          (err) => expect(err.type, DataPortalErrorType.validation),
          (_) => fail('Expected Left when both region and regionId provided'),
        );

        // Neither provided -> Left(validation) without HTTP call
        final neitherProvided = await client.midTerm.findLandByRegion().run();
        neitherProvided.match(
          (err) => expect(err.type, DataPortalErrorType.validation),
          (_) =>
              fail('Expected Left when neither region nor regionId provided'),
        );

        // Explicit empty stationId must not silently fall back to '108'
        final emptyStation = await client.midTerm
            .findOutlookByStation(stationId: '')
            .run();
        emptyStation.match(
          (err) => expect(err.type, DataPortalErrorType.validation),
          (_) => fail('Expected Left on explicit empty stationId'),
        );

        // Both dateTime and baseTime -> Left(validation) without HTTP call
        final timeConflict = await client.midTerm
            .findOutlookByStation(
              dateTime: DateTime(2026, 12, 24, 12, 0),
              baseTime: baseTime,
            )
            .run();
        timeConflict.match(
          (err) => expect(err.type, DataPortalErrorType.validation),
          (_) => fail('Expected Left when both dateTime and baseTime provided'),
        );

        expect(requestCount, countBeforeErrors);

        // dateTime resolves automatically via MidTermSchedule
        await client.midTerm
            .findOutlookByStation(dateTime: DateTime(2026, 12, 24, 12, 0))
            .runOrThrow();
        expect(fakeHttp.lastUri?.queryParameters['tmFc'], '202612240600');

        expect(MidTermStation.fromCode('108'), MidTermStation.nationwide);
        expect(MidTermStation.fromCode('999'), isNull);
        expect(
          MidTermLandRegion.fromCode('11B00000'),
          MidTermLandRegion.seoulIncheonGyeonggi,
        );
        expect(
          MidTermTemperatureRegion.fromCode('11H20201'),
          MidTermTemperatureRegion.busan,
        );
        expect(MidTermSeaRegion.fromCode('12B10500'), MidTermSeaRegion.jejuSea);
      },
    );
  });
}
