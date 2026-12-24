# airkorea_api

한국환경공단 에어코리아 대기오염정보(`ArpltnInforInqireSvc`) 및 측정소정보(`MsrstnInfoInqireSvc`) Open API를 Pure Dart 3로 연동하는 패키지입니다.

## 주요 특징

- **Pure Dart 3 패키지**: Flutter(iOS, Android, Web, Desktop) 및 Dart 서버/CLI 모두 지원
- **서비스 네임스페이스 API**:
  - `client.airPollution.*`: `findByStation`, `findBySido`, `findAllForecasts`
  - `client.station.*`: `findAll`, `findAllNearby`, `findTmCoordinateByUmd`
- **`fpdart` + `error_guard` 기반 에러 처리**: `DataPortalResponseTask<T>` 반환, `DataPortalErrorType` / `DataPortalApiErrorCode` 패턴 매칭
- **결측치(`"-"`) 안전 파싱**: 장비 점검/통신장애로 내려오는 `"-"` 값을 `null`로 자동 변환
- **JSON + XML 통합 파싱**: `returnType=json|xml` 자동 매핑 및 게이트웨이 XML 에러 폴백

## 사용 방법

```dart
import 'package:airkorea_api/airkorea_api.dart';

Future<void> main() async {
  final client = AirKoreaClient(
    serviceKey: 'YOUR_DATA_GO_KR_SERVICE_KEY',
    dataType: DataType.json,
  );

  try {
    final result = await client.airPollution
        .findByStation(stationName: '종로구')
        .run();

    result.match(
      (exception) => print('요청 실패 (${exception.type.name}): ${exception.message}'),
      (response) {
        for (final item in response.items.take(3)) {
          print(
            '${item.dataTime} | PM10: ${item.pm10} (${item.pm10Grade?.label}) | '
            'PM2.5: ${item.pm25} (${item.pm25Grade?.label})',
          );
        }
      },
    );
  } finally {
    client.close();
  }
}
```
