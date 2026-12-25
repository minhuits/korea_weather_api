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
    // 1) 단기예보: KoreaLocation.seoul + dateTime 자동 보정 + groupedByForecastTime
    final forecastResult = await client.shortTerm
        .findForecastByLocation(
          location: KoreaLocation.seoul,
          dateTime: DateTime.now(),
          numOfRows: 60,
        )
        .run();

    forecastResult.match((err) => stderr.writeln('Short-term failed: $err'), (
      response,
    ) {
      stdout.writeln(
        'Fetched ${response.items.length} items '
        '(totalCount: ${response.pagination.totalCount})',
      );
      for (final group in response.items.groupedByForecastTime().take(5)) {
        stdout.writeln(
          '${group.forecastDate} ${group.forecastTime} -> '
          '${group.temperature}°C, ${group.skyStatus?.label}, '
          '${group.precipitationType?.label}, ${group.precipitationText}',
        );
      }
    });

    // 2) 예보버전: ForecastFileType Enum + runOrThrow()
    final version = await client.shortTerm
        .findVersionByFileType(fileType: ForecastFileType.shrt)
        .runOrThrow();
    stdout.writeln('Version: ${version.items.firstOrNull?.version}');

    // 3) 중기예보: MidTermStation / MidTermLandRegion / MidTermTemperatureRegion
    final outlook = await client.midTerm
        .findOutlookByStation(station: MidTermStation.nationwide)
        .runOrThrow();
    stdout.writeln('\n[중기전망]\n${outlook.items.firstOrNull?.summary}');

    final land = await client.midTerm
        .findLandByRegion(region: MidTermLandRegion.seoulIncheonGyeonggi)
        .runOrThrow();
    final firstLandDay = land.items.firstOrNull?.toDailyForecasts().firstOrNull;
    stdout.writeln(
      '[중기육상 +${firstLandDay?.dayOffset}일] '
      '${firstLandDay?.weatherAm ?? firstLandDay?.weather}',
    );

    final temp = await client.midTerm
        .findTemperatureByRegion(region: MidTermTemperatureRegion.seoul)
        .runOrThrow();
    final firstTempDay = temp.items.firstOrNull?.toDailyForecasts().firstOrNull;
    stdout.writeln(
      '[중기기온 +${firstTempDay?.dayOffset}일] '
      '${firstTempDay?.minTemperature}°C ~ ${firstTempDay?.maxTemperature}°C',
    );
  } on DataPortalException catch (e) {
    stderr.writeln('API failed (${e.type.name}): ${e.message}');
  } finally {
    client.close();
  }
}
