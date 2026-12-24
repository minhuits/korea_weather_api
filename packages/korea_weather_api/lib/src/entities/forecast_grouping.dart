import 'package:korea_weather_api/src/index.dart'
    show
        ForecastGroup,
        ShortTermForecastItem,
        UltraShortForecastItem,
        UltraShortNowcastItem,
        WeatherCategory;

List<ForecastGroup> _groupItems<T>(
  Iterable<T> items, {
  required DateTime Function(T item) dateOf,
  required String Function(T item) categoryOf,
  required String Function(T item) valueOf,
}) {
  final buckets = <DateTime, Map<String, String>>{};
  for (final item in items) {
    final bucket = buckets.putIfAbsent(dateOf(item), () => <String, String>{});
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

/// Domain grouping helpers for [ShortTermForecastItem] lists.
extension ShortTermForecastIterableX on Iterable<ShortTermForecastItem> {
  /// Returns a chronologically sorted list of [ForecastGroup] grouped by forecast time.
  List<ForecastGroup> groupedByForecastTime() => _groupItems(
    this,
    dateOf: (item) => item.forecastDateTime,
    categoryOf: (item) => item.category,
    valueOf: (item) => item.fcstValue,
  );
}

/// Domain grouping helpers for [UltraShortForecastItem] lists.
extension UltraShortForecastIterableX on Iterable<UltraShortForecastItem> {
  /// Returns a chronologically sorted list of [ForecastGroup] grouped by forecast time.
  List<ForecastGroup> groupedByForecastTime() => _groupItems(
    this,
    dateOf: (item) => item.forecastDateTime,
    categoryOf: (item) => item.category,
    valueOf: (item) => item.fcstValue,
  );
}

/// Convenience lookup helpers for [UltraShortNowcastItem] lists.
extension UltraShortNowcastIterableX on Iterable<UltraShortNowcastItem> {
  /// Returns an unmodifiable map of nowcast items indexed by [WeatherCategory].
  Map<WeatherCategory, UltraShortNowcastItem> indexedByCategory() =>
      Map.unmodifiable({for (final item in this) ?item.weatherCategory: item});
}
