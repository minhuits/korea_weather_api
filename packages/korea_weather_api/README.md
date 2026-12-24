# korea_weather_api

기상청 단기예보(`VilageFcstInfoService_2.0`) 및 중기예보(`MidFcstInfoService`) 조회서비스 Open API를 Pure Dart 3로 연동하는 패키지입니다.  
Flutter(iOS, Android, Web, macOS, Windows, Linux)와 Dart 서버/CLI 모든 플랫폼에서 사용할 수 있습니다.

## 주요 특징 (v2.0.0)

- **Pure Dart 3 패키지**: `flutter` SDK 및 `WeatherHttpOverrides`(전역 SSL 우회) 제거
- **서비스 네임스페이스 API (JPA `findAll` / `findBy` / `find` 규칙)**:
  - `client.shortTerm.*`: `findNowcastByLocation`, `findUltraForecastByLocation`, `findForecastByLocation`, `findVersionByFileType`
  - `client.midTerm.*`: `findOutlookByStation`, `findLandByRegion`, `findTemperatureByRegion`, `findSeaByRegion`
- **`fpdart` + `error_guard` 기반 에러 처리**: `DataPortalResponseTask<T>` (`TaskEither<DataPortalException, DataPortalResponse<T>>`) 반환, `DataPortalErrorType` / `DataPortalApiErrorCode` enum 패턴 매칭
- **JSON + XML 통합 파싱**: `DataType.json` / `DataType.xml` 선택 지원, 게이트웨이 XML 에러 자동 폴백
- **정확한 발표시각 보정**: 현재 시각뿐만 아니라 과거 날짜(어제 날씨 등)도 기상청 발표 시각에 맞춰 자동 계산 + `WeatherBaseTime.exact(DateTime)` 수동 지정 지원
- **위경도 & 격자 좌표 모두 지원**: `KoreaLocation.fromLatLng(...)` / `KoreaLocation.fromGrid(nx:, ny:)`
- **도메인 헬퍼**: `WeatherCategory`, `SkyStatus`, `PrecipitationType`, `groupedByForecastTime()`, `indexedByCategory()`, `toDailyForecasts()`
- **클라이언트 주입**: 기본 `dio` + `error_guard_dio` (`DioDataPortalClient`), 커스텀 `Dio` 또는 `DataPortalClient` 구현체 주입 가능

---

## 설치

```yaml
dependencies:
  korea_weather_api: ^2.0.0
```

## 공공데이터포털 API 인증키 발급 방법

1. [공공데이터포털(data.go.kr)](https://www.data.go.kr)에 회원가입 및 로그인합니다.
2. 사용할 API 페이지에서 **활용신청**을 진행합니다 (개발계정 자동 승인):
   - [기상청_단기예보 ((구)_동네예보) 조회서비스](https://www.data.go.kr/data/15084084/openapi.do) (`client.shortTerm.*`)
   - [기상청_중기예보 조회서비스](https://www.data.go.kr/data/15059468/openapi.do) (`client.midTerm.*`)
3. **마이페이지 → 데이터 활용 → Open API → 개발계정**에서 발급된 **일반 인증키(Encoding 또는 Decoding)**를 복사합니다.
4. `KoreaWeatherClient(serviceKey: ...)`에 그대로 전달하면 Encoding/Decoding 키 모두 자동으로 정규화되어 이중 인코딩 오류 없이 동작합니다.
   - *(참고: 활용신청 직후에는 게이트웨이 키 동기화까지 최대 1~2시간 소요될 수 있으며, 그 사이 `SERVICE_KEY_IS_NOT_REGISTERED_ERROR(30)`가 반환될 수 있습니다.)*

---

## 상세 사용 예제

### 1. 단기예보 조회 + 시간대별 그룹핑 (`groupedByForecastTime`)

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
          numOfRows: 60,
          // 과거 날짜 조회도 자동으로 유효 발표시각 계산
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
            '습도: ${group.humidity}% | '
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

### 2. 초단기실황 조회 + 카테고리 인덱싱 (`indexedByCategory`)

```dart
final nowcastResult = await client.shortTerm
    .findNowcastByLocation(
      location: KoreaLocation.fromGrid(nx: 60, ny: 127),
      dataType: DataType.xml, // 요청별 JSON/XML 개별 지정 가능
    )
    .run();

nowcastResult.match(
  (error) => print('조회 실패: ${error.message}'),
  (response) {
    final byCategory = response.items.indexedByCategory();
    final temp = byCategory[WeatherCategory.t1h]?.numericValue;
    final humidity = byCategory[WeatherCategory.reh]?.numericValue;
    final pty = byCategory[WeatherCategory.pty]?.precipitationType;
    print('현재 기온: $temp°C, 습도: $humidity%, 강수형태: ${pty?.label}');
  },
);
```

### 3. 중기예보 조회 (`client.midTerm.*` + `toDailyForecasts`)

```dart
// 중기전망조회 (전국: '108')
final outlookResult = await client.midTerm
    .findOutlookByStation(stationId: '108')
    .run();

outlookResult.map(
  (response) => print('기상전망: ${response.items.firstOrNull?.summary}'),
);

// 중기육상예보조회 (서울·인천·경기도: '11B00000')
final landResult = await client.midTerm
    .findLandByRegion(regionId: '11B00000')
    .run();

landResult.map((response) {
  final days = response.items.firstOrNull?.toDailyForecasts() ?? const [];
  for (final day in days) {
    print(
      '+${day.dayOffset}일 | 오전: ${day.weatherAm ?? day.weather} '
      '(${day.rainProbabilityAm ?? day.rainProbability}%)',
    );
  }
});

// 중기기온조회 (서울: '11B10101') & 중기해상예보조회 (서해중부: '12A20000')
final tempResult = await client.midTerm
    .findTemperatureByRegion(regionId: '11B10101')
    .run();
final seaResult = await client.midTerm
    .findSeaByRegion(regionId: '12A20000')
    .run();
```

### 4. 커스텀 `Dio` 인스턴스 주입 & 로그 콜백

```dart
final customDio = Dio()..interceptors.add(LogInterceptor());

final client = KoreaWeatherClient(
  serviceKey: 'YOUR_DATA_GO_KR_SERVICE_KEY',
  client: DioDataPortalClient(
    dio: customDio,
    onLog: print, // serviceKey는 자동으로 REDACTED 마스킹됨
  ),
);
```

---

## v1.x → v2.0.0 API 변경 사항 (`diff`)

### 주요 코드 마이그레이션

```diff
- import 'dart:io';
  import 'package:korea_weather_api/korea_weather_api.dart';

  void main() {
-   HttpOverrides.global = WeatherHttpOverrides(); // v2에서 제거 (전역 SSL 우회 금지)
    runApp(const MyApp());
  }
```

```diff
- final weather = Weather(
-   serviceKey: 'YOUR_SERVICE_KEY',
-   nx: 37.5635694,
-   ny: 126.9800083,
-   pageNo: 1,
-   numOfRows: 100,
-   dataType: DataType.json,
- );
- final List<ItemSuperNct> items =
-     await SuperNctRepositoryImp(isLog: true).getItemListJSON(weather);
+ final client = KoreaWeatherClient(
+   serviceKey: 'YOUR_SERVICE_KEY',
+   dataType: DataType.json,
+   onLog: print,
+ );
+ final location = KoreaLocation.fromLatLng(
+   latitude: 37.5635694,
+   longitude: 126.9800083,
+ );
+ final result = await client.shortTerm
+     .findNowcastByLocation(
+       location: location,
+       pageNo: 1,
+       numOfRows: 100,
+     )
+     .run();
+ result.match(
+   (exception) => print('오류: ${exception.message}'),
+   (response) => print(response.items.indexedByCategory()),
+ );
```

### 클래스 / 메서드 매핑 요약

| 구분 | v1.0.4 | v2.0.0 |
| :--- | :--- | :--- |
| **SSL 우회** | `HttpOverrides.global = WeatherHttpOverrides()` | **제거** (표준 HTTPS 사용, Pure Dart 전 플랫폼 지원) |
| **클라이언트** | `SuperNctRepositoryImp`, `SuperFctRepositoryImp`, `FctRepositoryImp`, `FctVersionRepositoryImp` | `KoreaWeatherClient` (`client.shortTerm.*`, `client.midTerm.*`) |
| **요청 객체** | `Weather(...)`, `WeatherVersion(...)`, `FileType.oDAM` | 메서드 파라미터 (`KoreaLocation.fromLatLng` / `fromGrid`, `WeatherBaseTime.auto` / `exact`, `ForecastFileType.odam`) |
| **초단기실황** | `getItemListJSON` / `getItemListXML` → `List<ItemSuperNct>` | `client.shortTerm.findNowcastByLocation(...)` → `DataPortalResponseTask<UltraShortNowcastItem>` |
| **초단기예보** | `SuperFctRepositoryImp` → `List<ItemSuperFct>` | `client.shortTerm.findUltraForecastByLocation(...)` → `DataPortalResponseTask<UltraShortForecastItem>` |
| **단기예보** | `FctRepositoryImp` → `List<ItemFct>` | `client.shortTerm.findForecastByLocation(...)` → `DataPortalResponseTask<ShortTermForecastItem>` |
| **예보버전** | `FctVersionRepositoryImp` → `List<ItemFctVersion>` | `client.shortTerm.findVersionByFileType(...)` → `DataPortalResponseTask<ForecastVersionItem>` |
| **중기예보** | 미지원 | `client.midTerm.{findOutlookByStation, findLandByRegion, findTemperatureByRegion, findSeaByRegion}` |
| **응답 필드** | `baseDate` + `baseTime`, `fcstValue` / `obsrValue` | `DateTime baseDateTime` / `forecastDateTime`, `value`, `groupedByForecastTime()`, `indexedByCategory()` |
| **에러 처리** | 예외 전파 / `null` 혼재 | `DataPortalResponseTask<T>` (`Left(DataPortalException)` / `Right(DataPortalResponse<T>)`) |
