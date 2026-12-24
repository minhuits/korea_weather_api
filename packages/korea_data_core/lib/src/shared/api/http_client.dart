import 'package:equatable/equatable.dart';

/// Callback signature for optional request/response logging.
typedef KoreaDataLogger = void Function(String message);

/// HTTP response returned by [KoreaDataHttpClient].
final class KoreaDataHttpResponse extends Equatable {
  const KoreaDataHttpResponse({
    required this.statusCode,
    required this.body,
    required this.headers,
  });

  /// Convenience factory with default empty [headers].
  factory KoreaDataHttpResponse.make({
    required int statusCode,
    required String body,
    Map<String, String> headers = const {},
  }) {
    return KoreaDataHttpResponse(
      statusCode: statusCode,
      body: body,
      headers: headers,
    );
  }

  /// HTTP status code (e.g. `200`, `404`, `500`).
  final int statusCode;

  /// Raw UTF-8 decoded response body.
  final String body;

  /// Response headers.
  final Map<String, String> headers;

  @override
  List<Object?> get props => [statusCode, body, headers];
}

/// Pluggable HTTP client abstraction for Korean Public Data Portal requests.
///
/// The default implementation uses `package:dio` + `package:error_guard_dio`
/// ([DioKoreaDataClient]), while consumers can implement this interface to
/// plug in custom adapters or mock clients in tests.
abstract interface class KoreaDataHttpClient {
  /// Sends an HTTP GET request to [uri].
  Future<KoreaDataHttpResponse> request(
    Uri uri, {
    Map<String, String>? headers,
    Duration? timeout,
  });

  /// Releases underlying resources.
  void close();
}
