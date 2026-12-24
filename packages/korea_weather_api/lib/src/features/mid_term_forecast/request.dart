import 'package:luthor/luthor.dart';
import 'package:string_extensions/string_extensions.dart';
import 'package:superclass/superclass.dart';

import 'package:korea_data_core/korea_data_core.dart'
    show
        DataPortalDateTime,
        DataType,
        DataPortalException,
        PaginationQuery,
        ServiceKey;
import 'package:korea_weather_api/src/index.dart'
    show KmaBaseRequest, MidTermSchedule, WeatherBaseTime;

part 'request.superclass.dart';

/// Station ID parameter for 중기전망조회 (`getMidFcst`).
class MidStationFields {
  const MidStationFields({required this.stnId});

  /// 지점번호 (예: 전국 `108`, 서울·인천·경기 `109`).
  final String stnId;
}

/// Region code parameter for 중기육상/중기기온/중기해상조회 (`regId`).
class MidRegionFields {
  const MidRegionFields({required this.regId});

  /// 예보구역코드 (예: 서울·인천·경기 육상 `11B00000`, 서울 기온 `11B10101`).
  final String regId;
}

/// Merged request DTO for 중기전망조회 (`getMidFcst`) generated via `superclass`.
@Superclass(apply: [Merge<KmaBaseRequest, MidStationFields>()])
typedef MidOutlookRequest = $MidOutlookRequest;

/// Merged request DTO for 중기육상/중기기온/중기해상조회 generated via `superclass`.
@Superclass(apply: [Merge<KmaBaseRequest, MidRegionFields>()])
typedef MidRegionRequest = $MidRegionRequest;

/// Converts [MidOutlookRequest] into KMA `MidFcstInfoService` query parameters.
extension MidOutlookRequestQuery on MidOutlookRequest {
  Map<String, String> toQuery() => {
    'serviceKey': serviceKey,
    'pageNo': '$pageNo',
    'numOfRows': '$numOfRows',
    'dataType': dataType.queryValue,
    'stnId': stnId,
    'tmFc': baseDateTime.toDateTime(),
  };
}

/// Converts [MidRegionRequest] into KMA `MidFcstInfoService` query parameters.
extension MidRegionRequestQuery on MidRegionRequest {
  Map<String, String> toQuery() => {
    'serviceKey': serviceKey,
    'pageNo': '$pageNo',
    'numOfRows': '$numOfRows',
    'dataType': dataType.queryValue,
    'regId': regId,
    'tmFc': baseDateTime.toDateTime(),
  };
}

/// Builds `luthor`-validated `superclass` request DTOs for KMA `MidFcstInfoService`.
final class MidTermQuery {
  MidTermQuery({required String serviceKey})
    : _serviceKey = ServiceKey.normalize(serviceKey);

  static final _codeValidator = l
      .string()
      .min(1, message: 'Code must not be empty.')
      .required();

  final String _serviceKey;

  MidOutlookRequest buildOutlook({
    required String stationId,
    required WeatherBaseTime? baseTime,
    required int pageNo,
    required int numOfRows,
    required DataType dataType,
  }) {
    PaginationQuery.validate(pageNo: pageNo, numOfRows: numOfRows);
    final normalizedStationId = _validateCode(
      stationId,
      fieldName: 'stationId',
    );
    return MidOutlookRequest(
      serviceKey: _serviceKey,
      pageNo: pageNo,
      numOfRows: numOfRows,
      dataType: dataType,
      baseDateTime: MidTermSchedule.find(baseTime ?? WeatherBaseTime.auto()),
      stnId: normalizedStationId,
    );
  }

  MidRegionRequest buildRegion({
    required String regionId,
    required WeatherBaseTime? baseTime,
    required int pageNo,
    required int numOfRows,
    required DataType dataType,
  }) {
    PaginationQuery.validate(pageNo: pageNo, numOfRows: numOfRows);
    final normalizedRegionId = _validateCode(regionId, fieldName: 'regionId');
    return MidRegionRequest(
      serviceKey: _serviceKey,
      pageNo: pageNo,
      numOfRows: numOfRows,
      dataType: dataType,
      baseDateTime: MidTermSchedule.find(baseTime ?? WeatherBaseTime.auto()),
      regId: normalizedRegionId,
    );
  }

  String _validateCode(String raw, {required String fieldName}) {
    final trimmed = raw.trim();
    if (trimmed.isBlank ||
        _codeValidator.validate(trimmed) is ValidationFailure) {
      throw DataPortalException.validation(
        '$fieldName must not be empty or blank.',
        value: raw,
      );
    }
    return trimmed;
  }
}
