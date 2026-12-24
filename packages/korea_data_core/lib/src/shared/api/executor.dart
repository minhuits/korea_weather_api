import 'package:fpdart/fpdart.dart';

import 'package:korea_data_core/src/index.dart'
    show
        DataType,
        KoreaDataConfig,
        KoreaDataException,
        KoreaDataHttpClient,
        KoreaDataHttpResponse,
        KoreaDataResponse,
        KoreaDataTask,
        ResponseEnvelope;

/// Reusable functional gateway for Korean Public Data Portal GET endpoints.
///
/// Composes URI construction -> HTTP request -> status verification ->
/// [ResponseEnvelope.parseEither] via `TaskEither.flatMap`, leaving Dart
/// `Error` / `UncheckedError` uncaught per `error_guard` conventions.
final class KoreaDataGateway {
  const KoreaDataGateway({
    required KoreaDataHttpClient httpClient,
    this.host = KoreaDataConfig.host,
    this.timeout,
  }) : _httpClient = httpClient;

  final KoreaDataHttpClient _httpClient;

  /// Target API gateway host (defaults to `apis.data.go.kr`).
  final String host;

  /// Optional per-request timeout override.
  final Duration? timeout;

  /// Fetches and parses a GET endpoint at [path] using [buildQuery] and [fromMap].
  KoreaDataTask<KoreaDataResponse<T>> fetch<T>({
    required String path,
    required DataType dataType,
    required Map<String, String> Function() buildQuery,
    required T Function(Map<String, dynamic> map) fromMap,
  }) {
    return _buildUri(path, buildQuery)
        .flatMap((uri) => _sendRequest(uri, path))
        .flatMap((response) => _ensureOk(response, path))
        .flatMap(
          (response) => TaskEither.fromEither(
            ResponseEnvelope.parseEither<T>(
              body: response.body,
              requestedType: dataType,
              fromJson: fromMap,
            ),
          ),
        );
  }

  KoreaDataTask<Uri> _buildUri(
    String path,
    Map<String, String> Function() buildQuery,
  ) {
    return TaskEither.fromEither(
      Either.tryCatch(
        () => Uri.https(host, path, buildQuery()),
        (error, _) => switch (error) {
          final KoreaDataException e => e,
          final Error err => throw err,
          _ => KoreaDataException.validation(
            'Failed to build request URI for $path: $error',
            cause: error,
          ),
        },
      ),
    );
  }

  KoreaDataTask<KoreaDataHttpResponse> _sendRequest(Uri uri, String path) {
    return TaskEither(() async {
      try {
        return Right(await _httpClient.request(uri, timeout: timeout));
      } on KoreaDataException catch (e) {
        return Left(e);
      } on Exception catch (e) {
        return Left(
          KoreaDataException.network(
            'Unexpected error while requesting $path: $e',
            cause: e,
          ),
        );
      }
    });
  }

  KoreaDataTask<KoreaDataHttpResponse> _ensureOk(
    KoreaDataHttpResponse response,
    String path,
  ) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return TaskEither.right(response);
    }
    return TaskEither.left(
      KoreaDataException.http(
        statusCode: response.statusCode,
        detail: 'HTTP ${response.statusCode} from $path',
      ),
    );
  }
}
