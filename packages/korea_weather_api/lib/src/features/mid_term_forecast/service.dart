import 'package:korea_data_core/korea_data_core.dart'
    show
        DataType,
        DataPortalGateway,
        DataPortalClient,
        DataPortalResponse,
        DataPortalTask;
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
/// HTTP dispatch/parsing/error boundaries to [DataPortalGateway].
final class MidTermForecastService {
  MidTermForecastService({
    required String serviceKey,
    required DataPortalClient httpClient,
    this.defaultDataType = DataType.json,
    Duration? timeout,
  }) : _query = MidTermQuery(serviceKey: serviceKey),
       _gateway = DataPortalGateway(httpClient: httpClient, timeout: timeout);

  final MidTermQuery _query;
  final DataPortalGateway _gateway;

  /// Default response format (`JSON` or `XML`).
  final DataType defaultDataType;

  /// Fetches 중기전망조회 (`getMidFcst`).
  ///
  /// [stationId] defaults to `'108'` (전국).
  DataPortalTask<DataPortalResponse<MidOutlookItem>> fetchOutlook({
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

  /// Fetches 중기육상예보조회 (`getMidLandFcst`).
  ///
  /// Example [regionId]: `'11B00000'` (서울·인천·경기도).
  DataPortalTask<DataPortalResponse<MidLandItem>> fetchLand({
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

  /// Fetches 중기기온조회 (`getMidTa`).
  ///
  /// Example [regionId]: `'11B10101'` (서울).
  DataPortalTask<DataPortalResponse<MidTemperatureItem>> fetchTemperature({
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

  /// Fetches 중기해상예보조회 (`getMidSeaFcst`).
  ///
  /// Example [regionId]: `'12A20000'` (서해중부).
  DataPortalTask<DataPortalResponse<MidSeaItem>> fetchSea({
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

  DataPortalTask<DataPortalResponse<T>> _fetchRegion<T>({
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
