import 'package:korea_data_core/korea_data_core.dart'
    show
        DataPortalClient,
        DataPortalException,
        DataPortalGateway,
        DataPortalResponseTask,
        DataType;
import 'package:korea_weather_api/src/index.dart'
    show
        KmaApiConfig,
        MidLandItem,
        MidOutlookItem,
        MidOutlookRequestQuery,
        MidRegionRequestQuery,
        MidSeaItem,
        MidTemperatureItem,
        MidTermLandRegion,
        MidTermQuery,
        MidTermSeaRegion,
        MidTermStation,
        MidTermTemperatureRegion,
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

  /// Finds 중기전망조회 (`getMidFcst`) by [station] or raw [stationId].
  ///
  /// Defaults to [MidTermStation.nationwide] (`'108'`) when both are omitted.
  /// Returns `Left(DataPortalException.validation)` if both are provided.
  DataPortalResponseTask<MidOutlookItem> findOutlookByStation({
    MidTermStation? station,
    String? stationId,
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
            stationId: _resolveCode(
              enumCode: station?.code,
              rawCode: stationId,
              enumParam: 'station',
              rawParam: 'stationId',
              defaultCode: MidTermStation.nationwide.code,
            ),
            baseTime: _resolveBaseTime(dateTime: dateTime, baseTime: baseTime),
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQuery(),
      fromMap: MidOutlookItem.fromMap,
    );
  }

  /// Finds 중기육상예보조회 (`getMidLandFcst`) by [region] or raw [regionId].
  ///
  /// Example: `region: MidTermLandRegion.seoulIncheonGyeonggi` or
  /// `regionId: '11B00000'`.
  DataPortalResponseTask<MidLandItem> findLandByRegion({
    MidTermLandRegion? region,
    String? regionId,
    DateTime? dateTime,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) => _findRegion(
    path: KmaApiConfig.midTermLandPath,
    enumCode: region?.code,
    regionId: regionId,
    dateTime: dateTime,
    baseTime: baseTime,
    pageNo: pageNo,
    numOfRows: numOfRows,
    dataType: dataType,
    fromMap: MidLandItem.fromMap,
  );

  /// Finds 중기기온조회 (`getMidTa`) by [region] or raw [regionId].
  ///
  /// Example: `region: MidTermTemperatureRegion.seoul` or
  /// `regionId: '11B10101'`.
  DataPortalResponseTask<MidTemperatureItem> findTemperatureByRegion({
    MidTermTemperatureRegion? region,
    String? regionId,
    DateTime? dateTime,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) => _findRegion(
    path: KmaApiConfig.midTermTemperaturePath,
    enumCode: region?.code,
    regionId: regionId,
    dateTime: dateTime,
    baseTime: baseTime,
    pageNo: pageNo,
    numOfRows: numOfRows,
    dataType: dataType,
    fromMap: MidTemperatureItem.fromMap,
  );

  /// Finds 중기해상예보조회 (`getMidSeaFcst`) by [region] or raw [regionId].
  ///
  /// Example: `region: MidTermSeaRegion.westSeaCentral` or
  /// `regionId: '12A20000'`.
  DataPortalResponseTask<MidSeaItem> findSeaByRegion({
    MidTermSeaRegion? region,
    String? regionId,
    DateTime? dateTime,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) => _findRegion(
    path: KmaApiConfig.midTermSeaPath,
    enumCode: region?.code,
    regionId: regionId,
    dateTime: dateTime,
    baseTime: baseTime,
    pageNo: pageNo,
    numOfRows: numOfRows,
    dataType: dataType,
    fromMap: MidSeaItem.fromMap,
  );

  DataPortalResponseTask<T> _findRegion<T>({
    required String path,
    required String? enumCode,
    required String? regionId,
    required DateTime? dateTime,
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
            regionId: _resolveCode(
              enumCode: enumCode,
              rawCode: regionId,
              enumParam: 'region',
              rawParam: 'regionId',
            ),
            baseTime: _resolveBaseTime(dateTime: dateTime, baseTime: baseTime),
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQuery(),
      fromMap: fromMap,
    );
  }

  WeatherBaseTime? _resolveBaseTime({
    required DateTime? dateTime,
    required WeatherBaseTime? baseTime,
  }) {
    if (dateTime != null && baseTime != null) {
      throw DataPortalException.validation(
        'Specify either dateTime or baseTime, not both.',
      );
    }
    if (dateTime != null) return WeatherBaseTime.auto(dateTime);
    return baseTime;
  }

  String _resolveCode({
    required String? enumCode,
    required String? rawCode,
    required String enumParam,
    required String rawParam,
    String? defaultCode,
  }) {
    if (enumCode != null && rawCode != null) {
      throw DataPortalException.validation(
        'Specify either $enumParam or $rawParam, not both.',
      );
    }
    final resolved = enumCode ?? rawCode ?? defaultCode;
    if (resolved == null) {
      throw DataPortalException.validation(
        'Either $enumParam or $rawParam is required.',
      );
    }
    return resolved;
  }
}
