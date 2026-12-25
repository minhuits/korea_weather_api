import 'package:test/test.dart';

import 'package:korea_data_core/korea_data_core.dart';

final class _StubHttpClient implements DataPortalClient {
  _StubHttpClient(this._handler);

  final Future<DataPortalRawResponse> Function(Uri uri, Duration? timeout)
  _handler;
  Uri? lastUri;
  Duration? lastTimeout;

  @override
  Future<DataPortalRawResponse> request(
    Uri uri, {
    Map<String, String>? headers,
    Duration? timeout,
  }) {
    lastUri = uri;
    lastTimeout = timeout;
    return _handler(uri, timeout);
  }

  @override
  void close() {}
}

void main() {
  group('DataPortalGateway', () {
    test(
      'builds HTTPS URI, forwards timeout, and parses JSON response',
      () async {
        final client = _StubHttpClient(
          (_, _) async => const DataPortalRawResponse(
            statusCode: 200,
            body:
                '{"response":{"header":{"resultCode":"00","resultMsg":"NORMAL_SERVICE"},'
                '"body":{"dataType":"JSON","items":{"item":[{"name":"seoul"}]},'
                '"pageNo":1,"numOfRows":10,"totalCount":1}}}',
          ),
        );

        final gateway = DataPortalGateway(
          client: client,
          timeout: const Duration(seconds: 15),
        );

        final result = await gateway
            .fetch<String>(
              path: '/test/endpoint',
              dataType: DataType.json,
              buildQuery: () => {'serviceKey': 'abc', 'pageNo': '1'},
              fromMap: (map) => map['name'] as String,
            )
            .run();

        expect(client.lastUri?.scheme, equals('https'));
        expect(client.lastUri?.host, equals(DataPortalConfig.host));
        expect(client.lastUri?.path, equals('/test/endpoint'));
        expect(client.lastUri?.queryParameters['pageNo'], equals('1'));
        expect(client.lastTimeout, equals(const Duration(seconds: 15)));

        result.match((error) => fail('Expected Right, got Left($error)'), (
          response,
        ) {
          expect(response.items, equals(['seoul']));
          expect(response.pagination.totalCount, equals(1));
        });
      },
    );

    test('maps non-2xx HTTP response to DataPortalErrorType.http', () async {
      final client = _StubHttpClient(
        (_, _) async =>
            const DataPortalRawResponse(statusCode: 503, body: 'Unavailable'),
      );
      final gateway = DataPortalGateway(client: client);

      final result = await gateway
          .fetch<Map<String, dynamic>>(
            path: '/test/endpoint',
            dataType: DataType.json,
            buildQuery: () => const {},
            fromMap: (map) => map,
          )
          .run();

      result.match((error) {
        expect(error.type, equals(DataPortalErrorType.http));
        expect(error.statusCode, equals(503));
      }, (_) => fail('Expected Left'));
    });

    test(
      'maps DataPortalException thrown in buildQuery to Left without calling HTTP',
      () async {
        var called = false;
        final client = _StubHttpClient((_, _) async {
          called = true;
          return const DataPortalRawResponse(statusCode: 200, body: '');
        });
        final gateway = DataPortalGateway(client: client);

        final result = await gateway
            .fetch<Map<String, dynamic>>(
              path: '/test/endpoint',
              dataType: DataType.json,
              buildQuery: () =>
                  throw DataPortalException.validation('bad query'),
              fromMap: (map) => map,
            )
            .run();

        expect(called, isFalse);
        result.match((error) {
          expect(error.type, equals(DataPortalErrorType.validation));
        }, (_) => fail('Expected Left'));
      },
    );

    test(
      'maps unexpected Exception from httpClient to DataPortalErrorType.network',
      () async {
        final client = _StubHttpClient(
          (_, _) async => throw const FormatException('socket broken'),
        );
        final gateway = DataPortalGateway(client: client);

        final result = await gateway
            .fetch<Map<String, dynamic>>(
              path: '/test/endpoint',
              dataType: DataType.json,
              buildQuery: () => const {},
              fromMap: (map) => map,
            )
            .run();

        result.match((error) {
          expect(error.type, equals(DataPortalErrorType.network));
        }, (_) => fail('Expected Left'));
      },
    );

    test('never swallows Dart Error thrown in buildQuery', () async {
      final client = _StubHttpClient(
        (_, _) async => const DataPortalRawResponse(statusCode: 200, body: ''),
      );
      final gateway = DataPortalGateway(client: client);

      expect(
        () => gateway
            .fetch<Map<String, dynamic>>(
              path: '/test/endpoint',
              dataType: DataType.json,
              buildQuery: () => throw StateError('programmer bug'),
              fromMap: (map) => map,
            )
            .run(),
        throwsA(isA<StateError>()),
      );
    });

    test('runOrThrow returns response on Right', () async {
      final client = _StubHttpClient(
        (_, _) async => const DataPortalRawResponse(
          statusCode: 200,
          body:
              '{"response":{"header":{"resultCode":"00","resultMsg":"NORMAL_SERVICE"},'
              '"body":{"dataType":"JSON","items":{"item":[{"name":"busan"}]},'
              '"pageNo":1,"numOfRows":10,"totalCount":1}}}',
        ),
      );
      final gateway = DataPortalGateway(client: client);

      final response = await gateway
          .fetch<String>(
            path: '/test/endpoint',
            dataType: DataType.json,
            buildQuery: () => const {'pageNo': '1'},
            fromMap: (map) => map['name'] as String,
          )
          .runOrThrow();

      expect(response.items, equals(['busan']));
    });

    test('runOrThrow throws DataPortalException on Left', () async {
      final client = _StubHttpClient(
        (_, _) async =>
            const DataPortalRawResponse(statusCode: 500, body: 'Server Error'),
      );
      final gateway = DataPortalGateway(client: client);

      await expectLater(
        () => gateway
            .fetch<Map<String, dynamic>>(
              path: '/test/endpoint',
              dataType: DataType.json,
              buildQuery: () => const {},
              fromMap: (map) => map,
            )
            .runOrThrow(),
        throwsA(
          isA<DataPortalException>().having(
            (e) => e.type,
            'type',
            DataPortalErrorType.http,
          ),
        ),
      );
    });
  });
}
