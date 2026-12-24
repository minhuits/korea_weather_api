import 'package:korea_data_core/korea_data_core.dart';

/// Top-level facade client for Korea Environment Corporation AirKorea Open APIs.
///
/// Phase 1 scaffolding connected to `korea_data_core`.
/// Phase 3 will attach `airPollution` (`ArpltnInforInqireSvc`) and
/// `station` (`MsrstnInfoInqireSvc`) service namespaces here.
final class AirKoreaClient {
  AirKoreaClient({
    required String serviceKey,
    this.dataType = DataType.json,
    KoreaDataHttpClient? httpClient,
    Duration timeout = KoreaDataConfig.defaultTimeout,
    KoreaDataLogger? onLog,
  }) : _serviceKey = ServiceKeyNormalizer.normalize(serviceKey),
       _httpClient =
           httpClient ??
           DioKoreaDataClient(defaultTimeout: timeout, onLog: onLog),
       _ownsHttpClient = httpClient == null;

  final String _serviceKey;
  final KoreaDataHttpClient _httpClient;
  final bool _ownsHttpClient;

  /// Default response format (`JSON` or `XML`).
  final DataType dataType;

  /// Normalized public data portal service key (decoded form).
  String get serviceKey => _serviceKey;

  /// Underlying HTTP client abstraction.
  KoreaDataHttpClient get httpClient => _httpClient;

  /// Releases the underlying HTTP client if owned by this instance.
  void close() {
    if (_ownsHttpClient) {
      _httpClient.close();
    }
  }
}
