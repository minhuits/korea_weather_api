import 'package:korea_data_core/korea_data_core.dart'
    show
        DataType,
        KoreaDataGateway,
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
        MidTermQuery,
        WeatherBaseTime;

/// Thin endpoint facade for KMA 중기예보 조회서비스 (`MidFcstInfoService`).
///
/// Delegates request validation/assembly to [MidTermQuery] and
/// HTTP dispatch/parsing/error boundaries to [KoreaDataGateway].
final class MidTermForecastService {
  MidTermForecastService({
    required String serviceKey,
    required KoreaDataHttpClient httpClient,
    this.defaultDataType = DataType.json,
    Duration? timeout,
  }) : _query = MidTermQuery(serviceKey: serviceKey),
       _gateway = KoreaDataGateway(httpClient: httpClient, timeout: timeout);

  final MidTermQuery _query;
  final KoreaDataGateway _gateway;

  /// Default response format (`JSON` or `XML`).
  final DataType defaultDataType;

  /// 중기전망조회 (`getMidFcst`).
  ///
  /// [stationId] defaults to `'108'` (전국).
  KoreaDataTask<KoreaDataResponse<MidOutlookItem>> fetchOutlook({
    String stationId = '108',
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _gateway.fetch(
      path: KmaApiConfig.midTermOutlookPath,
      dataType: effectiveType,
      buildQuery: () => _query
          .buildOutlook(
            stationId: stationId,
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
  /// Example [regionId]: `'11B00000'` (서울·인천·경기도).
  KoreaDataTask<KoreaDataResponse<MidLandItem>> fetchLand({
    required String regionId,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) => _fetchRegion(
    path: KmaApiConfig.midTermLandPath,
    regionId: regionId,
    baseTime: baseTime,
    pageNo: pageNo,
    numOfRows: numOfRows,
    dataType: dataType,
    fromMap: MidLandItem.fromMap,
  );

  /// 중기기온조회 (`getMidTa`).
  ///
  /// Example [regionId]: `'11B10101'` (서울).
  KoreaDataTask<KoreaDataResponse<MidTemperatureItem>> fetchTemperature({
    required String regionId,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) => _fetchRegion(
    path: KmaApiConfig.midTermTemperaturePath,
    regionId: regionId,
    baseTime: baseTime,
    pageNo: pageNo,
    numOfRows: numOfRows,
    dataType: dataType,
    fromMap: MidTemperatureItem.fromMap,
  );

  /// 중기해상예보조회 (`getMidSeaFcst`).
  ///
  /// Example [regionId]: `'12A20000'` (서해중부).
  KoreaDataTask<KoreaDataResponse<MidSeaItem>> fetchSea({
    required String regionId,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) => _fetchRegion(
    path: KmaApiConfig.midTermSeaPath,
    regionId: regionId,
    baseTime: baseTime,
    pageNo: pageNo,
    numOfRows: numOfRows,
    dataType: dataType,
    fromMap: MidSeaItem.fromMap,
  );

  KoreaDataTask<KoreaDataResponse<T>> _fetchRegion<T>({
    required String path,
    required String regionId,
    required WeatherBaseTime? baseTime,
    required int pageNo,
    required int numOfRows,
    required DataType? dataType,
    required T Function(Map<String, dynamic> map) fromMap,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _gateway.fetch(
      path: path,
      dataType: effectiveType,
      buildQuery: () => _query
          .buildRegion(
            regionId: regionId,
            baseTime: baseTime,
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQueryParameters(),
      fromMap: fromMap,
    );
  }
}
