/// Type-safe AirKorea province/city union for 시도별 실시간 측정정보 조회.
///
/// Use [AirSido] enum values for official provinces/cities, or
/// [AirSidoCode.query] for a custom raw `sidoName`.
sealed class AirSidoCode {
  /// Query parameter value expected by AirKorea `sidoName`.
  String get queryValue;

  /// Wraps a raw Korean sido name (`sidoName`) for direct querying.
  const factory AirSidoCode.query(String queryValue) = _QueryAirSidoCode;
}

final class _QueryAirSidoCode implements AirSidoCode {
  const _QueryAirSidoCode(this.queryValue);

  @override
  final String queryValue;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _QueryAirSidoCode && other.queryValue == queryValue;

  @override
  int get hashCode => queryValue.hashCode;

  @override
  String toString() => 'AirSidoCode.query($queryValue)';
}

/// Official AirKorea province/city names (`sidoName`) for 시도별 실시간 측정정보 조회.
enum AirSido implements AirSidoCode {
  /// 전국.
  nationwide('전국'),

  /// 서울.
  seoul('서울'),

  /// 부산.
  busan('부산'),

  /// 대구.
  daegu('대구'),

  /// 인천.
  incheon('인천'),

  /// 광주.
  gwangju('광주'),

  /// 대전.
  daejeon('대전'),

  /// 울산.
  ulsan('울산'),

  /// 세종.
  sejong('세종'),

  /// 경기.
  gyeonggi('경기'),

  /// 강원.
  gangwon('강원'),

  /// 충북.
  chungbuk('충북'),

  /// 충남.
  chungnam('충남'),

  /// 전북.
  jeonbuk('전북'),

  /// 전남.
  jeonnam('전남'),

  /// 경북.
  gyeongbuk('경북'),

  /// 경남.
  gyeongnam('경남'),

  /// 제주.
  jeju('제주');

  const AirSido(this.queryValue);

  /// Query parameter value expected by AirKorea `sidoName`.
  @override
  final String queryValue;

  /// Maps a raw Korean sido name to [AirSido], or `null` if unrecognized.
  static AirSido? fromName(String? raw) {
    final normalized = raw?.trim();
    if (normalized == null || normalized.isEmpty) return null;
    for (final value in values) {
      if (value.queryValue == normalized) return value;
    }
    return null;
  }
}
