/// KMA precipitation type (`PTY` category) codes.
enum PrecipitationType {
  /// 없음 (`0`).
  none('0', '없음'),

  /// 비 (`1`).
  rain('1', '비'),

  /// 비/눈 (`2`).
  rainSnow('2', '비/눈'),

  /// 눈 (`3`).
  snow('3', '눈'),

  /// 소나기 (`4`, 단기예보).
  shower('4', '소나기'),

  /// 빗방울 (`5`, 초단기).
  raindrop('5', '빗방울'),

  /// 빗방울눈날림 (`6`, 초단기).
  raindropSnowFlurry('6', '빗방울눈날림'),

  /// 눈날림 (`7`, 초단기).
  snowFlurry('7', '눈날림');

  const PrecipitationType(this.code, this.label);

  /// Raw KMA code (`0`–`7`).
  final String code;

  /// Korean label.
  final String label;

  /// Parses a raw `PTY` value string into [PrecipitationType], or `null` if unknown.
  static PrecipitationType? fromCode(String? raw) {
    final normalized = raw?.trim();
    if (normalized == null || normalized.isEmpty) return null;
    for (final value in values) {
      if (value.code == normalized) return value;
    }
    return null;
  }
}
