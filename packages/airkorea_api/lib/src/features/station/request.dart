import 'package:superclass/superclass.dart';
import 'package:zard/zard.dart';

import 'package:airkorea_api/src/index.dart'
    show AirKoreaApiConfig, AirKoreaBaseRequest;
import 'package:korea_data_core/korea_data_core.dart'
    show DataPortalException, DataType, PaginationQuery, ServiceKey;

part 'request.superclass.dart';

/// Parameters specific to 근접측정소 목록 조회 (`getNearbyMsrstnList`).
class NearbyStationFields {
  const NearbyStationFields({
    required this.tmX,
    required this.tmY,
    required this.ver,
  });

  final double tmX;
  final double tmY;
  final String ver;
}

/// Parameters specific to 측정소 목록 조회 (`getMsrstnList`).
class StationListFields {
  const StationListFields({this.addr, this.stationName});

  final String? addr;
  final String? stationName;
}

/// Parameters specific to TM 기준좌표 조회 (`getTMStdrCrdnt`).
class TmCoordinateFields {
  const TmCoordinateFields({required this.umdName});

  final String umdName;
}

/// Merged request DTO for 근접측정소 목록 조회 generated via `superclass`.
@Superclass(
  apply: [Merge<AirKoreaBaseRequest, NearbyStationFields>()],
  includeJsonSerialization: false,
)
typedef NearbyStationRequest = $NearbyStationRequest;

/// Merged request DTO for 측정소 목록 조회 generated via `superclass`.
@Superclass(
  apply: [Merge<AirKoreaBaseRequest, StationListFields>()],
  includeJsonSerialization: false,
)
typedef StationListRequest = $StationListRequest;

/// Merged request DTO for TM 기준좌표 조회 generated via `superclass`.
@Superclass(
  apply: [Merge<AirKoreaBaseRequest, TmCoordinateFields>()],
  includeJsonSerialization: false,
)
typedef TmCoordinateRequest = $TmCoordinateRequest;

/// Converts [NearbyStationRequest] into AirKorea query parameters.
extension NearbyStationRequestQuery on NearbyStationRequest {
  Map<String, String> toQuery() => {
    'serviceKey': serviceKey,
    'returnType': returnType.name,
    'pageNo': '$pageNo',
    'numOfRows': '$numOfRows',
    'tmX': '$tmX',
    'tmY': '$tmY',
    'ver': ver,
  };
}

/// Converts [StationListRequest] into AirKorea query parameters.
extension StationListRequestQuery on StationListRequest {
  Map<String, String> toQuery() => {
    'serviceKey': serviceKey,
    'returnType': returnType.name,
    'pageNo': '$pageNo',
    'numOfRows': '$numOfRows',
    'addr': ?addr,
    'stationName': ?stationName,
  };
}

/// Converts [TmCoordinateRequest] into AirKorea query parameters.
extension TmCoordinateRequestQuery on TmCoordinateRequest {
  Map<String, String> toQuery() => {
    'serviceKey': serviceKey,
    'returnType': returnType.name,
    'pageNo': '$pageNo',
    'numOfRows': '$numOfRows',
    'umdName': umdName,
  };
}

/// Builds validated `superclass` request DTOs for AirKorea `MsrstnInfoInqireSvc`.
final class StationQuery {
  StationQuery({required String serviceKey})
    : _serviceKey = ServiceKey.normalize(serviceKey);

  static final _nonBlankTextSchema = z.string().min(
    1,
    message: 'Value must not be empty',
  );

  final String _serviceKey;

  NearbyStationRequest buildNearby({
    required double tmX,
    required double tmY,
    required DataType returnType,
    String version = AirKoreaApiConfig.nearbyStationVersion,
    int pageNo = 1,
    int numOfRows = 10,
  }) {
    PaginationQuery.validate(pageNo: pageNo, numOfRows: numOfRows);
    if (!tmX.isFinite || !tmY.isFinite) {
      throw DataPortalException.validation(
        'tmX and tmY must be finite numbers.',
        value: {'tmX': tmX, 'tmY': tmY},
      );
    }
    return NearbyStationRequest(
      serviceKey: _serviceKey,
      returnType: returnType,
      pageNo: pageNo,
      numOfRows: numOfRows,
      tmX: tmX,
      tmY: tmY,
      ver: _validateText(version, fieldName: 'version'),
    );
  }

  StationListRequest buildList({
    required DataType returnType,
    String? address,
    String? stationName,
    int pageNo = 1,
    int numOfRows = 100,
  }) {
    PaginationQuery.validate(pageNo: pageNo, numOfRows: numOfRows);
    return StationListRequest(
      serviceKey: _serviceKey,
      returnType: returnType,
      pageNo: pageNo,
      numOfRows: numOfRows,
      addr: _normalizeOptional(address),
      stationName: _normalizeOptional(stationName),
    );
  }

  TmCoordinateRequest buildTmCoordinate({
    required String umdName,
    required DataType returnType,
    int pageNo = 1,
    int numOfRows = 100,
  }) {
    PaginationQuery.validate(pageNo: pageNo, numOfRows: numOfRows);
    return TmCoordinateRequest(
      serviceKey: _serviceKey,
      returnType: returnType,
      pageNo: pageNo,
      numOfRows: numOfRows,
      umdName: _validateText(umdName, fieldName: 'umdName'),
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

  String? _normalizeOptional(String? rawValue) {
    final trimmed = rawValue?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
