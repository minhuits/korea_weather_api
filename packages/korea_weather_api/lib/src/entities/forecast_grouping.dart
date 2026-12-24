import 'model/category.dart';
import 'model/forecast_group.dart';
import 'model/short_term_forecast_item.dart';
import 'model/ultra_short_forecast_item.dart';
import 'model/ultra_short_nowcast_item.dart';

List<ForecastGroup> _buildGroups(Map<DateTime, Map<String, String>> buckets) {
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
  List<ForecastGroup> groupByForecastTime() {
    final buckets = <DateTime, Map<String, String>>{};
    for (final item in this) {
      final bucket = buckets.putIfAbsent(
        item.forecastDateTime,
        () => <String, String>{},
      );
      bucket[item.category] = item.fcstValue;
    }
    return _buildGroups(buckets);
  }
}

/// Domain grouping helpers for [UltraShortForecastItem] lists.
extension UltraShortForecastListX on Iterable<UltraShortForecastItem> {
  /// Groups flat KMA ultra-short forecast items by [UltraShortForecastItem.forecastDateTime].
  List<ForecastGroup> groupByForecastTime() {
    final buckets = <DateTime, Map<String, String>>{};
    for (final item in this) {
      final bucket = buckets.putIfAbsent(
        item.forecastDateTime,
        () => <String, String>{},
      );
      bucket[item.category] = item.fcstValue;
    }
    return _buildGroups(buckets);
  }
}

/// Convenience lookup helpers for [UltraShortNowcastItem] lists.
extension UltraShortNowcastListX on Iterable<UltraShortNowcastItem> {
  /// Converts nowcast items into a map keyed by [WeatherCategory].
  Map<WeatherCategory, UltraShortNowcastItem> toCategoryMap() =>
      Map.unmodifiable({for (final item in this) ?item.weatherCategory: item});
}
