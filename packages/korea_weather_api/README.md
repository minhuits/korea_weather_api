# korea_weather_api

기상청 단기예보(`VilageFcstInfoService_2.0`) 및 중기예보(`MidFcstInfoService`) 조회서비스 Open API를 Pure Dart 3로 연동하는 패키지입니다.  
Flutter(iOS, Android, Web, macOS, Windows, Linux)와 Dart 서버/CLI 모든 플랫폼에서 사용할 수 있습니다.

## 주요 특징 (v2.0.0)

- **Pure Dart 3 패키지**: `flutter` SDK 및 `WeatherHttpOverrides`(전역 SSL 우회) 제거
- **서비스 네임스페이스 API**:
  - `client.shortTerm.*`: `findNowcastByLocation`, `findUltraForecastByLocation`, `findForecastByLocation`, `findVersionByFileType`
  - `client.midTerm.*`: `findOutlookByStation`, `findLandByRegion`, `findTemperatureByRegion`, `findSeaByRegion`
- **`fpdart` + `error_guard` 기반 에러 처리**: `DataPortalResponseTask<T>` (`DataPortalTask<DataPortalResponse<T>>`) 반환, `DataPortalErrorType` / `DataPortalApiErrorCode` enum 패턴 매칭
- **JSON + XML 통합 파싱**: `DataType.json` / `DataType.xml` 선택 지원, 게이트웨이 XML 에러 자동 폴백
- **정확한 발표시각 보정**: 현재 시각뿐만 아니라 과거 날짜(어제 날씨 등)도 기상청 발표 시각에 맞춰 자동 계산 + `WeatherBaseTime.exact(DateTime)` 수동 지정 지원 (요청·응답 모델 모두 `DateTime` 기반)
- **위경도 & 격자 좌표 모두 지원**: `KoreaLocation.fromLatLng(...)` / `KoreaLocation.fromGrid(nx:, ny:)`
- **도메인 헬퍼**: `WeatherCategory`, `SkyStatus`, `PrecipitationType` enum 및 `groupedByForecastTime()` 시간대별 그룹핑
- **HTTP 클라이언트 주입**: 기본 `dio` + `error_guard_dio` (`DioDataPortalClient`), 커스텀 `Dio` 인스턴스 또는 `DataPortalClient` 구현체 주입 가능

## 사용 방법

```dart
import 'package:korea_weather_api/korea_weather_api.dart';

Future<void> main() async {
  final client = KoreaWeatherClient(
    serviceKey: 'YOUR_DATA_GO_KR_SERVICE_KEY', // Encoding/Decoding 키 모두 자동 정규화
    dataType: DataType.json,
  );

  try {
    final seoul = KoreaLocation.fromLatLng(
      latitude: 37.5635694,
      longitude: 126.9800083,
    );

    final result = await client.shortTerm
        .findForecastByLocation(
          location: seoul,
          baseTime: WeatherBaseTime.auto(
            DateTime.now().subtract(const Duration(days: 1)),
          ),
        )
        .run();

    result.match(
      (exception) => switch (exception.type) {
        DataPortalErrorType.api => print(
            'API 오류 [${exception.apiErrorCode?.code ?? exception.rawResultCode}]: '
            '${exception.apiErrorCode?.description ?? exception.rawResultMessage}',
          ),
        _ => print('요청 실패 (${exception.type.name}): ${exception.message}'),
      },
      (response) {
        for (final group in response.items.groupedByForecastTime().take(5)) {
          print(
            '${group.forecastDate} ${group.forecastTime} | '
            '기온: ${group.temperature}°C | '
            '하늘: ${group.skyStatus?.label} | '
            '강수: ${group.precipitationText}',
          );
        }
      },
    );
  } finally {
    client.close();
  }
}
```

## 커스텀 `Dio` 인스턴스 주입

```dart
final customDio = Dio()..interceptors.add(LogInterceptor());

final client = KoreaWeatherClient(
  serviceKey: 'YOUR_DATA_GO_KR_SERVICE_KEY',
  client: DioDataPortalClient(dio: customDio),
);
```
