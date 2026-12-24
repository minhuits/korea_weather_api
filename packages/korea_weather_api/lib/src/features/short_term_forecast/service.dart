import 'package:korea_data_core/korea_data_core.dart'
    show
        DataType,
        KoreaDataExecutor,
        KoreaDataHttpClient,
        KoreaDataResponse,
        KoreaDataTask,
        KoreaLocation;

import 'package:korea_weather_api/src/index.dart'
    show
        ForecastFileType,
        ForecastVersionItem,
        ForecastVersionRequestX,
        GridForecastRequestX,
        KmaApiConfig,
        ShortTermForecastItem,
        ShortTermRequestBuilder,
        UltraShortForecastItem,
        UltraShortNowcastItem,
        WeatherBaseTime;

/// Thin endpoint facade for KMA 단기예보 조회서비스 (`VilageFcstInfoService_2.0`).
///
/// Delegates request validation/assembly to [ShortTermRequestBuilder] and
/// HTTP dispatch/parsing/error boundaries to [KoreaDataExecutor].
final class ShortTermForecastService {
  ShortTermForecastService({
    required String serviceKey,
    required KoreaDataHttpClient httpClient,
    this.defaultDataType = DataType.json,
    Duration? timeout,
  }) : _requestBuilder = ShortTermRequestBuilder(serviceKey: serviceKey),
       _executor = KoreaDataExecutor(httpClient: httpClient, timeout: timeout);

  final ShortTermRequestBuilder _requestBuilder;
  final KoreaDataExecutor _executor;

  /// Default response format (`JSON` or `XML`).
  final DataType defaultDataType;

  /// 초단기실황조회 (`getUltraSrtNcst`).
  KoreaDataTask<KoreaDataResponse<UltraShortNowcastItem>> getUltraShortNowcast({
    KoreaLocation location = KoreaLocation.seoul,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 100,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _executor.execute(
      path: KmaApiConfig.ultraShortNowcastPath,
      dataType: effectiveType,
      buildQuery: () => _requestBuilder
          .buildUltraShortNowcast(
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

  /// 초단기예보조회 (`getUltraSrtFcst`).
  KoreaDataTask<KoreaDataResponse<UltraShortForecastItem>>
  getUltraShortForecast({
    KoreaLocation location = KoreaLocation.seoul,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 100,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _executor.execute(
      path: KmaApiConfig.ultraShortForecastPath,
      dataType: effectiveType,
      buildQuery: () => _requestBuilder
          .buildUltraShortForecast(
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

  /// 단기예보조회 (`getVilageFcst`).
  KoreaDataTask<KoreaDataResponse<ShortTermForecastItem>> getShortTermForecast({
    KoreaLocation location = KoreaLocation.seoul,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 1000,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _executor.execute(
      path: KmaApiConfig.shortTermForecastPath,
      dataType: effectiveType,
      buildQuery: () => _requestBuilder
          .buildShortTermForecast(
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

  /// 예보버전조회 (`getFcstVersion`).
  KoreaDataTask<KoreaDataResponse<ForecastVersionItem>> getForecastVersion({
    ForecastFileType fileType = ForecastFileType.odam,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _executor.execute(
      path: KmaApiConfig.forecastVersionPath,
      dataType: effectiveType,
      buildQuery: () => _requestBuilder
          .buildForecastVersion(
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
