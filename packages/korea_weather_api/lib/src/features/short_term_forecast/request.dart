import 'package:superclass/superclass.dart';

import 'package:korea_data_core/korea_data_core.dart'
    show
        DataType,
        KoreaLocation,
        CompactDateTimeX,
        QueryValidator,
        ServiceKeyNormalizer;
import 'package:korea_weather_api/src/index.dart'
    show ForecastFileType, ShortTermDateTimeResolver, WeatherBaseTime;

part 'request.superclass.dart';

/// Base query parameters shared across KMA `VilageFcstInfoService_2.0` APIs.
class KmaBaseRequest {
  const KmaBaseRequest({
    required this.serviceKey,
    required this.pageNo,
    required this.numOfRows,
    required this.dataType,
    required this.baseDateTime,
  });

  final String serviceKey;
  final int pageNo;
  final int numOfRows;
  final DataType dataType;

  /// Resolved KST timestamp formatted to `base_date`/`base_time` or `basedatetime`
  /// at the HTTP query boundary.
  final DateTime baseDateTime;
}

/// Grid parameters shared by 초단기실황, 초단기예보, and 단기예보.
class GridForecastFields {
  const GridForecastFields({required this.nx, required this.ny});

  final int nx;
  final int ny;
}

/// Parameters specific to 예보버전조회 (`getFcstVersion`).
class ForecastVersionFields {
  const ForecastVersionFields({required this.fileType});

  final ForecastFileType fileType;
}

/// Merged request DTO for 초단기실황 / 초단기예보 / 단기예보 generated via `superclass`.
@Superclass(apply: [Merge<KmaBaseRequest, GridForecastFields>()])
typedef GridForecastRequest = $GridForecastRequest;

/// Merged request DTO for 예보버전조회 generated via `superclass`.
@Superclass(apply: [Merge<KmaBaseRequest, ForecastVersionFields>()])
typedef ForecastVersionRequest = $ForecastVersionRequest;

/// Converts [GridForecastRequest] into KMA query parameters.
extension GridForecastRequestX on GridForecastRequest {
  Map<String, String> toQueryParameters() => {
    'serviceKey': serviceKey,
    'pageNo': '$pageNo',
    'numOfRows': '$numOfRows',
    'dataType': dataType.queryValue,
    'base_date': baseDateTime.toCompactDate(),
    'base_time': baseDateTime.toCompactTime(),
    'nx': '$nx',
    'ny': '$ny',
  };
}

/// Converts [ForecastVersionRequest] into KMA query parameters.
extension ForecastVersionRequestX on ForecastVersionRequest {
  Map<String, String> toQueryParameters() => {
    'serviceKey': serviceKey,
    'pageNo': '$pageNo',
    'numOfRows': '$numOfRows',
    'dataType': dataType.queryValue,
    'ftype': fileType.queryValue,
    'basedatetime': baseDateTime.toCompactDateTime(),
  };
}

/// Builds validated `superclass` request DTOs for KMA `VilageFcstInfoService_2.0`.
final class ShortTermRequestBuilder {
  ShortTermRequestBuilder({required String serviceKey})
    : _serviceKey = ServiceKeyNormalizer.normalize(serviceKey);

  final String _serviceKey;

  GridForecastRequest buildUltraShortNowcast({
    required KoreaLocation location,
    required WeatherBaseTime? baseTime,
    required int pageNo,
    required int numOfRows,
    required DataType dataType,
  }) => _buildGridRequest(
    location: location,
    baseTime: baseTime,
    pageNo: pageNo,
    numOfRows: numOfRows,
    dataType: dataType,
    resolveTime: ShortTermDateTimeResolver.resolveUltraShortNowcast,
  );

  GridForecastRequest buildUltraShortForecast({
    required KoreaLocation location,
    required WeatherBaseTime? baseTime,
    required int pageNo,
    required int numOfRows,
    required DataType dataType,
  }) => _buildGridRequest(
    location: location,
    baseTime: baseTime,
    pageNo: pageNo,
    numOfRows: numOfRows,
    dataType: dataType,
    resolveTime: ShortTermDateTimeResolver.resolveUltraShortForecast,
  );

  GridForecastRequest buildShortTermForecast({
    required KoreaLocation location,
    required WeatherBaseTime? baseTime,
    required int pageNo,
    required int numOfRows,
    required DataType dataType,
  }) => _buildGridRequest(
    location: location,
    baseTime: baseTime,
    pageNo: pageNo,
    numOfRows: numOfRows,
    dataType: dataType,
    resolveTime: ShortTermDateTimeResolver.resolveShortTermForecast,
  );

  ForecastVersionRequest buildForecastVersion({
    required ForecastFileType fileType,
    required WeatherBaseTime? baseTime,
    required int pageNo,
    required int numOfRows,
    required DataType dataType,
  }) {
    QueryValidator.validatePagination(pageNo: pageNo, numOfRows: numOfRows);
    return ForecastVersionRequest(
      serviceKey: _serviceKey,
      pageNo: pageNo,
      numOfRows: numOfRows,
      dataType: dataType,
      baseDateTime: ShortTermDateTimeResolver.resolveForecastVersion(
        fileType,
        baseTime ?? WeatherBaseTime.auto(),
      ),
      fileType: fileType,
    );
  }

  GridForecastRequest _buildGridRequest({
    required KoreaLocation location,
    required WeatherBaseTime? baseTime,
    required int pageNo,
    required int numOfRows,
    required DataType dataType,
    required DateTime Function(WeatherBaseTime) resolveTime,
  }) {
    QueryValidator.validatePagination(pageNo: pageNo, numOfRows: numOfRows);
    return GridForecastRequest(
      serviceKey: _serviceKey,
      pageNo: pageNo,
      numOfRows: numOfRows,
      dataType: dataType,
      baseDateTime: resolveTime(baseTime ?? WeatherBaseTime.auto()),
      nx: location.nx,
      ny: location.ny,
    );
  }
}
