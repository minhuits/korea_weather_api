/// Endpoint path constants for Korea Environment Corporation AirKorea Open APIs.
abstract final class AirKoreaApiConfig {
  /// Base path for 대기오염정보 조회서비스 (`ArpltnInforInqireSvc`).
  static const String airPollutionBasePath = '/B552584/ArpltnInforInqireSvc';

  /// 측정소별 실시간 측정정보 조회 endpoint path.
  static const String stationRealtimePath =
      '$airPollutionBasePath/getMsrstnAcctoRltmMesureDnsty';

  /// 시도별 실시간 측정정보 조회 endpoint path.
  static const String sidoRealtimePath =
      '$airPollutionBasePath/getCtprvnRltmMesureDnsty';

  /// 대기질 예보통보 조회 endpoint path.
  static const String airForecastPath =
      '$airPollutionBasePath/getMinuDustFrcstDspth';

  /// Base path for 측정소정보 조회서비스 (`MsrstnInfoInqireSvc`).
  static const String stationBasePath = '/B552584/MsrstnInfoInqireSvc';

  /// 근접측정소 목록 조회 endpoint path.
  static const String nearbyStationPath =
      '$stationBasePath/getNearbyMsrstnList';

  /// 측정소 목록 조회 endpoint path.
  static const String stationListPath = '$stationBasePath/getMsrstnList';

  /// TM 기준좌표 조회 endpoint path.
  static const String tmCoordinatePath = '$stationBasePath/getTMStdrCrdnt';

  /// Default API version for 측정소별 실시간 측정정보 조회.
  static const String stationRealtimeVersion = '1.3';

  /// Default API version for 시도별 실시간 측정정보 조회.
  static const String sidoRealtimeVersion = '1.0';

  /// Default API version for 근접측정소 목록 조회.
  static const String nearbyStationVersion = '1.1';
}
