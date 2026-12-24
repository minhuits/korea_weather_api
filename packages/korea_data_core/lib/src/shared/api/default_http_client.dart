import 'package:dio/dio.dart';
import 'package:error_guard_dio/error_guard_dio.dart';

import 'package:korea_data_core/src/index.dart'
    show
        KoreaDataConfig,
        KoreaDataException,
        KoreaDataHttpClient,
        KoreaDataHttpResponse,
        KoreaDataLogger;

/// Pure [Uri] extension for redacting Public Data Portal service keys before logging.
extension UriRedactionX on Uri {
  /// Returns a copy of this URI with `serviceKey` / `ServiceKey` replaced by `***`.
  Uri redactingServiceKey() {
    if (!queryParameters.containsKey('serviceKey') &&
        !queryParameters.containsKey('ServiceKey')) {
      return this;
    }
    final redacted = Map<String, String>.from(queryParameters);
    if (redacted.containsKey('serviceKey')) redacted['serviceKey'] = 'REDACTED';
    if (redacted.containsKey('ServiceKey')) redacted['ServiceKey'] = 'REDACTED';
    return replace(queryParameters: redacted);
  }
}

/// Default [KoreaDataHttpClient] implementation backed by `package:dio` and
/// `package:error_guard_dio`.
final class DioKoreaDataClient implements KoreaDataHttpClient {
  DioKoreaDataClient({
    Dio? dio,
    this.defaultTimeout = KoreaDataConfig.defaultTimeout,
    this.onLog,
  }) : _dio =
           dio ??
           Dio(
             BaseOptions(
               connectTimeout: defaultTimeout,
               receiveTimeout: defaultTimeout,
               responseType: ResponseType.plain,
             ),
           ),
       _ownsDio = dio == null;

  final Dio _dio;
  final bool _ownsDio;

  /// Default timeout applied when callers do not pass a per-request timeout.
  final Duration defaultTimeout;

  /// Optional log callback. Service keys in query strings are automatically
  /// redacted before logging.
  final KoreaDataLogger? onLog;

  @override
  Future<KoreaDataHttpResponse> request(
    Uri uri, {
    Map<String, String>? headers,
    Duration? timeout,
  }) async {
    final effectiveTimeout = timeout ?? defaultTimeout;
    onLog?.call('GET ${uri.redactingServiceKey()}');

    try {
      final response = await _dio
          .getUri<String>(
            uri,
            options: Options(
              headers: headers,
              sendTimeout: effectiveTimeout,
              receiveTimeout: effectiveTimeout,
              responseType: ResponseType.plain,
            ),
          )
          .guardDio(prefix: 'KoreaDataHttp');

      final statusCode = response.statusCode ?? 200;
      final body = response.data ?? '';
      onLog?.call('RES $statusCode (${body.length} bytes)');

      final flattenedHeaders = <String, String>{
        for (final entry in response.headers.map.entries)
          entry.key: entry.value.join(', '),
      };

      return KoreaDataHttpResponse(
        statusCode: statusCode,
        body: body,
        headers: flattenedHeaders,
      );
    } on DioGuardException catch (e) {
      if (e.statusCode case final statusCode?) {
        throw KoreaDataException.http(
          statusCode: statusCode,
          detail: e.message.english,
          cause: e,
        );
      }
      throw KoreaDataException.network(e.message.english, cause: e);
    }
  }

  @override
  void close() {
    if (_ownsDio) {
      _dio.close();
    }
  }
}
