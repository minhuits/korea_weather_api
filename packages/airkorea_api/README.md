# airkorea_api

한국환경공단 에어코리아 대기오염정보(`ArpltnInforInqireSvc`) 및 측정소정보(`MsrstnInfoInqireSvc`) Open API를 Pure Dart 3로 연동하는 패키지입니다.

## 주요 특징

- **Pure Dart 3 패키지**: Flutter(iOS, Android, Web, Desktop) 및 Dart 서버/CLI 모두 지원
- **서비스 네임스페이스 API (JPA `findAll` / `findBy` / `find` 규칙)**:
  - `client.airPollution.*`: `findByStation`, `findBySido` (`AirSido` Enum / `AirSidoCode.query`), `findAllForecasts`
  - `client.station.*`: `findAll`, `findAllNearby`, `findTmCoordinateByUmd`
- **`fpdart` + `error_guard` 기반 에러 처리**: `DataPortalResponseTask<T>` 반환 + 일반 `async`/`await`용 `.runOrThrow()` 확장 메서드 제공
- **결측치(`"-"`) 안전 파싱**: 장비 점검/통신장애로 내려오는 `"-"` 값을 `null`로 자동 변환
- **JSON + XML 통합 파싱**: `returnType=json|xml` 자동 매핑 및 게이트웨이 XML 에러 폴백

---

## 설치

```yaml
dependencies:
  airkorea_api: ^3.0.0
```

## AI 에이전트 스킬 설치 (권장)

Antigravity, Claude Code, Codex, Cursor 등 AI 코딩 에이전트를 사용 중이라면 공식 스킬([`skills/korea-weather-api`](https://github.com/minhuits/korea_weather_api/tree/master/skills/korea-weather-api))을 설치해두는 것을 권장합니다. API 사용 패턴, `.env`/GitHub Actions 키 설정, `Dio` 캐싱 예제를 에이전트가 바로 참조합니다.

```bash
npx skills add minhuits/korea_weather_api --skill korea-weather-api
```

## 공공데이터포털 API 인증키 발급 방법

1. [공공데이터포털(data.go.kr)](https://www.data.go.kr)에 회원가입 및 로그인합니다.
2. 포털 검색창에서 아래 Open API를 검색해 **활용신청**을 진행합니다 (개발계정 자동 승인):
   - **한국환경공단_에어코리아_대기오염정보** (`ArpltnInforInqireSvc` → `client.airPollution.*`)
   - **한국환경공단_에어코리아_측정소정보** (`MsrstnInfoInqireSvc` → `client.station.*`)
3. **마이페이지 → 데이터 활용 → Open API → 개발계정**에서 발급된 **일반 인증키(Encoding 또는 Decoding)**를 복사합니다.
4. `AirKoreaClient(serviceKey: ...)`에 그대로 전달하면 Encoding/Decoding 키 모두 자동으로 정규화됩니다.
   - *(참고: 활용신청 직후에는 게이트웨이 키 동기화까지 최대 1~2시간 소요될 수 있습니다.)*

### API 키 관리 (`.env` / GitHub Actions)

- **로컬 개발 (`.env`)**: 인증키를 소스코드에 하드코딩하지 않도록 프로젝트 루트의 `.env` 파일(`.gitignore` 등록 필수)에 키를 보관하고, Flutter 앱에서는 [`flutter_dotenv`](https://pub.dev/packages/flutter_dotenv)로 로드해 주입하는 것을 권장합니다.
- **CI/CD (GitHub Actions)**: 저장소의 **Settings → Secrets and variables → Actions**에 인증키를 Secret으로 등록한 뒤 워크플로우 실행 시 환경변수나 `.env`로 주입해 저장소 노출 없이 빌드·테스트할 수 있습니다.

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

      final stationName =
          nearbyResult.toNullable()?.items.firstOrNull?.stationName;
      if (stationName == null) return;

      // 3) 해당 측정소의 실시간 대기질 조회
      final airResult = await client.airPollution
          .findByStation(
            stationName: stationName,
            dataTerm: AirDataTerm.daily,
          )
          .run();

      airResult.match(
        (exception) => switch (exception.type) {
          DataPortalErrorType.api => print(
            'API 오류 [${exception.apiErrorCode?.code}]: '
            '${exception.apiErrorCode?.description}',
          ),
          _ => print('요청 실패 (${exception.type.name}): ${exception.message}'),
        },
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

### 2. 시도별 실시간 대기질 (`AirSido` & `AirSidoCode.query`) 및 측정소 목록 조회

```dart
// Enum으로 바로 조회 + runOrThrow()
final seoulAir = await client.airPollution
    .findBySido(sido: AirSido.seoul, dataType: DataType.xml)
    .runOrThrow();

// 주소 필터로 측정소 상세 목록 조회 (AirSido.queryValue 활용)
final stationsResult = await client.station
    .findAll(address: AirSido.seoul.queryValue, numOfRows: 50)
    .run();

// 필요 시 원본 시도명을 AirSidoCode.query()로 직접 전달 가능
final busanResult = await client.airPollution
    .findBySido(sido: const AirSidoCode.query('부산'))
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
    print('서울 예보 등급: ${item.regionalGrades[AirSido.seoul.queryValue]}');
  },
);
```
