import 'package:korea_data_core/korea_data_core.dart'
    show
        DataPortalClient,
        DataPortalException,
        DataPortalGateway,
        DataPortalResponseTask,
        DataType,
        KoreaLocation;
import 'package:korea_weather_api/src/index.dart'
    show
        ForecastFileType,
        ForecastVersionItem,
        ForecastVersionRequestQuery,
        GridForecastRequestQuery,
        KmaApiConfig,
        ShortTermForecastItem,
        ShortTermQuery,
        UltraShortForecastItem,
        UltraShortNowcastItem,
        WeatherBaseTime;

/// Thin endpoint facade for KMA 단기예보 조회서비스 (`VilageFcstInfoService_2.0`).
///
/// Delegates request validation/assembly to [ShortTermQuery] and
/// HTTP dispatch/parsing/error boundaries to [DataPortalGateway].
final class ShortTermForecastService {
  ShortTermForecastService({
    required String serviceKey,
    required DataPortalClient client,
    this.defaultDataType = DataType.json,
    Duration? timeout,
  }) : _query = ShortTermQuery(serviceKey: serviceKey),
       _gateway = DataPortalGateway(client: client, timeout: timeout);

  final ShortTermQuery _query;
  final DataPortalGateway _gateway;

  /// Default response format (`JSON` or `XML`).
  final DataType defaultDataType;

  /// Finds 초단기실황조회 (`getUltraSrtNcst`) by [location].
  ///
  /// Pass [dateTime] for automatic KMA release-time resolution, or [baseTime]
  /// for explicit control (e.g. [WeatherBaseTime.exact]).
  DataPortalResponseTask<UltraShortNowcastItem> findNowcastByLocation({
    KoreaLocation location = KoreaLocation.seoul,
    DateTime? dateTime,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 100,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _gateway.fetch(
      path: KmaApiConfig.ultraShortNowcastPath,
      dataType: effectiveType,
      buildQuery: () => _query
          .buildNowcast(
            location: location,
            baseTime: _resolveBaseTime(dateTime: dateTime, baseTime: baseTime),
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQuery(),
      fromMap: UltraShortNowcastItem.fromMap,
    );
  }

  /// Finds 초단기예보조회 (`getUltraSrtFcst`) by [location].
  ///
  /// Pass [dateTime] for automatic KMA release-time resolution, or [baseTime]
  /// for explicit control (e.g. [WeatherBaseTime.exact]).
  DataPortalResponseTask<UltraShortForecastItem> findUltraForecastByLocation({
    KoreaLocation location = KoreaLocation.seoul,
    DateTime? dateTime,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 100,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _gateway.fetch(
      path: KmaApiConfig.ultraShortForecastPath,
      dataType: effectiveType,
      buildQuery: () => _query
          .buildUltraForecast(
            location: location,
            baseTime: _resolveBaseTime(dateTime: dateTime, baseTime: baseTime),
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQuery(),
      fromMap: UltraShortForecastItem.fromMap,
    );
  }

  /// Finds 단기예보조회 (`getVilageFcst`) by [location].
  ///
  /// Pass [dateTime] for automatic KMA release-time resolution, or [baseTime]
  /// for explicit control (e.g. [WeatherBaseTime.exact]).
  DataPortalResponseTask<ShortTermForecastItem> findForecastByLocation({
    KoreaLocation location = KoreaLocation.seoul,
    DateTime? dateTime,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 1000,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _gateway.fetch(
      path: KmaApiConfig.shortTermForecastPath,
      dataType: effectiveType,
      buildQuery: () => _query
          .buildForecast(
            location: location,
            baseTime: _resolveBaseTime(dateTime: dateTime, baseTime: baseTime),
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQuery(),
      fromMap: ShortTermForecastItem.fromMap,
    );
  }

  /// Finds 예보버전조회 (`getFcstVersion`) by [fileType].
  ///
  /// Pass [dateTime] for automatic KMA release-time resolution, or [baseTime]
  /// for explicit control (e.g. [WeatherBaseTime.exact]).
  DataPortalResponseTask<ForecastVersionItem> findVersionByFileType({
    ForecastFileType fileType = ForecastFileType.odam,
    DateTime? dateTime,
    WeatherBaseTime? baseTime,
    int pageNo = 1,
    int numOfRows = 10,
    DataType? dataType,
  }) {
    final effectiveType = dataType ?? defaultDataType;
    return _gateway.fetch(
      path: KmaApiConfig.forecastVersionPath,
      dataType: effectiveType,
      buildQuery: () => _query
          .buildVersion(
            fileType: fileType,
            baseTime: _resolveBaseTime(dateTime: dateTime, baseTime: baseTime),
            pageNo: pageNo,
            numOfRows: numOfRows,
            dataType: effectiveType,
          )
          .toQuery(),
      fromMap: ForecastVersionItem.fromMap,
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
}
