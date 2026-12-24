import 'package:korea_data_core/korea_data_core.dart'
    show
        DataType,
        KoreaDataExecutor,
        KoreaDataHttpClient,
        KoreaDataResponse,
        KoreaDataTask;
import 'package:korea_weather_api/src/index.dart'
    show
        KmaApiConfig,
        MidLandItem,
        MidOutlookItem,
        MidOutlookRequestX,
        MidRegionRequestX,
        MidSeaItem,
        MidTemperatureItem,
        MidTermRequestBuilder,
        WeatherBaseTime;

/// Thin endpoint facade for KMA 중기예보 조회서비스 (`MidFcstInfoService`).
///
/// Delegates request validation/assembly to [MidTermRequestBuilder] and
/// HTTP dispatch/parsing/error boundaries to [KoreaDataExecutor].
final class MidTermForecastService {
  MidTermForecastService({
    required String serviceKey,
    required KoreaDataHttpClient httpClient,
    this.defaultDataType = DataType.json,
    Duration? timeout,
  }) : _requestBuilder = MidTermRequestBuilder(serviceKey: serviceKey),
       _executor = KoreaDataExecutor(httpClient: httpClient, timeout: timeout);

  final MidTermRequestBuilder _requestBuilder;
  final KoreaDataExecutor _executor;

  /// Default response format (`JSON` or `XML`).
  final DataType defaultDataType;

  /// 중기전망조회 (`getMidFcst`).
  ///
  /// [stnId] defaults to `'108'` (전국).
  KoreaDataTask<KoreaDataResponse<MidOutlookItem>> getOutlook({
    String stnId = '108',
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _executor.execute(
      path: KmaApiConfig.midTermOutlookPath,
      dataType: effectiveType,
      buildQuery: () => _requestBuilder
          .buildOutlook(
            stnId: stnId,
            baseTime: baseTime,
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQueryParameters(),
      fromMap: MidOutlookItem.fromMap,
    );
  }

  /// 중기육상예보조회 (`getMidLandFcst`).
  ///
  /// Example [regId]: `'11B00000'` (서울·인천·경기도).
  KoreaDataTask<KoreaDataResponse<MidLandItem>> getLandForecast({
    required String regId,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _executor.execute(
      path: KmaApiConfig.midTermLandPath,
      dataType: effectiveType,
      buildQuery: () => _requestBuilder
          .buildRegion(
            regId: regId,
            baseTime: baseTime,
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQueryParameters(),
      fromMap: MidLandItem.fromMap,
    );
  }

  /// 중기기온조회 (`getMidTa`).
  ///
  /// Example [regId]: `'11B10101'` (서울).
  KoreaDataTask<KoreaDataResponse<MidTemperatureItem>> getTemperature({
    required String regId,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _executor.execute(
      path: KmaApiConfig.midTermTemperaturePath,
      dataType: effectiveType,
      buildQuery: () => _requestBuilder
          .buildRegion(
            regId: regId,
            baseTime: baseTime,
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQueryParameters(),
      fromMap: MidTemperatureItem.fromMap,
    );
  }

  /// 중기해상예보조회 (`getMidSeaFcst`).
  ///
  /// Example [regId]: `'12A20000'` (서해중부).
  KoreaDataTask<KoreaDataResponse<MidSeaItem>> getSeaForecast({
    required String regId,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _executor.execute(
      path: KmaApiConfig.midTermSeaPath,
      dataType: effectiveType,
      buildQuery: () => _requestBuilder
          .buildRegion(
            regId: regId,
            baseTime: baseTime,
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQueryParameters(),
      fromMap: MidSeaItem.fromMap,
    );
  }
}
