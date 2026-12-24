import 'package:korea_weather_api/src/index.dart'
    show
        ForecastGroup,
        ShortTermForecastItem,
        UltraShortForecastItem,
        UltraShortNowcastItem,
        WeatherCategory;

abstract final class _ForecastGrouping {
  static List<ForecastGroup> groupByForecastTime<T>(
    Iterable<T> items, {
    required DateTime Function(T item) dateOf,
    required String Function(T item) categoryOf,
    required String Function(T item) valueOf,
  }) {
    final buckets = <DateTime, Map<String, String>>{};
    for (final item in items) {
      final bucket = buckets.putIfAbsent(
        dateOf(item),
        () => <String, String>{},
      );
      bucket[categoryOf(item)] = valueOf(item);
    }
    final entries = buckets.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    return [
      for (final entry in entries)
        ForecastGroup(
          forecastDateTime: entry.key,
          values: Map.unmodifiable(entry.value),
        ),
    ];
  }

  static Map<WeatherCategory, UltraShortNowcastItem> indexByCategory(
    Iterable<UltraShortNowcastItem> items,
  ) =>
      Map.unmodifiable({for (final item in items) ?item.weatherCategory: item});
}

/// Domain grouping extension interface for [ShortTermForecastItem] iterables.
extension ShortTermForecastIterableX on Iterable<ShortTermForecastItem> {
  /// Returns a chronologically sorted list of [ForecastGroup] grouped by forecast time.
  List<ForecastGroup> groupedByForecastTime() =>
      _ForecastGrouping.groupByForecastTime(
        this,
        dateOf: (item) => item.forecastDateTime,
        categoryOf: (item) => item.category,
        valueOf: (item) => item.fcstValue,
      );
}

/// Domain grouping extension interface for [UltraShortForecastItem] iterables.
extension UltraShortForecastIterableX on Iterable<UltraShortForecastItem> {
  /// Returns a chronologically sorted list of [ForecastGroup] grouped by forecast time.
  List<ForecastGroup> groupedByForecastTime() =>
      _ForecastGrouping.groupByForecastTime(
        this,
        dateOf: (item) => item.forecastDateTime,
        categoryOf: (item) => item.category,
        valueOf: (item) => item.fcstValue,
      );
}

/// Convenience lookup extension interface for [UltraShortNowcastItem] iterables.
extension UltraShortNowcastIterableX on Iterable<UltraShortNowcastItem> {
  /// Returns an unmodifiable map of nowcast items indexed by [WeatherCategory].
  Map<WeatherCategory, UltraShortNowcastItem> indexedByCategory() =>
      _ForecastGrouping.indexByCategory(this);
}
