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
    DataPortalClient? httpClient,
    Duration timeout = DataPortalConfig.defaultTimeout,
    DataPortalLogger? onLog,
  }) : _httpClient =
           httpClient ??
           DioDataPortalClient(defaultTimeout: timeout, onLog: onLog),
       _ownsHttpClient = httpClient == null {
    shortTerm = ShortTermForecastService(
      serviceKey: serviceKey,
      httpClient: _httpClient,
      defaultDataType: dataType,
      timeout: timeout,
    );
    midTerm = MidTermForecastService(
      serviceKey: serviceKey,
      httpClient: _httpClient,
      defaultDataType: dataType,
      timeout: timeout,
    );
  }

  final DataPortalClient _httpClient;
  final bool _ownsHttpClient;

  /// 단기예보 조회서비스 (`VilageFcstInfoService_2.0`) service namespace.
  late final ShortTermForecastService shortTerm;

  /// 중기예보 조회서비스 (`MidFcstInfoService`) service namespace.
  late final MidTermForecastService midTerm;

  /// Releases the underlying HTTP client if owned by this instance.
  void close() {
    if (_ownsHttpClient) {
      _httpClient.close();
    }
  }
}
