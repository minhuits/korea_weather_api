import 'package:korea_data_core/korea_data_core.dart'
    show DataPortalClient, DataPortalGateway, DataPortalResponseTask, DataType;
import 'package:korea_weather_api/src/index.dart'
    show
        KmaApiConfig,
        MidLandCode,
        MidLandItem,
        MidOutlookItem,
        MidOutlookRequestQuery,
        MidQuery,
        MidRegionRequestQuery,
        MidSeaCode,
        MidSeaItem,
        MidStation,
        MidStationCode,
        MidTemperatureCode,
        MidTemperatureItem,
        WeatherBaseTime,
        WeatherBaseTimeResolution;

/// Thin endpoint facade for KMA 중기예보 조회서비스 (`MidFcstInfoService`).
///
/// Delegates request validation/assembly to [MidQuery] and
/// HTTP dispatch/parsing/error boundaries to [DataPortalGateway].
final class MidForecastService {
  MidForecastService({
    required String serviceKey,
    required DataPortalClient client,
    this.defaultDataType = DataType.json,
    Duration? timeout,
  }) : _query = MidQuery(serviceKey: serviceKey),
       _gateway = DataPortalGateway(client: client, timeout: timeout);

  final MidQuery _query;
  final DataPortalGateway _gateway;

  /// Default response format (`JSON` or `XML`).
  final DataType defaultDataType;

  /// Finds 중기전망조회 (`getMidFcst`) by [station].
  ///
  /// Accepts [MidStation] enum values or [MidStationCode.query].
  /// Defaults to [MidStation.nationwide] (`'108'`).
  DataPortalResponseTask<MidOutlookItem> findOutlookByStation({
    MidStationCode station = MidStation.nationwide,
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
  /// Accepts `MidLandRegion` enum values or [MidLandCode.query].
  DataPortalResponseTask<MidLandItem> findLandByRegion({
    required MidLandCode region,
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
  /// Accepts `MidTemperatureRegion` enum values or
  /// [MidTemperatureCode.query].
  DataPortalResponseTask<MidTemperatureItem> findTemperatureByRegion({
    required MidTemperatureCode region,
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
  /// Accepts `MidSeaRegion` enum values or [MidSeaCode.query].
  DataPortalResponseTask<MidSeaItem> findSeaByRegion({
    required MidSeaCode region,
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
