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
extension ShortTermForecastListX on Iterable<ShortTermForecastItem> {
  /// Groups flat KMA items by [ShortTermForecastItem.forecastDateTime] sorted chronologically.
  List<ForecastGroup> groupByForecastTime() => _groupItems(
    this,
    dateOf: (item) => item.forecastDateTime,
    categoryOf: (item) => item.category,
    valueOf: (item) => item.fcstValue,
  );
}

/// Domain grouping helpers for [UltraShortForecastItem] lists.
extension UltraShortForecastListX on Iterable<UltraShortForecastItem> {
  /// Groups flat KMA ultra-short forecast items by [UltraShortForecastItem.forecastDateTime].
  List<ForecastGroup> groupByForecastTime() => _groupItems(
    this,
    dateOf: (item) => item.forecastDateTime,
    categoryOf: (item) => item.category,
    valueOf: (item) => item.fcstValue,
  );
}

/// Convenience lookup helpers for [UltraShortNowcastItem] lists.
extension UltraShortNowcastListX on Iterable<UltraShortNowcastItem> {
  /// Converts nowcast items into a map keyed by [WeatherCategory].
  Map<WeatherCategory, UltraShortNowcastItem> toCategoryMap() =>
      Map.unmodifiable({for (final item in this) ?item.weatherCategory: item});
}
