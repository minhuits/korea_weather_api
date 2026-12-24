import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:test/test.dart';

import 'package:korea_data_core/korea_data_core.dart';

final class _FakeDioAdapter implements HttpClientAdapter {
  _FakeDioAdapter(this._handler);

  final Future<ResponseBody> Function(RequestOptions options) _handler;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) => _handler(options);

  @override
  void close({bool force = false}) {}
}

void main() {
  group('DioDataPortalClient', () {
    test(
      'returns DataPortalRawResponse and redacts serviceKey in logs',
      () async {
        final logs = <String>[];
        final dio = Dio()
          ..httpClientAdapter = _FakeDioAdapter(
            (_) async => ResponseBody.fromString(
              '{"ok":true}',
              200,
              headers: {
                Headers.contentTypeHeader: ['application/json'],
              },
            ),
          );

        final client = DioDataPortalClient(dio: dio, onLog: logs.add);
        final uri = Uri.https('apis.data.go.kr', '/test', {
          'serviceKey': 'super-secret',
          'pageNo': '1',
        });

        final res = await client.request(uri);

        expect(res.statusCode, 200);
        expect(res.body, '{"ok":true}');
        expect(res.headers[Headers.contentTypeHeader], 'application/json');
        expect(logs.first, contains('serviceKey=REDACTED'));
        expect(logs.first, isNot(contains('super-secret')));
      },
    );

    test(
      'maps HTTP 500 DioException via DioGuardException to http error',
      () async {
        final dio = Dio()
          ..httpClientAdapter = _FakeDioAdapter(
            (_) async => ResponseBody.fromString('Internal Error', 500),
          );

        final client = DioDataPortalClient(dio: dio);
        final uri = Uri.https('apis.data.go.kr', '/fail');

        await expectLater(
          () => client.request(uri),
          throwsA(
            isA<DataPortalException>()
                .having((e) => e.type, 'type', DataPortalErrorType.http)
                .having((e) => e.statusCode, 'statusCode', 500),
          ),
        );
      },
    );

    test('maps connection timeout DioException to network error', () async {
      final dio = Dio()
        ..httpClientAdapter = _FakeDioAdapter(
          (options) => Future<ResponseBody>.error(
            DioException.connectionTimeout(
              timeout: const Duration(seconds: 1),
              requestOptions: options,
            ),
          ),
        );

      final client = DioDataPortalClient(dio: dio);
      final uri = Uri.https('apis.data.go.kr', '/timeout');

      await expectLater(
        () => client.request(uri),
        throwsA(
          isA<DataPortalException>().having(
            (e) => e.type,
            'type',
            DataPortalErrorType.network,
          ),
        ),
      );
    });
  });
}
