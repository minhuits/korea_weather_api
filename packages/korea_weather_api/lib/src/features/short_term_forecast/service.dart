import 'package:korea_data_core/korea_data_core.dart'
    show
        DataType,
        DataPortalGateway,
        DataPortalClient,
        DataPortalResponse,
        DataPortalTask,
        KoreaLocation;
import 'package:korea_weather_api/src/index.dart'
    show
        ForecastFileType,
        ForecastVersionItem,
        ForecastVersionRequestX,
        GridForecastRequestX,
        KmaApiConfig,
        ShortTermForecastItem,
        ShortTermQuery,
        UltraShortForecastItem,
        UltraShortNowcastItem,
        WeatherBaseTime;

/// Thin endpoint facade for KMA 단기예보 조회서비스 (`VilageFcstInfoService_2.0`).
///
/// Delegates request validation/assembly to [ShortTermQuery] and
/// HTTP dispatch/parsing/error boundaries to [DataPortalGateway].
final class ShortTermForecastService {
  ShortTermForecastService({
    required String serviceKey,
    required DataPortalClient httpClient,
    this.defaultDataType = DataType.json,
    Duration? timeout,
  }) : _query = ShortTermQuery(serviceKey: serviceKey),
       _gateway = DataPortalGateway(httpClient: httpClient, timeout: timeout);

  final ShortTermQuery _query;
  final DataPortalGateway _gateway;

  /// Default response format (`JSON` or `XML`).
  final DataType defaultDataType;

  /// Fetches 초단기실황조회 (`getUltraSrtNcst`).
  DataPortalTask<DataPortalResponse<UltraShortNowcastItem>> fetchNowcast({
    KoreaLocation location = KoreaLocation.seoul,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 100,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _gateway.fetch(
      path: KmaApiConfig.ultraShortNowcastPath,
      dataType: effectiveType,
      buildQuery: () => _query
          .buildNowcast(
            location: location,
            baseTime: baseTime,
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQueryParameters(),
      fromMap: UltraShortNowcastItem.fromMap,
    );
  }

  /// Fetches 초단기예보조회 (`getUltraSrtFcst`).
  DataPortalTask<DataPortalResponse<UltraShortForecastItem>>
  fetchUltraForecast({
    KoreaLocation location = KoreaLocation.seoul,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 100,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _gateway.fetch(
      path: KmaApiConfig.ultraShortForecastPath,
      dataType: effectiveType,
      buildQuery: () => _query
          .buildUltraForecast(
            location: location,
            baseTime: baseTime,
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQueryParameters(),
      fromMap: UltraShortForecastItem.fromMap,
    );
  }

  /// Fetches 단기예보조회 (`getVilageFcst`).
  DataPortalTask<DataPortalResponse<ShortTermForecastItem>> fetchForecast({
    KoreaLocation location = KoreaLocation.seoul,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 1000,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _gateway.fetch(
      path: KmaApiConfig.shortTermForecastPath,
      dataType: effectiveType,
      buildQuery: () => _query
          .buildForecast(
            location: location,
            baseTime: baseTime,
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQueryParameters(),
      fromMap: ShortTermForecastItem.fromMap,
    );
  }

  /// Fetches 예보버전조회 (`getFcstVersion`).
  DataPortalTask<DataPortalResponse<ForecastVersionItem>> fetchVersion({
    ForecastFileType fileType = ForecastFileType.odam,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _gateway.fetch(
      path: KmaApiConfig.forecastVersionPath,
      dataType: effectiveType,
      buildQuery: () => _query
          .buildVersion(
            fileType: fileType,
            baseTime: baseTime,
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQueryParameters(),
      fromMap: ForecastVersionItem.fromMap,
    );
  }
}
