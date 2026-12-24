import 'dart:io';

import 'package:korea_weather_api/korea_weather_api.dart';

Future<void> main() async {
  final serviceKey = Platform.environment['DATA_GO_KR_SERVICE_KEY'];
  if (serviceKey == null || serviceKey.trim().isEmpty) {
    stderr.writeln(
      'Set DATA_GO_KR_SERVICE_KEY environment variable before running.',
    );
    exitCode = 1;
    return;
  }

  final client = KoreaWeatherClient(
    serviceKey: serviceKey,
    dataType: DataType.json,
    onLog: stdout.writeln,
  );

  try {
    final seoul = KoreaLocation.fromLatLng(
      latitude: 37.5635694,
      longitude: 126.9800083,
    );

    final result = await client.shortTerm
        .findForecastByLocation(location: seoul, numOfRows: 60)
        .run();

    result.match((err) => stderr.writeln('Failed: $err'), (response) {
      stdout.writeln(
        'Fetched ${response.items.length} items '
        '(totalCount: ${response.pagination.totalCount})',
      );
      for (final group in response.items.groupedByForecastTime().take(5)) {
        stdout.writeln(
          '${group.forecastDate} ${group.forecastTime} -> '
          '${group.temperature}°C, ${group.skyStatus?.label}, '
          '${group.precipitationText}',
        );
      }
    });
    final outlook = await client.midTerm
        .findOutlookByStation(stationId: '108')
        .run();
    outlook.match((err) => stderr.writeln('Mid-term failed: $err'), (response) {
      if (response.items.isNotEmpty) {
        stdout.writeln('\n[중기전망]\n${response.items.first.summary}');
      }
    });
  } finally {
    client.close();
  }
}
