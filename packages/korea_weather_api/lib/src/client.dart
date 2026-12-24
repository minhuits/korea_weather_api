import 'package:korea_data_core/korea_data_core.dart'
    show
        DataPortalClient,
        DataPortalConfig,
        DataPortalLogger,
        DataType,
        DioDataPortalClient;
import 'package:korea_weather_api/src/index.dart'
    show MidTermForecastService, ShortTermForecastService;

/// Top-level facade client for Korea Meteorological Administration (KMA) Open APIs.
///
/// Access endpoints through service namespaces:
/// - [shortTerm]: 단기예보 조회서비스 (`VilageFcstInfoService_2.0`)
/// - [midTerm]: 중기예보 조회서비스 (`MidFcstInfoService`)
final class KoreaWeatherClient {
  factory KoreaWeatherClient({
    required String serviceKey,
    DataType dataType = DataType.json,
    DataPortalClient? client,
    Duration timeout = DataPortalConfig.defaultTimeout,
    DataPortalLogger? onLog,
  }) {
    final resolvedClient =
        client ?? DioDataPortalClient(defaultTimeout: timeout, onLog: onLog);
    return KoreaWeatherClient._(
      client: resolvedClient,
      ownsClient: client == null,
      shortTerm: ShortTermForecastService(
        serviceKey: serviceKey,
        client: resolvedClient,
        defaultDataType: dataType,
        timeout: timeout,
      ),
      midTerm: MidTermForecastService(
        serviceKey: serviceKey,
        client: resolvedClient,
        defaultDataType: dataType,
        timeout: timeout,
      ),
    );
  }

  const KoreaWeatherClient._({
    required DataPortalClient client,
    required bool ownsClient,
    required this.shortTerm,
    required this.midTerm,
  }) : _client = client,
       _ownsClient = ownsClient;

  final DataPortalClient _client;
  final bool _ownsClient;

  /// 단기예보 조회서비스 (`VilageFcstInfoService_2.0`) service namespace.
  final ShortTermForecastService shortTerm;

  /// 중기예보 조회서비스 (`MidFcstInfoService`) service namespace.
  final MidTermForecastService midTerm;

  /// Releases the underlying client if owned by this instance.
  void close() {
    if (_ownsClient) {
      _client.close();
    }
  }
}
