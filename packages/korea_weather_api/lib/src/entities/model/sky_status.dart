/// KMA sky status (`SKY` category) codes.
enum SkyStatus {
  /// 맑음 (`1`).
  clear('1', '맑음'),

  /// 구름많음 (`3`).
  mostlyCloudy('3', '구름많음'),

  /// 흐림 (`4`).
  cloudy('4', '흐림');

  const SkyStatus(this.code, this.label);

  /// Raw KMA code (`1`, `3`, `4`).
  final String code;

  /// Korean label.
  final String label;

  /// Parses a raw `SKY` value string into [SkyStatus], or `null` if unknown.
  static SkyStatus? fromCode(String? raw) {
    final normalized = raw?.trim();
    if (normalized == null || normalized.isEmpty) return null;
    for (final value in values) {
      if (value.code == normalized) return value;
    }
    return null;
  }
}
