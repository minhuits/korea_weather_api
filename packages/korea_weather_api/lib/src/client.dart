import 'package:korea_data_core/korea_data_core.dart'
    show
        DataType,
        DioDataPortalClient,
        DataPortalConfig,
        DataPortalClient,
        DataPortalLogger;
import 'package:korea_weather_api/src/index.dart'
    show MidTermForecastService, ShortTermForecastService;

/// Top-level facade client for Korea Meteorological Administration (KMA) Open APIs.
///
/// Access endpoints through service namespaces:
/// - [shortTerm]: 단기예보 조회서비스 (`VilageFcstInfoService_2.0`)
/// - [midTerm]: 중기예보 조회서비스 (`MidFcstInfoService`)
final class KoreaWeatherClient {
  KoreaWeatherClient({
    required String serviceKey,
    DataType dataType = DataType.json,
    DataPortalClient? client,
    Duration timeout = DataPortalConfig.defaultTimeout,
    DataPortalLogger? onLog,
  }) : _client =
           client ?? DioDataPortalClient(defaultTimeout: timeout, onLog: onLog),
       _ownsClient = client == null {
    shortTerm = ShortTermForecastService(
      serviceKey: serviceKey,
      client: _client,
      defaultDataType: dataType,
      timeout: timeout,
    );
    midTerm = MidTermForecastService(
      serviceKey: serviceKey,
      client: _client,
      defaultDataType: dataType,
      timeout: timeout,
    );
  }

  final DataPortalClient _client;
  final bool _ownsClient;

  /// 단기예보 조회서비스 (`VilageFcstInfoService_2.0`) service namespace.
  late final ShortTermForecastService shortTerm;

  /// 중기예보 조회서비스 (`MidFcstInfoService`) service namespace.
  late final MidTermForecastService midTerm;

  /// Releases the underlying client if owned by this instance.
  void close() {
    if (_ownsClient) {
      _client.close();
    }
  }
}
