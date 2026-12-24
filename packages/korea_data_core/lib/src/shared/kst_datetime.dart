/// Pure Dart KST (Korea Standard Time, UTC+9) datetime conversion & formatting
/// utilities without requiring `package:intl`.
abstract final class KstDateTime {
  /// Offset between UTC and Korea Standard Time (UTC+9).
  static const Duration offset = Duration(hours: 9);

  /// Converts any [DateTime] (local or UTC) into a standard `DateTime.new`
  /// instance whose wall-clock fields represent KST (UTC+9).
  ///
  /// Defaults to `DateTime.now()` when [dateTime] is `null`.
  static DateTime from([DateTime? dateTime]) =>
      (dateTime ?? DateTime.now()).toKst();

  /// Returns the current KST wall-clock [DateTime].
  static DateTime now() => from();

  /// Formats [dateTime] as `yyyyMMdd` (e.g. `20261224`).
  static String formatDate(DateTime dateTime) => dateTime.toCompactDate();

  /// Formats [dateTime] as `HHmm` in 24-hour `00`–`23` format (e.g. `0030`).
  static String formatTime(DateTime dateTime) => dateTime.toCompactTime();

  /// Formats [dateTime] as `yyyyMMddHHmm` (e.g. `202612240500`).
  static String formatDateTime(DateTime dateTime) =>
      dateTime.toCompactDateTime();

  /// Parses `yyyyMMdd` + `HHmm` strings into a KST [DateTime] (`DateTime.new`).
  ///
  /// Returns `null` when the format is invalid or out of calendar range
  /// (preventing silent `DateTime` rollover such as month 13 or hour 25).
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

/// Functional pipeline extensions for KST conversion & compact date/time formatting.
extension KstDateTimeX on DateTime {
  /// Converts this [DateTime] to KST (UTC+9) as a standard `DateTime.new` instance.
  ///
  /// Returns `this` directly when already a local KST (`UTC+9`) timestamp.
  DateTime toKst() {
    if (!isUtc && timeZoneOffset == KstDateTime.offset) {
      return this;
    }
    final kst = (isUtc ? this : toUtc()).add(KstDateTime.offset);
    return DateTime(
      kst.year,
      kst.month,
      kst.day,
      kst.hour,
      kst.minute,
      kst.second,
      kst.millisecond,
      kst.microsecond,
    );
  }

  /// Formats this [DateTime] as compact `yyyyMMdd`.
  String toCompactDate() =>
      '${year.toString().padLeft(4, '0')}'
      '${month.toString().padLeft(2, '0')}'
      '${day.toString().padLeft(2, '0')}';

  /// Formats this [DateTime] as compact `HHmm` (`00`–`23`).
  String toCompactTime() =>
      '${hour.toString().padLeft(2, '0')}'
      '${minute.toString().padLeft(2, '0')}';

  /// Formats this [DateTime] as compact `yyyyMMddHHmm`.
  String toCompactDateTime() => '${toCompactDate()}${toCompactTime()}';
}
