import 'package:superclass/superclass.dart';
import 'package:zard/zard.dart';

import 'package:airkorea_api/src/index.dart'
    show AirDataTerm, AirKoreaApiConfig, AirPollutantCode;
import 'package:korea_data_core/korea_data_core.dart'
    show DataPortalException, DataType, PaginationQuery, ServiceKey;

part 'request.superclass.dart';

/// Base query parameters shared across AirKorea Open APIs.
class AirKoreaBaseRequest {
  const AirKoreaBaseRequest({
    required this.serviceKey,
    required this.returnType,
    required this.pageNo,
    required this.numOfRows,
  });

  final String serviceKey;
  final DataType returnType;
  final int pageNo;
  final int numOfRows;
}

/// Parameters specific to 측정소별 실시간 측정정보 조회 (`getMsrstnAcctoRltmMesureDnsty`).
class StationRealtimeFields {
  const StationRealtimeFields({
    required this.stationName,
    required this.dataTerm,
    required this.ver,
  });

  final String stationName;
  final AirDataTerm dataTerm;
  final String ver;
}

/// Parameters specific to 시도별 실시간 측정정보 조회 (`getCtprvnRltmMesureDnsty`).
class SidoRealtimeFields {
  const SidoRealtimeFields({required this.sidoName, required this.ver});

  final String sidoName;
  final String ver;
}

/// Parameters specific to 대기질 예보통보 조회 (`getMinuDustFrcstDspth`).
class AirForecastFields {
  const AirForecastFields({this.searchDate, this.informCode});

  final DateTime? searchDate;
  final AirPollutantCode? informCode;
}

/// Merged request DTO for 측정소별 실시간 측정정보 조회 generated via `superclass`.
@Superclass(
  apply: [Merge<AirKoreaBaseRequest, StationRealtimeFields>()],
  includeJsonSerialization: false,
)
typedef StationRealtimeRequest = $StationRealtimeRequest;

/// Merged request DTO for 시도별 실시간 측정정보 조회 generated via `superclass`.
@Superclass(
  apply: [Merge<AirKoreaBaseRequest, SidoRealtimeFields>()],
  includeJsonSerialization: false,
)
typedef SidoRealtimeRequest = $SidoRealtimeRequest;

/// Merged request DTO for 대기질 예보통보 조회 generated via `superclass`.
@Superclass(
  apply: [Merge<AirKoreaBaseRequest, AirForecastFields>()],
  includeJsonSerialization: false,
)
typedef AirForecastRequest = $AirForecastRequest;

/// Converts [StationRealtimeRequest] into AirKorea query parameters.
extension StationRealtimeRequestQuery on StationRealtimeRequest {
  Map<String, String> toQuery() => {
    'serviceKey': serviceKey,
    'returnType': returnType.name,
    'pageNo': '$pageNo',
    'numOfRows': '$numOfRows',
    'stationName': stationName,
    'dataTerm': dataTerm.queryValue,
    'ver': ver,
  };
}

/// Converts [SidoRealtimeRequest] into AirKorea query parameters.
extension SidoRealtimeRequestQuery on SidoRealtimeRequest {
  Map<String, String> toQuery() => {
    'serviceKey': serviceKey,
    'returnType': returnType.name,
    'pageNo': '$pageNo',
    'numOfRows': '$numOfRows',
    'sidoName': sidoName,
    'ver': ver,
  };
}

/// Converts [AirForecastRequest] into AirKorea query parameters.
extension AirForecastRequestQuery on AirForecastRequest {
  Map<String, String> toQuery() => {
    'serviceKey': serviceKey,
    'returnType': returnType.name,
    'pageNo': '$pageNo',
    'numOfRows': '$numOfRows',
    if (searchDate case final date?) 'searchDate': _formatHyphenDate(date),
    'informCode': ?informCode?.queryValue,
  };
}

String _formatHyphenDate(DateTime dateTime) =>
    '${dateTime.year.toString().padLeft(4, '0')}-'
    '${dateTime.month.toString().padLeft(2, '0')}-'
    '${dateTime.day.toString().padLeft(2, '0')}';

/// Builds validated `superclass` request DTOs for AirKorea `ArpltnInforInqireSvc`.
final class AirPollutionQuery {
  AirPollutionQuery({required String serviceKey})
    : _serviceKey = ServiceKey.normalize(serviceKey);

  static final _nonBlankTextSchema = z.string().min(
    1,
    message: 'Value must not be empty',
  );

  final String _serviceKey;

  StationRealtimeRequest buildStationRealtime({
    required String stationName,
    required DataType returnType,
    AirDataTerm dataTerm = AirDataTerm.daily,
    String version = AirKoreaApiConfig.stationRealtimeVersion,
    int pageNo = 1,
    int numOfRows = 100,
  }) {
    PaginationQuery.validate(pageNo: pageNo, numOfRows: numOfRows);
    return StationRealtimeRequest(
      serviceKey: _serviceKey,
      returnType: returnType,
      pageNo: pageNo,
      numOfRows: numOfRows,
      stationName: _validateText(stationName, fieldName: 'stationName'),
      dataTerm: dataTerm,
      ver: _validateText(version, fieldName: 'version'),
    );
  }

  SidoRealtimeRequest buildSidoRealtime({
    required String sidoName,
    required DataType returnType,
    String version = AirKoreaApiConfig.sidoRealtimeVersion,
    int pageNo = 1,
    int numOfRows = 100,
  }) {
    PaginationQuery.validate(pageNo: pageNo, numOfRows: numOfRows);
    return SidoRealtimeRequest(
      serviceKey: _serviceKey,
      returnType: returnType,
      pageNo: pageNo,
      numOfRows: numOfRows,
      sidoName: _validateText(sidoName, fieldName: 'sidoName'),
      ver: _validateText(version, fieldName: 'version'),
    );
  }

  AirForecastRequest buildForecast({
    required DataType returnType,
    DateTime? searchDate,
    AirPollutantCode? informCode,
    int pageNo = 1,
    int numOfRows = 100,
  }) {
    PaginationQuery.validate(pageNo: pageNo, numOfRows: numOfRows);
    return AirForecastRequest(
      serviceKey: _serviceKey,
      returnType: returnType,
      pageNo: pageNo,
      numOfRows: numOfRows,
      searchDate: searchDate,
      informCode: informCode,
    );
  }

  String _validateText(String rawValue, {required String fieldName}) {
    final trimmed = rawValue.trim();
    final result = _nonBlankTextSchema.safeParse(trimmed);
    if (!result.success) {
      throw DataPortalException.validation(
        '$fieldName must not be empty.',
        value: rawValue,
      );
    }
    return trimmed;
  }
}
