import 'package:test/test.dart';

import 'package:korea_weather_api/korea_weather_api.dart';

final class _FakeHttpClient implements DataPortalClient {
  _FakeHttpClient(this._handler);

  final Future<DataPortalRawResponse> Function(Uri uri) _handler;
  Uri? lastUri;
  bool closed = false;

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
  void close() {
    closed = true;
  }
}

void main() {
  group('ShortTermForecastService', () {
    test('fetches and parses UltraShortNowcast JSON response', () async {
      final fakeHttp = _FakeHttpClient(
        (_) async => const DataPortalRawResponse(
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
                      "baseDate": "20261224",
                      "baseTime": "0600",
                      "category": "T1H",
                      "nx": 60,
                      "ny": 127,
                      "obsrValue": "-1.5"
                    }
                  ]
                },
                "pageNo": 1,
                "numOfRows": 100,
                "totalCount": 1
              }
            }
          }
          ''',
        ),
      );

      final client = KoreaWeatherClient(
        serviceKey: 'abc%2B123%2Fkey%3D%3D',
        client: fakeHttp,
      );

      final result = await client.shortTerm
          .findNowcastByLocation(
            location: KoreaLocation.seoul,
            baseTime: WeatherBaseTime.exact(DateTime(2026, 12, 24, 6, 0)),
          )
          .run();

      expect(fakeHttp.lastUri?.queryParameters['serviceKey'], 'abc+123/key==');
      expect(fakeHttp.lastUri?.queryParameters['nx'], '60');
      expect(fakeHttp.lastUri?.queryParameters['ny'], '127');

      result.match((err) => fail('Expected Right, got Left($err)'), (response) {
        expect(response.items, hasLength(1));
        expect(response.items.first.baseDateTime, DateTime(2026, 12, 24, 6, 0));
        expect(response.items.first.weatherCategory, WeatherCategory.t1h);
        expect(response.items.first.numericValue, -1.5);
      });
    });

    test(
      'fetches and parses ShortTermForecast XML response (Parker int coercion)',
      () async {
        final fakeHttp = _FakeHttpClient(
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
              <dataType>XML</dataType>
              <items>
                <item>
                  <baseDate>20261224</baseDate>
                  <baseTime>0500</baseTime>
                  <category>TMP</category>
                  <fcstDate>20261224</fcstDate>
                  <fcstTime>0600</fcstTime>
                  <fcstValue>12</fcstValue>
                  <nx>55</nx>
                  <ny>127</ny>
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
          serviceKey: 'decoded-key',
          dataType: DataType.xml,
          client: fakeHttp,
        );

        final result = await client.shortTerm
            .findForecastByLocation(
              location: KoreaLocation.fromGrid(nx: 55, ny: 127),
              baseTime: WeatherBaseTime.exact(DateTime(2026, 12, 24, 5, 0)),
            )
            .run();

        expect(fakeHttp.lastUri?.queryParameters['dataType'], 'XML');

        result.match((err) => fail('Expected Right, got Left($err)'), (
          response,
        ) {
          expect(response.dataType, DataType.xml);
          expect(response.items, hasLength(1));
          expect(
            response.items.first.baseDateTime,
            DateTime(2026, 12, 24, 5, 0),
          );
          expect(
            response.items.first.forecastDateTime,
            DateTime(2026, 12, 24, 6, 0),
          );
          expect(response.items.first.nx, 55);
          expect(response.items.first.ny, 127);
          expect(response.items.first.numericValue, 12.0);
        });
      },
    );

    test(
      'returns Left(DataPortalException) on HTTP error and API error',
      () async {
        final http500 = _FakeHttpClient(
          (_) async => const DataPortalRawResponse(statusCode: 500, body: ''),
        );
        final client500 = KoreaWeatherClient(
          serviceKey: 'key',
          client: http500,
        );

        final res500 = await client500.shortTerm.findVersionByFileType().run();
        res500.match((err) {
          expect(err.type, DataPortalErrorType.http);
          expect(err.statusCode, 500);
        }, (_) => fail('Expected Left on HTTP 500'));

        final validationRes = await client500.shortTerm
            .findUltraForecastByLocation(pageNo: 0)
            .run();
        validationRes.match(
          (err) => expect(err.type, DataPortalErrorType.validation),
          (_) => fail('Expected Left on invalid pageNo'),
        );

        final throwingHttp = _FakeHttpClient(
          (_) => Future<DataPortalRawResponse>.error(
            Exception('Connection reset'),
          ),
        );
        final networkClient = KoreaWeatherClient(
          serviceKey: 'key',
          client: throwingHttp,
        );
        final networkRes = await networkClient.shortTerm
            .findNowcastByLocation()
            .run();
        networkRes.match(
          (err) => expect(err.type, DataPortalErrorType.network),
          (_) => fail('Expected Left on network error'),
        );

        final badDateHttp = _FakeHttpClient(
          (_) async => const DataPortalRawResponse(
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
                        "baseDate": "99999999",
                        "baseTime": "9999",
                        "category": "T1H",
                        "nx": 60,
                        "ny": 127,
                        "obsrValue": "10"
                      }
                    ]
                  },
                  "pageNo": 1,
                  "numOfRows": 1,
                  "totalCount": 1
                }
              }
            }
            ''',
          ),
        );
        final badDateClient = KoreaWeatherClient(
          serviceKey: 'key',
          client: badDateHttp,
        );
        final parseRes = await badDateClient.shortTerm
            .findNowcastByLocation()
            .run();
        parseRes.match(
          (err) => expect(err.type, DataPortalErrorType.parse),
          (_) => fail('Expected Left on invalid baseDate/baseTime'),
        );
      },
    );

    test(
      'resolves dateTime via auto bridge and rejects both dateTime and baseTime',
      () async {
        var requestCount = 0;
        final fakeHttp = _FakeHttpClient((_) async {
          requestCount++;
          return const DataPortalRawResponse(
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

        await client.shortTerm
            .findForecastByLocation(dateTime: DateTime(2026, 12, 24, 6, 30))
            .runOrThrow();
        expect(fakeHttp.lastUri?.queryParameters['base_date'], '20261224');
        expect(fakeHttp.lastUri?.queryParameters['base_time'], '0500');

        final conflict = await client.shortTerm
            .findForecastByLocation(
              dateTime: DateTime(2026, 12, 24, 6, 30),
              baseTime: WeatherBaseTime.exact(DateTime(2026, 12, 24, 5, 0)),
            )
            .run();
        conflict.match(
          (err) => expect(err.type, DataPortalErrorType.validation),
          (_) => fail('Expected Left when both dateTime and baseTime provided'),
        );
        expect(requestCount, 1);
      },
    );
  });
}
