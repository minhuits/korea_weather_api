import 'package:korea_data_core/korea_data_core.dart';

/// Top-level facade client for Korea Environment Corporation AirKorea Open APIs.
final class AirKoreaClient {
  AirKoreaClient({
    required String serviceKey,
    this.dataType = DataType.json,
    DataPortalClient? client,
    Duration timeout = DataPortalConfig.defaultTimeout,
    DataPortalLogger? onLog,
  }) : _serviceKey = ServiceKey.normalize(serviceKey),
       _client =
           client ?? DioDataPortalClient(defaultTimeout: timeout, onLog: onLog),
       _ownsClient = client == null;

  final String _serviceKey;
  final DataPortalClient _client;
  final bool _ownsClient;

  /// Default response format (`JSON` or `XML`).
  final DataType dataType;

  /// Normalized public data portal service key (decoded form).
  String get serviceKey => _serviceKey;

  /// Underlying data portal client abstraction.
  DataPortalClient get client => _client;

  /// Releases the underlying client if owned by this instance.
  void close() {
    if (_ownsClient) {
      _client.close();
    }
  }
}
