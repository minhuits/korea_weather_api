import 'package:dio/dio.dart';
import 'package:error_guard_dio/error_guard_dio.dart';

import 'package:korea_data_core/src/index.dart'
    show
        DataPortalClient,
        DataPortalConfig,
        DataPortalException,
        DataPortalLogger,
        DataPortalRawResponse;

abstract final class _UriRedactor {
  static Uri redactServiceKey(Uri uri) {
    if (!uri.queryParameters.containsKey('serviceKey') &&
        !uri.queryParameters.containsKey('ServiceKey')) {
      return uri;
    }
    final redacted = Map<String, String>.from(uri.queryParameters);
    if (redacted.containsKey('serviceKey')) redacted['serviceKey'] = 'REDACTED';
    if (redacted.containsKey('ServiceKey')) redacted['ServiceKey'] = 'REDACTED';
    return uri.replace(queryParameters: redacted);
  }
}

/// Pure [Uri] extension interface for redacting Public Data Portal service keys before logging.
extension UriRedaction on Uri {
  /// Returns a copy of this URI with `serviceKey` / `ServiceKey` replaced by `REDACTED`.
  Uri redactingServiceKey() => _UriRedactor.redactServiceKey(this);
}

/// Default [DataPortalClient] implementation backed by `package:dio` and
/// `package:error_guard_dio`.
final class DioDataPortalClient implements DataPortalClient {
  DioDataPortalClient({
    Dio? dio,
    this.defaultTimeout = DataPortalConfig.defaultTimeout,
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
  final DataPortalLogger? onLog;

  @override
  Future<DataPortalRawResponse> request(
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
              receiveTimeout: effectiveTimeout,
              responseType: ResponseType.plain,
            ),
          )
          .guardDio(prefix: 'DataPortal');

      final statusCode = response.statusCode ?? 200;
      final body = response.data ?? '';
      onLog?.call('RES $statusCode (${body.length} bytes)');

      final flattenedHeaders = <String, String>{
        for (final entry in response.headers.map.entries)
          entry.key: entry.value.join(', '),
      };

      return DataPortalRawResponse(
        statusCode: statusCode,
        body: body,
        headers: flattenedHeaders,
      );
    } on DioGuardException catch (exception) {
      if (exception.statusCode case final statusCode?) {
        throw DataPortalException.http(
          statusCode: statusCode,
          detail: exception.message.english,
          cause: exception,
        );
      }
      throw DataPortalException.network(
        exception.message.english,
        cause: exception,
      );
    }
  }

  @override
  void close() {
    if (_ownsDio) {
      _dio.close();
    }
  }
}
