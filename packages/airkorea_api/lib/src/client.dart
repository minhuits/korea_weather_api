import 'package:airkorea_api/src/index.dart'
    show AirPollutionService, StationService;
import 'package:korea_data_core/korea_data_core.dart'
    show
        DataPortalClient,
        DataPortalConfig,
        DataPortalLogger,
        DataType,
        DioDataPortalClient;

/// Top-level facade client for Korea Environment Corporation AirKorea Open APIs.
///
/// Access endpoints through service namespaces:
/// - [airPollution]: 대기오염정보 조회서비스 (`ArpltnInforInqireSvc`)
/// - [station]: 측정소정보 조회서비스 (`MsrstnInfoInqireSvc`)
final class AirKoreaClient {
  AirKoreaClient({
    required String serviceKey,
    DataType dataType = DataType.json,
    DataPortalClient? client,
    Duration timeout = DataPortalConfig.defaultTimeout,
    DataPortalLogger? onLog,
  }) : _client =
           client ?? DioDataPortalClient(defaultTimeout: timeout, onLog: onLog),
       _ownsClient = client == null {
    airPollution = AirPollutionService(
      serviceKey: serviceKey,
      client: _client,
      defaultDataType: dataType,
      timeout: timeout,
    );
    station = StationService(
      serviceKey: serviceKey,
      client: _client,
      defaultDataType: dataType,
      timeout: timeout,
    );
  }

  final DataPortalClient _client;
  final bool _ownsClient;

  /// 대기오염정보 조회서비스 (`ArpltnInforInqireSvc`) service namespace.
  late final AirPollutionService airPollution;

  /// 측정소정보 조회서비스 (`MsrstnInfoInqireSvc`) service namespace.
  late final StationService station;

  /// Releases the underlying client if owned by this instance.
  void close() {
    if (_ownsClient) {
      _client.close();
    }
  }
}
