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
        MidTermLandCode,
        MidTermQuery,
        MidTermSeaCode,
        MidTermStation,
        MidTermStationCode,
        MidTermTemperatureCode,
        WeatherBaseTime,
        WeatherBaseTimeResolution;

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

  /// Finds 중기전망조회 (`getMidFcst`) by [station].
  ///
  /// Accepts [MidTermStation] enum values or [MidTermStationCode.query].
  /// Defaults to [MidTermStation.nationwide] (`'108'`).
  DataPortalResponseTask<MidOutlookItem> findOutlookByStation({
    MidTermStationCode station = MidTermStation.nationwide,
    DateTime? dateTime,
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
            stationId: station.code,
            baseTime: baseTime.resolveWith(dateTime),
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQuery(),
      fromMap: MidOutlookItem.fromMap,
    );
  }

  /// Finds 중기육상예보조회 (`getMidLandFcst`) by [region].
  ///
  /// Accepts `MidTermLandRegion` enum values or [MidTermLandCode.query].
  DataPortalResponseTask<MidLandItem> findLandByRegion({
    required MidTermLandCode region,
    DateTime? dateTime,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _gateway.fetch(
      path: KmaApiConfig.midTermLandPath,
      dataType: effectiveType,
      buildQuery: () => _query
          .buildRegion(
            regionId: region.code,
            baseTime: baseTime.resolveWith(dateTime),
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQuery(),
      fromMap: MidLandItem.fromMap,
    );
  }

  /// Finds 중기기온조회 (`getMidTa`) by [region].
  ///
  /// Accepts `MidTermTemperatureRegion` enum values or
  /// [MidTermTemperatureCode.query].
  DataPortalResponseTask<MidTemperatureItem> findTemperatureByRegion({
    required MidTermTemperatureCode region,
    DateTime? dateTime,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _gateway.fetch(
      path: KmaApiConfig.midTermTemperaturePath,
      dataType: effectiveType,
      buildQuery: () => _query
          .buildRegion(
            regionId: region.code,
            baseTime: baseTime.resolveWith(dateTime),
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQuery(),
      fromMap: MidTemperatureItem.fromMap,
    );
  }

  /// Finds 중기해상예보조회 (`getMidSeaFcst`) by [region].
  ///
  /// Accepts `MidTermSeaRegion` enum values or [MidTermSeaCode.query].
  DataPortalResponseTask<MidSeaItem> findSeaByRegion({
    required MidTermSeaCode region,
    DateTime? dateTime,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _gateway.fetch(
      path: KmaApiConfig.midTermSeaPath,
      dataType: effectiveType,
      buildQuery: () => _query
          .buildRegion(
            regionId: region.code,
            baseTime: baseTime.resolveWith(dateTime),
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQuery(),
      fromMap: MidSeaItem.fromMap,
    );
  }
}
