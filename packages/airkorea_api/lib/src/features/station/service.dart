import 'package:airkorea_api/src/index.dart'
    show
        AirKoreaApiConfig,
        NearbyStationItem,
        NearbyStationRequestQuery,
        StationItem,
        StationListRequestQuery,
        StationQuery,
        TmCoordinateItem,
        TmCoordinateRequestQuery;
import 'package:korea_data_core/korea_data_core.dart'
    show DataPortalClient, DataPortalGateway, DataPortalResponseTask, DataType;

/// Thin endpoint facade for AirKorea 측정소정보 조회서비스 (`MsrstnInfoInqireSvc`).
///
/// Delegates request validation and assembly to [StationQuery] and
/// request dispatch, parsing, and error boundaries to [DataPortalGateway].
final class StationService {
  StationService({
    required String serviceKey,
    required DataPortalClient client,
    this.defaultDataType = DataType.json,
    Duration? timeout,
  }) : _query = StationQuery(serviceKey: serviceKey),
       _gateway = DataPortalGateway(client: client, timeout: timeout);

  final StationQuery _query;
  final DataPortalGateway _gateway;

  /// Default response format (`JSON` or `XML`).
  final DataType defaultDataType;

  /// Finds all nearby stations via 근접측정소 목록 조회 (`getNearbyMsrstnList`).
  DataPortalResponseTask<NearbyStationItem> findAllNearby({
    required double tmX,
    required double tmY,
    String version = AirKoreaApiConfig.nearbyStationVersion,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) {
    final type = dataType ?? defaultDataType;
    return _gateway.fetch<NearbyStationItem>(
      path: AirKoreaApiConfig.nearbyStationPath,
      dataType: type,
      buildQuery: () => _query
          .buildNearby(
            tmX: tmX,
            tmY: tmY,
            returnType: type,
            version: version,
            pageNo: pageNo,
            numOfRows: numOfRows,
          )
          .toQuery(),
      fromMap: NearbyStationItem.fromMap,
    );
  }

  /// Finds all monitoring stations via 측정소 목록 조회 (`getMsrstnList`).
  DataPortalResponseTask<StationItem> findAll({
    String? address,
    String? stationName,
    int pageNo = 1,
    int numOfRows = 100,
    DataType? dataType,
  }) {
    final type = dataType ?? defaultDataType;
    return _gateway.fetch<StationItem>(
      path: AirKoreaApiConfig.stationListPath,
      dataType: type,
      buildQuery: () => _query
          .buildList(
            returnType: type,
            address: address,
            stationName: stationName,
            pageNo: pageNo,
            numOfRows: numOfRows,
          )
          .toQuery(),
      fromMap: StationItem.fromMap,
    );
  }

  /// Finds TM reference coordinates by 읍·면·동명 via TM 기준좌표 조회 (`getTMStdrCrdnt`).
  ///
  /// Example [umdName]: `'역삼동'`, `'종로1가'`.
  DataPortalResponseTask<TmCoordinateItem> findTmCoordinateByUmd({
    required String umdName,
    int pageNo = 1,
    int numOfRows = 100,
    DataType? dataType,
  }) {
    final type = dataType ?? defaultDataType;
    return _gateway.fetch<TmCoordinateItem>(
      path: AirKoreaApiConfig.tmCoordinatePath,
      dataType: type,
      buildQuery: () => _query
          .buildTmCoordinate(
            umdName: umdName,
            returnType: type,
            pageNo: pageNo,
            numOfRows: numOfRows,
          )
          .toQuery(),
      fromMap: TmCoordinateItem.fromMap,
    );
  }
}
