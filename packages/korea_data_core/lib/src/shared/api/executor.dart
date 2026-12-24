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
        ResponseParser;

/// Reusable functional execution pipeline for Korean Public Data Portal GET endpoints.
///
/// Composes URI construction -> HTTP dispatch -> status verification ->
/// [ResponseParser.parseEither] via `TaskEither.flatMap`, leaving Dart
/// `Error` / `UncheckedError` uncaught per `error_guard` conventions.
final class KoreaDataExecutor {
  const KoreaDataExecutor({
    required KoreaDataHttpClient httpClient,
    this.host = KoreaDataConfig.host,
    this.timeout,
  }) : _httpClient = httpClient;

  final KoreaDataHttpClient _httpClient;

  /// Target API gateway host (defaults to `apis.data.go.kr`).
  final String host;

  /// Optional per-request timeout override.
  final Duration? timeout;

  /// Executes a GET request to [path] using [buildQuery] and parses items with [fromMap].
  KoreaDataTask<KoreaDataResponse<T>> execute<T>({
    required String path,
    required DataType dataType,
    required Map<String, String> Function() buildQuery,
    required T Function(Map<String, dynamic> map) fromMap,
  }) {
    return _buildUri(path, buildQuery)
        .flatMap((uri) => _dispatch(uri, path))
        .flatMap((response) => _ensureOk(response, path))
        .flatMap(
          (response) => TaskEither.fromEither(
            ResponseParser.parseEither<T>(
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

  KoreaDataTask<KoreaDataHttpResponse> _dispatch(Uri uri, String path) {
    return TaskEither(() async {
      try {
        return Right(await _httpClient.fetch(uri, timeout: timeout));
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
