# airkorea_api

한국환경공단 에어코리아 대기오염정보(`ArpltnInforInqireSvc`) 및 측정소정보(`MsrstnInfoInqireSvc`) Open API를 Pure Dart 3로 연동하는 패키지입니다.

## 주요 특징

- **Pure Dart 3 패키지**: Flutter(iOS, Android, Web, Desktop) 및 Dart 서버/CLI 모두 지원
- **서비스 네임스페이스 API (JPA `findAll` / `findBy` / `find` 규칙)**:
  - `client.airPollution.*`: `findByStation`, `findBySido`, `findAllForecasts`
  - `client.station.*`: `findAll`, `findAllNearby`, `findTmCoordinateByUmd`
- **`fpdart` + `error_guard` 기반 에러 처리**: `DataPortalResponseTask<T>` 반환, `DataPortalErrorType` / `DataPortalApiErrorCode` 패턴 매칭
- **결측치(`"-"`) 안전 파싱**: 장비 점검/통신장애로 내려오는 `"-"` 값을 `null`로 자동 변환
- **JSON + XML 통합 파싱**: `returnType=json|xml` 자동 매핑 및 게이트웨이 XML 에러 폴백

---

## 설치

```yaml
dependencies:
  airkorea_api: ^1.0.0
```

## 공공데이터포털 API 인증키 발급 방법

1. [공공데이터포털(data.go.kr)](https://www.data.go.kr)에 회원가입 및 로그인합니다.
2. 포털 검색창에서 아래 Open API를 검색해 **활용신청**을 진행합니다 (개발계정 자동 승인):
   - **한국환경공단_에어코리아_대기오염정보** (`ArpltnInforInqireSvc` → `client.airPollution.*`)
   - **한국환경공단_에어코리아_측정소정보** (`MsrstnInfoInqireSvc` → `client.station.*`)
3. **마이페이지 → 데이터 활용 → Open API → 개발계정**에서 발급된 **일반 인증키(Encoding 또는 Decoding)**를 복사합니다.
4. `AirKoreaClient(serviceKey: ...)`에 그대로 전달하면 Encoding/Decoding 키 모두 자동으로 정규화됩니다.
   - *(참고: 활용신청 직후에는 게이트웨이 키 동기화까지 최대 1~2시간 소요될 수 있습니다.)*

---

## 상세 사용 예제

### 1. 읍·면·동명 → TM 좌표 → 근접측정소 → 실시간 미세먼지 3단계 연동

```dart
import 'package:airkorea_api/airkorea_api.dart';

Future<void> main() async {
  final client = AirKoreaClient(
    serviceKey: 'YOUR_DATA_GO_KR_SERVICE_KEY',
    dataType: DataType.json,
  );

  try {
    // 1) 읍·면·동명으로 TM 기준좌표 조회
    final tmResult = await client.station
        .findTmCoordinateByUmd(umdName: '역삼동')
        .run();

    final tm = tmResult.toNullable()?.items.firstOrNull;
    if (tm case TmCoordinateItem(:final tmX?, :final tmY?)) {
      // 2) TM 좌표로 가장 가까운 측정소 조회
      final nearbyResult = await client.station
          .findAllNearby(tmX: tmX, tmY: tmY)
          .run();

      final stationName = nearbyResult.toNullable()?.items.firstOrNull?.stationName;
      if (stationName == null) return;

      // 3) 해당 측정소의 실시간 대기질 조회
      final airResult = await client.airPollution
          .findByStation(
            stationName: stationName,
            dataTerm: AirDataTerm.daily,
          )
          .run();

      airResult.match(
        (exception) => print('요청 실패 (${exception.type.name}): ${exception.message}'),
        (response) {
          final latest = response.items.firstOrNull;
          print(
            '[$stationName] ${latest?.dataTime} | '
            'PM10: ${latest?.pm10} (${latest?.pm10Grade?.label}) | '
            'PM2.5: ${latest?.pm25} (${latest?.pm25Grade?.label}) | '
            '통합지수: ${latest?.khai} (${latest?.khaiGrade?.label})',
          );
        },
      );
    }
  } finally {
    client.close();
  }
}
```

### 2. 시도별 실시간 대기질 & 전국 측정소 목록 조회

```dart
// 시도별 실시간 측정정보 (XML 선택 예시)
final sidoResult = await client.airPollution
    .findBySido(sidoName: '서울', dataType: DataType.xml)
    .run();

// 주소 필터로 측정소 상세 목록 조회
final stationsResult = await client.station
    .findAll(address: '서울', numOfRows: 50)
    .run();
```

### 3. 대기질 예보통보 조회 + 지역별 등급 파싱 (`regionalGrades`)

```dart
final forecastResult = await client.airPollution
    .findAllForecasts(
      searchDate: DateTime.now(),
      informCode: AirPollutantCode.pm10,
    )
    .run();

forecastResult.match(
  (error) => print('예보 조회 실패: ${error.message}'),
  (response) {
    final item = response.items.firstOrNull;
    if (item == null) return;
    print('발표: ${item.dataTime}');
    print('개황: ${item.overall}');
    print('서울 예보 등급: ${item.regionalGrades['서울']}');
  },
);
```
