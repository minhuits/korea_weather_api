/// KMA short-term and ultra-short-term forecast/nowcast category codes.
enum WeatherCategory {
  /// 기온 (초단기실황/초단기예보, ℃).
  t1h('T1H', '기온', '℃'),

  /// 1시간 강수량 (초단기실황/초단기예보, mm / 문자열).
  rn1('RN1', '1시간 강수량', 'mm'),

  /// 하늘상태 (`1` 맑음, `3` 구름많음, `4` 흐림).
  sky('SKY', '하늘상태', '코드값'),

  /// 동서바람성분 (m/s).
  uuu('UUU', '풍속(동서성분)', 'm/s'),

  /// 남북바람성분 (m/s).
  vvv('VVV', '풍속(남북성분)', 'm/s'),

  /// 습도 (%).
  reh('REH', '습도', '%'),

  /// 강수형태 (코드값).
  pty('PTY', '강수형태', '코드값'),

  /// 낙뢰 (초단기예보, kA).
  lgt('LGT', '낙뢰', 'kA'),

  /// 풍향 (deg).
  vec('VEC', '풍향', 'deg'),

  /// 풍속 (m/s).
  wsd('WSD', '풍속', 'm/s'),

  /// 1시간 기온 (단기예보, ℃).
  tmp('TMP', '1시간 기온', '℃'),

  /// 일 최저기온 (단기예보, ℃).
  tmn('TMN', '일 최저기온', '℃'),

  /// 일 최고기온 (단기예보, ℃).
  tmx('TMX', '일 최고기온', '℃'),

  /// 강수확률 (단기예보, %).
  pop('POP', '강수확률', '%'),

  /// 파고 (단기예보, M).
  wav('WAV', '파고', 'M'),

  /// 1시간 강수량 (단기예보, mm / 문자열).
  pcp('PCP', '1시간 강수량', 'mm'),

  /// 1시간 신적설 (단기예보, cm / 문자열).
  sno('SNO', '1시간 신적설', 'cm');

  const WeatherCategory(this.code, this.koreanName, this.unit);

  /// Raw KMA category code (e.g. `T1H`, `TMP`, `SKY`).
  final String code;

  /// Korean display name.
  final String koreanName;

  /// Measurement unit.
  final String unit;

  /// Maps a raw KMA category string to [WeatherCategory], or `null` if unknown.
  static WeatherCategory? fromCode(String? raw) {
    final normalized = raw?.trim().toUpperCase();
    if (normalized == null || normalized.isEmpty) return null;
    for (final value in values) {
      if (value.code == normalized) return value;
    }
    return null;
  }
}
