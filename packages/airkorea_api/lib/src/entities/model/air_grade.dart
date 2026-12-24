/// AirKorea air quality index grade (`1`–`4`).
enum AirQualityGrade {
  /// 좋음 (`1`).
  good('1', '좋음'),

  /// 보통 (`2`).
  moderate('2', '보통'),

  /// 나쁨 (`3`).
  bad('3', '나쁨'),

  /// 매우나쁨 (`4`).
  veryBad('4', '매우나쁨');

  const AirQualityGrade(this.code, this.label);

  /// Raw AirKorea grade code (`1`–`4`).
  final String code;

  /// Korean display label.
  final String label;

  /// Parses a raw grade string (`1`–`4`) into [AirQualityGrade], or `null` if unknown.
  static AirQualityGrade? fromCode(String? raw) {
    final normalized = raw?.trim();
    if (normalized == null || normalized.isEmpty) return null;
    for (final value in values) {
      if (value.code == normalized) return value;
    }
    return null;
  }
}

/// Query period (`dataTerm`) for 측정소별 실시간 측정정보 조회.
enum AirDataTerm {
  /// 1일 (`DAILY`).
  daily('DAILY'),

  /// 1개월 (`MONTH`).
  month('MONTH'),

  /// 3개월 (`3MONTH`).
  threeMonths('3MONTH');

  const AirDataTerm(this.queryValue);

  /// Query parameter value expected by AirKorea endpoints.
  final String queryValue;
}

/// Pollutant forecast code (`informCode`) for 대기질 예보통보 조회.
enum AirPollutantCode {
  /// 미세먼지 (`PM10`).
  pm10('PM10'),

  /// 초미세먼지 (`PM25`).
  pm25('PM25'),

  /// 오존 (`O3`).
  o3('O3');

  const AirPollutantCode(this.queryValue);

  /// Query parameter value expected by AirKorea endpoints.
  final String queryValue;
}
