import 'package:airkorea_api/airkorea_api.dart';

Future<void> main() async {
  final client = AirKoreaClient(
    serviceKey: 'YOUR_DATA_GO_KR_SERVICE_KEY',
    dataType: DataType.json,
  );

  try {
    final result = await client.airPollution
        .fetchByStation(stationName: '종로구')
        .run();

    result.match(
      (exception) =>
          print('요청 실패 (${exception.type.name}): ${exception.message}'),
      (response) {
        final latest = response.items.firstOrNull;
        if (latest != null) {
          print(
            '${latest.dataTime} | PM10: ${latest.pm10} (${latest.pm10Grade?.label}) | '
            'PM2.5: ${latest.pm25} (${latest.pm25Grade?.label})',
          );
        }
      },
    );
  } finally {
    client.close();
  }
}
