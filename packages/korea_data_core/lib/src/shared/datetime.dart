/// Private implementation for Korean Public Data Portal compact
/// `yyyyMMdd` / `HHmm` / `yyyyMMddHHmm` datetime formatting and parsing.
abstract final class _DataPortalDateTime {
  static String formatDate(DateTime dateTime) =>
      '${dateTime.year.toString().padLeft(4, '0')}'
      '${dateTime.month.toString().padLeft(2, '0')}'
      '${dateTime.day.toString().padLeft(2, '0')}';

  static String formatTime(DateTime dateTime) =>
      '${dateTime.hour.toString().padLeft(2, '0')}'
      '${dateTime.minute.toString().padLeft(2, '0')}';

  static String formatDateTime(DateTime dateTime) =>
      '${formatDate(dateTime)}${formatTime(dateTime)}';

  static DateTime? tryParse(String date, String time) {
    final normalizedDate = date.trim();
    final normalizedTime = time.trim();
    if (normalizedDate.length != 8 || normalizedTime.length != 4) return null;

    return switch ((
      int.tryParse(normalizedDate.substring(0, 4)),
      int.tryParse(normalizedDate.substring(4, 6)),
      int.tryParse(normalizedDate.substring(6, 8)),
      int.tryParse(normalizedTime.substring(0, 2)),
      int.tryParse(normalizedTime.substring(2, 4)),
    )) {
      (final year?, final month?, final day?, final hour?, final minute?)
          when month >= 1 &&
              month <= 12 &&
              day >= 1 &&
              day <= 31 &&
              hour >= 0 &&
              hour <= 23 &&
              minute >= 0 &&
              minute <= 59 =>
        _validateNoRollover(
          DateTime(year, month, day, hour, minute),
          year: year,
          month: month,
          day: day,
        ),
      _ => null,
    };
  }

  static DateTime? _validateNoRollover(
    DateTime candidate, {
    required int year,
    required int month,
    required int day,
  }) {
    if (candidate.year != year ||
        candidate.month != month ||
        candidate.day != day) {
      return null;
    }
    return candidate;
  }
}

/// Public extension interface for Korean Public Data Portal compact
/// `yyyyMMdd` / `HHmm` / `yyyyMMddHHmm` date/time formatting and parsing.
extension DataPortalDateTime on DateTime {
  /// Formats this [DateTime] as `yyyyMMdd` (e.g. `20261224`).
  String toDate() => _DataPortalDateTime.formatDate(this);

  /// Formats this [DateTime] as `HHmm` in 24-hour `00`–`23` format (e.g. `0030`).
  String toTime() => _DataPortalDateTime.formatTime(this);

  /// Formats this [DateTime] as `yyyyMMddHHmm` (e.g. `202612240500`).
  String toDateTime() => _DataPortalDateTime.formatDateTime(this);

  /// Parses `yyyyMMdd` + `HHmm` strings into a standard [DateTime] (`DateTime.new`).
  ///
  /// Returns `null` when the format is invalid or out of calendar range
  /// (preventing silent `DateTime` rollover such as month 13 or hour 25).
  static DateTime? tryParse(String date, String time) =>
      _DataPortalDateTime.tryParse(date, time);
}
