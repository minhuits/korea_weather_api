/// Default configuration constants for Korean Public Data Portal (data.go.kr) APIs.
abstract final class DataPortalConfig {
  /// Default API gateway host.
  static const String host = 'apis.data.go.kr';

  /// Default HTTP request timeout.
  static const Duration defaultTimeout = Duration(seconds: 15);

  /// Success result code returned by data.go.kr Open APIs.
  static const String normalResultCode = '00';
}
