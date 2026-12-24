import 'package:string_extensions/string_extensions.dart';
import 'package:superclass/superclass.dart';
import 'package:zard/zard.dart';

import 'package:korea_data_core/korea_data_core.dart'
    show
        DataType,
        KoreaDataException,
        CompactDateTimeX,
        QueryValidator,
        ServiceKeyNormalizer;
import 'package:korea_weather_api/src/index.dart'
    show KmaBaseRequest, MidTermDateTimeResolver, WeatherBaseTime;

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
extension MidOutlookRequestX on MidOutlookRequest {
  Map<String, String> toQueryParameters() => {
    'serviceKey': serviceKey,
    'pageNo': '$pageNo',
    'numOfRows': '$numOfRows',
    'dataType': dataType.queryValue,
    'stnId': stnId,
    'tmFc': baseDateTime.toCompactDateTime(),
  };
}

/// Converts [MidRegionRequest] into KMA `MidFcstInfoService` query parameters.
extension MidRegionRequestX on MidRegionRequest {
  Map<String, String> toQueryParameters() => {
    'serviceKey': serviceKey,
    'pageNo': '$pageNo',
    'numOfRows': '$numOfRows',
    'dataType': dataType.queryValue,
    'regId': regId,
    'tmFc': baseDateTime.toCompactDateTime(),
  };
}

/// Builds `zard`-validated `superclass` request DTOs for KMA `MidFcstInfoService`.
final class MidTermRequestBuilder {
  MidTermRequestBuilder({required String serviceKey})
    : _serviceKey = ServiceKeyNormalizer.normalize(serviceKey);

  static final _codeSchema = z.string().min(
    1,
    message: 'Code must not be empty.',
  );

  final String _serviceKey;

  MidOutlookRequest buildOutlook({
    required String stnId,
    required WeatherBaseTime? baseTime,
    required int pageNo,
    required int numOfRows,
    required DataType dataType,
  }) {
    QueryValidator.validatePagination(pageNo: pageNo, numOfRows: numOfRows);
    final normalizedStnId = _validateCode(stnId, fieldName: 'stnId');
    return MidOutlookRequest(
      serviceKey: _serviceKey,
      pageNo: pageNo,
      numOfRows: numOfRows,
      dataType: dataType,
      baseDateTime: MidTermDateTimeResolver.resolve(
        baseTime ?? WeatherBaseTime.auto(),
      ),
      stnId: normalizedStnId,
    );
  }

  MidRegionRequest buildRegion({
    required String regId,
    required WeatherBaseTime? baseTime,
    required int pageNo,
    required int numOfRows,
    required DataType dataType,
  }) {
    QueryValidator.validatePagination(pageNo: pageNo, numOfRows: numOfRows);
    final normalizedRegId = _validateCode(regId, fieldName: 'regId');
    return MidRegionRequest(
      serviceKey: _serviceKey,
      pageNo: pageNo,
      numOfRows: numOfRows,
      dataType: dataType,
      baseDateTime: MidTermDateTimeResolver.resolve(
        baseTime ?? WeatherBaseTime.auto(),
      ),
      regId: normalizedRegId,
    );
  }

  String _validateCode(String raw, {required String fieldName}) {
    final trimmed = raw.trim();
    if (trimmed.isBlank || !_codeSchema.safeParse(trimmed).success) {
      throw KoreaDataException.validation(
        '$fieldName must not be empty or blank.',
        value: raw,
      );
    }
    return trimmed;
  }
}
