import 'package:korea_data_core/korea_data_core.dart'
    show DataPortalClient, DataPortalGateway, DataPortalResponseTask, DataType;
import 'package:korea_weather_api/src/index.dart'
    show
        KmaApiConfig,
        MidLandItem,
        MidOutlookItem,
        MidOutlookRequestQuery,
        MidRegionRequestQuery,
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
    required DataPortalClient client,
    this.defaultDataType = DataType.json,
    Duration? timeout,
  }) : _query = MidTermQuery(serviceKey: serviceKey),
       _gateway = DataPortalGateway(client: client, timeout: timeout);

  final MidTermQuery _query;
  final DataPortalGateway _gateway;

  /// Default response format (`JSON` or `XML`).
  final DataType defaultDataType;

  /// Finds 중기전망조회 (`getMidFcst`) by [stationId].
  ///
  /// [stationId] defaults to `'108'` (전국).
  DataPortalResponseTask<MidOutlookItem> findOutlookByStation({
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
          .toQuery(),
      fromMap: MidOutlookItem.fromMap,
    );
  }

  /// Finds 중기육상예보조회 (`getMidLandFcst`) by [regionId].
  ///
  /// Example [regionId]: `'11B00000'` (서울·인천·경기도).
  DataPortalResponseTask<MidLandItem> findLandByRegion({
    required String regionId,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) => _findRegion(
    path: KmaApiConfig.midTermLandPath,
    regionId: regionId,
    baseTime: baseTime,
    pageNo: pageNo,
    numOfRows: numOfRows,
    dataType: dataType,
    fromMap: MidLandItem.fromMap,
  );

  /// Finds 중기기온조회 (`getMidTa`) by [regionId].
  ///
  /// Example [regionId]: `'11B10101'` (서울).
  DataPortalResponseTask<MidTemperatureItem> findTemperatureByRegion({
    required String regionId,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) => _findRegion(
    path: KmaApiConfig.midTermTemperaturePath,
    regionId: regionId,
    baseTime: baseTime,
    pageNo: pageNo,
    numOfRows: numOfRows,
    dataType: dataType,
    fromMap: MidTemperatureItem.fromMap,
  );

  /// Finds 중기해상예보조회 (`getMidSeaFcst`) by [regionId].
  ///
  /// Example [regionId]: `'12A20000'` (서해중부).
  DataPortalResponseTask<MidSeaItem> findSeaByRegion({
    required String regionId,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) => _findRegion(
    path: KmaApiConfig.midTermSeaPath,
    regionId: regionId,
    baseTime: baseTime,
    pageNo: pageNo,
    numOfRows: numOfRows,
    dataType: dataType,
    fromMap: MidSeaItem.fromMap,
  );

  DataPortalResponseTask<T> _findRegion<T>({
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
          .toQuery(),
      fromMap: fromMap,
    );
  }
}
