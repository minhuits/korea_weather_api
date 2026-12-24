/// Endpoint path constants for Korea Meteorological Administration (KMA) Open APIs.
abstract final class KmaApiConfig {
  /// Base path for 단기예보 조회서비스 (`VilageFcstInfoService_2.0`).
  static const String shortTermBasePath = '/1360000/VilageFcstInfoService_2.0';

  /// 초단기실황조회 endpoint path.
  static const String ultraShortNowcastPath =
      '$shortTermBasePath/getUltraSrtNcst';

  /// 초단기예보조회 endpoint path.
  static const String ultraShortForecastPath =
      '$shortTermBasePath/getUltraSrtFcst';

  /// 단기예보조회 endpoint path.
  static const String shortTermForecastPath =
      '$shortTermBasePath/getVilageFcst';

  /// 예보버전조회 endpoint path.
  static const String forecastVersionPath = '$shortTermBasePath/getFcstVersion';

  /// Base path for 중기예보 조회서비스 (`MidFcstInfoService`).
  static const String midTermBasePath = '/1360000/MidFcstInfoService';

  /// 중기전망조회 endpoint path.
  static const String midTermOutlookPath = '$midTermBasePath/getMidFcst';

  /// 중기육상예보조회 endpoint path.
  static const String midTermLandPath = '$midTermBasePath/getMidLandFcst';

  /// 중기기온조회 endpoint path.
  static const String midTermTemperaturePath = '$midTermBasePath/getMidTa';

  /// 중기해상예보조회 endpoint path.
  static const String midTermSeaPath = '$midTermBasePath/getMidSeaFcst';
}
