import 'dart:io';

import 'package:airkorea_api/airkorea_api.dart';

Future<void> main() async {
  final serviceKey = Platform.environment['DATA_GO_KR_SERVICE_KEY'];
  if (serviceKey == null || serviceKey.trim().isEmpty) {
    stderr.writeln(
      'Set DATA_GO_KR_SERVICE_KEY environment variable before running.',
    );
    exitCode = 1;
    return;
  }

  final client = AirKoreaClient(
    serviceKey: serviceKey,
    dataType: DataType.json,
    onLog: stdout.writeln,
  );

  try {
    // 1) 시도별 실시간 측정정보: AirSido Enum + AirQualityGrade
    final sidoResult = await client.airPollution
        .findBySido(sido: AirSido.seoul, numOfRows: 10)
        .run();

    sidoResult.match(
      (exception) => stderr.writeln(
        '요청 실패 (${exception.type.name}): ${exception.message}',
      ),
      (response) {
        final latest = response.items.firstOrNull;
        if (latest != null) {
          stdout.writeln(
            '[${latest.stationName}] ${latest.dataTime} | '
            'PM10: ${latest.pm10} (${latest.pm10Grade?.label}) | '
            'PM2.5: ${latest.pm25} (${latest.pm25Grade?.label})',
          );
        }
      },
    );

    // 2) 측정소별 실시간 측정정보: AirDataTerm Enum + runOrThrow()
    final station = await client.airPollution
        .findByStation(stationName: '종로구', dataTerm: AirDataTerm.daily)
        .runOrThrow();
    stdout.writeln('종로구 측정 건수: ${station.items.length}');

    // 3) 대기질 예보통보: AirPollutantCode Enum + regionalGrades
    final forecast = await client.airPollution
        .findAllForecasts(
          searchDate: DateTime.now(),
          informCode: AirPollutantCode.pm10,
        )
        .runOrThrow();
    final today = forecast.items.firstOrNull;
    stdout.writeln(
      '서울 PM10 예보: ${today?.regionalGrades[AirSido.seoul.queryValue]}',
    );
  } on DataPortalException catch (e) {
    stderr.writeln('API failed (${e.type.name}): ${e.message}');
  } finally {
    client.close();
  }
}
