import 'package:fpdart/fpdart.dart';

import 'package:korea_data_core/src/index.dart'
    show
        DataType,
        DataPortalConfig,
        DataPortalException,
        DataPortalClient,
        DataPortalRawResponse,
        DataPortalResponse,
        DataPortalTask,
        ResponseEnvelope;

/// Reusable functional gateway for Korean Public Data Portal GET endpoints.
///
/// Composes URI construction -> HTTP request -> status verification ->
/// [ResponseEnvelope.parseEither] via `TaskEither.flatMap`, leaving Dart
/// `Error` / `UncheckedError` uncaught per `error_guard` conventions.
final class DataPortalGateway {
  const DataPortalGateway({
    required DataPortalClient httpClient,
    this.host = DataPortalConfig.host,
    this.timeout,
  }) : _httpClient = httpClient;

  final DataPortalClient _httpClient;

  /// Target API gateway host (defaults to `apis.data.go.kr`).
  final String host;

  /// Optional per-request timeout override.
  final Duration? timeout;

  /// Fetches and parses a GET endpoint at [path] using [buildQuery] and [fromMap].
  DataPortalTask<DataPortalResponse<T>> fetch<T>({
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

  DataPortalTask<Uri> _buildUri(
    String path,
    Map<String, String> Function() buildQuery,
  ) {
    return TaskEither.fromEither(
      Either.tryCatch(
        () => Uri.https(host, path, buildQuery()),
        (error, _) => switch (error) {
          final DataPortalException e => e,
          final Error err => throw err,
          _ => DataPortalException.validation(
            'Failed to build request URI for $path: $error',
            cause: error,
          ),
        },
      ),
    );
  }

  DataPortalTask<DataPortalRawResponse> _sendRequest(Uri uri, String path) {
    return TaskEither(() async {
      try {
        return Right(await _httpClient.request(uri, timeout: timeout));
      } on DataPortalException catch (e) {
        return Left(e);
      } on Exception catch (e) {
        return Left(
          DataPortalException.network(
            'Unexpected error while requesting $path: $e',
            cause: e,
          ),
        );
      }
    });
  }

  DataPortalTask<DataPortalRawResponse> _ensureOk(
    DataPortalRawResponse response,
    String path,
  ) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return TaskEither.right(response);
    }
    return TaskEither.left(
      DataPortalException.http(
        statusCode: response.statusCode,
        detail: 'HTTP ${response.statusCode} from $path',
      ),
    );
  }
}
