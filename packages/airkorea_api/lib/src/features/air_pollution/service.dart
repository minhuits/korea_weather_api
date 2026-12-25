import 'package:airkorea_api/src/index.dart'
    show
        AirDataTerm,
        AirForecastItem,
        AirForecastRequestQuery,
        AirKoreaApiConfig,
        AirMeasurementItem,
        AirPollutantCode,
        AirPollutionQuery,
        AirSido,
        SidoRealtimeRequestQuery,
        StationRealtimeRequestQuery;
import 'package:korea_data_core/korea_data_core.dart'
    show
        DataPortalClient,
        DataPortalException,
        DataPortalGateway,
        DataPortalResponseTask,
        DataType;

/// Thin endpoint facade for AirKorea 대기오염정보 조회서비스 (`ArpltnInforInqireSvc`).
///
/// Delegates request validation and assembly to [AirPollutionQuery] and
/// request dispatch, parsing, and error boundaries to [DataPortalGateway].
final class AirPollutionService {
  AirPollutionService({
    required String serviceKey,
    required DataPortalClient client,
    this.defaultDataType = DataType.json,
    Duration? timeout,
  }) : _query = AirPollutionQuery(serviceKey: serviceKey),
       _gateway = DataPortalGateway(client: client, timeout: timeout);

  final AirPollutionQuery _query;
  final DataPortalGateway _gateway;

  /// Default response format (`JSON` or `XML`).
  final DataType defaultDataType;

  /// Finds 측정소별 실시간 측정정보 조회 (`getMsrstnAcctoRltmMesureDnsty`).
  ///
  /// Example [stationName]: `'종로구'`, `'강남구'`.
  DataPortalResponseTask<AirMeasurementItem> findByStation({
    required String stationName,
    AirDataTerm dataTerm = AirDataTerm.daily,
    String version = AirKoreaApiConfig.stationRealtimeVersion,
    int pageNo = 1,
    int numOfRows = 100,
    DataType? dataType,
  }) {
    final type = dataType ?? defaultDataType;
    return _gateway.fetch<AirMeasurementItem>(
      path: AirKoreaApiConfig.stationRealtimePath,
      dataType: type,
      buildQuery: () => _query
          .buildStationRealtime(
            stationName: stationName,
            returnType: type,
            dataTerm: dataTerm,
            version: version,
            pageNo: pageNo,
            numOfRows: numOfRows,
          )
          .toQuery(),
      fromMap: AirMeasurementItem.fromMap,
    );
  }

  /// Finds 시도별 실시간 측정정보 조회 (`getCtprvnRltmMesureDnsty`) by [sido] or raw [sidoName].
  ///
  /// Example: `sido: AirSido.seoul` or `sidoName: '서울'`.
  /// Returns `Left(DataPortalException.validation)` if both or neither are provided.
  DataPortalResponseTask<AirMeasurementItem> findBySido({
    AirSido? sido,
    String? sidoName,
    String version = AirKoreaApiConfig.sidoRealtimeVersion,
    int pageNo = 1,
    int numOfRows = 100,
    DataType? dataType,
  }) {
    final type = dataType ?? defaultDataType;
    return _gateway.fetch<AirMeasurementItem>(
      path: AirKoreaApiConfig.sidoRealtimePath,
      dataType: type,
      buildQuery: () => _query
          .buildSidoRealtime(
            sidoName: _resolveSidoName(sido: sido, sidoName: sidoName),
            returnType: type,
            version: version,
            pageNo: pageNo,
            numOfRows: numOfRows,
          )
          .toQuery(),
      fromMap: AirMeasurementItem.fromMap,
    );
  }

  String _resolveSidoName({required AirSido? sido, required String? sidoName}) {
    if (sido != null && sidoName != null) {
      throw DataPortalException.validation(
        'Specify either sido or sidoName, not both.',
      );
    }
    final resolved = sido?.queryValue ?? sidoName;
    if (resolved == null) {
      throw DataPortalException.validation(
        'Either sido or sidoName is required.',
      );
    }
    return resolved;
  }

  /// Finds all 대기질 예보통보 조회 (`getMinuDustFrcstDspth`) notifications.
  DataPortalResponseTask<AirForecastItem> findAllForecasts({
    DateTime? searchDate,
    AirPollutantCode? informCode,
    int pageNo = 1,
    int numOfRows = 100,
    DataType? dataType,
  }) {
    final type = dataType ?? defaultDataType;
    return _gateway.fetch<AirForecastItem>(
      path: AirKoreaApiConfig.airForecastPath,
      dataType: type,
      buildQuery: () => _query
          .buildForecast(
            returnType: type,
            searchDate: searchDate,
            informCode: informCode,
            pageNo: pageNo,
            numOfRows: numOfRows,
          )
          .toQuery(),
      fromMap: AirForecastItem.fromMap,
    );
  }
}
