import 'package:error_guard/error_guard.dart';
import 'package:error_guard_fpdart/error_guard_fpdart.dart';
import 'package:fpdart/fpdart.dart';

import 'package:korea_data_core/src/index.dart'
    show
        DataPortalClient,
        DataPortalConfig,
        DataPortalException,
        DataPortalRawResponse,
        DataPortalResponseTask,
        DataPortalTask,
        DataType,
        ResponseEnvelope;

/// Reusable functional gateway for Korean Public Data Portal GET endpoints.
///
/// Composes URI construction -> request -> status verification ->
/// [ResponseEnvelope.parse] via `error_guard_fpdart` ([FpErrorGuard]) and
/// `TaskEither.flatMap`, leaving Dart `Error` / `UncheckedError` uncaught.
final class DataPortalGateway {
  const DataPortalGateway({
    required DataPortalClient client,
    this.host = DataPortalConfig.host,
    this.timeout,
  }) : _client = client;

  final DataPortalClient _client;

  /// Target API gateway host (defaults to `apis.data.go.kr`).
  final String host;

  /// Optional per-request timeout override.
  final Duration? timeout;

  /// Fetches and parses a GET endpoint at [path] using [buildQuery] and [fromMap].
  DataPortalResponseTask<T> fetch<T>({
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
            ResponseEnvelope.parse<T>(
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
  ) => TaskEither.fromEither(
    FpErrorGuard.run(
      () => Uri.https(host, path, buildQuery()),
      prefix: 'DataPortal',
      errorMessage: ErrorMessage('Failed to build request URI for $path.'),
    ).mapLeft(
      (exception) => switch (exception.cause) {
        final DataPortalException portal => portal,
        _ => DataPortalException.validation(
          exception.message.english,
          cause: exception.cause ?? exception,
        ),
      },
    ),
  );

  DataPortalTask<DataPortalRawResponse> _sendRequest(Uri uri, String path) =>
      FpErrorGuard.runAsync(
        () => _client.request(uri, timeout: timeout),
        prefix: 'DataPortal',
        errorMessage: ErrorMessage('Unexpected error while requesting $path.'),
      ).mapLeft(
        (exception) => switch (exception.cause) {
          final DataPortalException portal => portal,
          _ => DataPortalException.network(
            exception.message.english,
            cause: exception.cause ?? exception,
          ),
        },
      );

  DataPortalTask<DataPortalRawResponse> _ensureOk(
    DataPortalRawResponse response,
    String path,
  ) => response.toCustomTaskEitherIf<DataPortalException>(
    (res) => res.statusCode < 200 || res.statusCode >= 300,
    (res) => DataPortalException.http(
      statusCode: res.statusCode,
      detail: 'HTTP ${res.statusCode} from $path',
    ),
  );
}
