/// Pure Dart KST (Korea Standard Time, UTC+9) datetime conversion & formatting
/// utilities without requiring `package:intl`.
abstract final class KstDateTime {
  /// Offset between UTC and Korea Standard Time (UTC+9).
  static const Duration kstOffset = Duration(hours: 9);

  /// Converts any [DateTime] (local or UTC) into a wall-clock KST [DateTime]
  /// stored as UTC fields so year/month/day/hour/minute always reflect KST
  /// regardless of the host device's timezone.
  ///
  /// Defaults to `DateTime.now()` when [dateTime] is `null`.
  static DateTime from([DateTime? dateTime]) =>
      (dateTime ?? DateTime.now()).toKst();

  /// Returns the current KST wall-clock [DateTime].
  static DateTime now() => from();

  /// Formats [kstDateTime] as `yyyyMMdd` (e.g. `20261224`).
  static String formatDate(DateTime kstDateTime) => kstDateTime.toKmaDate();

  /// Formats [kstDateTime] as `HHmm` in 24-hour `00`–`23` format (e.g. `0030`).
  static String formatTime(DateTime kstDateTime) => kstDateTime.toKmaTime();

  /// Formats [kstDateTime] as `yyyyMMddHHmm` (e.g. `202612240500`).
  static String formatDateTime(DateTime kstDateTime) =>
      kstDateTime.toKmaDateTime();

  /// Parses `yyyyMMdd` + `HHmm` strings into a KST [DateTime] (`DateTime.new`).
  static DateTime? tryParse(String date, String time) {
    if (date.length != 8 || time.length != 4) return null;
    return switch ((
      int.tryParse(date.substring(0, 4)),
      int.tryParse(date.substring(4, 6)),
      int.tryParse(date.substring(6, 8)),
      int.tryParse(time.substring(0, 2)),
      int.tryParse(time.substring(2, 4)),
    )) {
      (final y?, final m?, final d?, final h?, final min?) => DateTime(
        y,
        m,
        d,
        h,
        min,
      ),
      _ => null,
    };
  }
}

/// Functional pipeline extensions for KST conversion & KMA date/time formatting.
extension KstDateTimeX on DateTime {
  /// Converts this [DateTime] to KST (UTC+9) as a standard `DateTime.new` instance.
  DateTime toKst() {
    final shifted = toUtc().add(KstDateTime.kstOffset);
    return DateTime(
      shifted.year,
      shifted.month,
      shifted.day,
      shifted.hour,
      shifted.minute,
      shifted.second,
      shifted.millisecond,
      shifted.microsecond,
    );
  }

  /// Formats this KST [DateTime] as `yyyyMMdd`.
  String toKmaDate() =>
      '${year.toString().padLeft(4, '0')}'
      '${month.toString().padLeft(2, '0')}'
      '${day.toString().padLeft(2, '0')}';

  /// Formats this KST [DateTime] as `HHmm` (`00`–`23`).
  String toKmaTime() =>
      '${hour.toString().padLeft(2, '0')}'
      '${minute.toString().padLeft(2, '0')}';

  /// Formats this KST [DateTime] as `yyyyMMddHHmm`.
  String toKmaDateTime() => '${toKmaDate()}${toKmaTime()}';
}
