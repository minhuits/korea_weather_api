# korea_data_core

Shared Pure Dart 3 core utilities for Korean Public Data Portal (`apis.data.go.kr`) Open APIs.

## Features

- **Pluggable Client & Gateway**: `DataPortalClient` with default `DioDataPortalClient` (`package:dio` + `package:error_guard_dio`) and reusable `DataPortalGateway` returning `DataPortalResponseTask<T>`.
- **Service Key Normalization**: `ServiceKey.normalize` accepts both Encoding and Decoding keys without double-encoding issues, and `UriRedaction.redactingServiceKey()` masks keys before logging.
- **Unified JSON & XML Parsing**: `Payload` and `ResponseEnvelope` decode JSON and XML (`xml2json` Parker format), normalize direct JSON lists and single-item XML nodes, and map `<OpenAPI_ServiceResponse>` gateway errors automatically.
- **Structured Error Handling**: `DataPortalException` built on `error_guard` (`CustomCheckedException`) and `error_guard_fpdart` (`FpErrorGuard`, `DataPortalTask`, `DataPortalEither`) with `DataPortalErrorType` & `DataPortalApiErrorCode` enums, plus `DataPortalTaskExecution.runOrThrow()` for imperative `async`/`await` callers.
- **Data Portal Datetime & Location Utilities**: Pure Dart `DataPortalDateTime` (`yyyyMMdd` / `HHmm` / `yyyyMMddHHmm`, no `intl` required), `LambertConformalConic`, `GeoCoordinateConversion` / `GridCoordinateConversion`, and `KoreaLocation`.

---

## Installation

```yaml
dependencies:
  korea_data_core: ^1.1.0
```

## Agent Skill (Recommended)

If you use an AI coding agent (Antigravity, Claude Code, Codex, Cursor, etc.), installing the companion [`korea-weather-api`](https://github.com/minhuits/korea_weather_api/tree/master/skills/korea-weather-api) skill is recommended for accurate API usage, `.env`/GitHub Actions setup, and `Dio` caching patterns:

```bash
npx skills add minhuits/korea_weather_api --skill korea-weather-api
```

## Getting a Public Data Portal API Key (`data.go.kr`)

1. Sign up and log in at [data.go.kr](https://www.data.go.kr).
2. Search for your target Open API and submit **활용신청 (Request Access)** (developer accounts are auto-approved).
3. Copy your **General Service Key (Encoding or Decoding)** from **마이페이지 → 데이터 활용 → Open API → 개발계정**.
4. Pass either key directly to `ServiceKey.normalize(...)` (or any dependent client) — double-encoding of `%2B`/`%2F`/`%3D` is prevented automatically.
   - *(Note: Newly approved keys can take up to 1–2 hours to sync across the gateway.)*

---

## Usage Examples

### 1. Coordinates & Compact Datetime

```dart
import 'package:korea_data_core/korea_data_core.dart';

void main() {
  // Built-in Seoul location or custom WGS84 -> KMA DFS grid (nx, ny)
  const seoul = KoreaLocation.seoul;
  final busan = KoreaLocation.fromLatLng(latitude: 35.1796, longitude: 129.0756);
  print('Seoul grid: nx=${seoul.nx}, ny=${seoul.ny}'); // nx=60, ny=127

  // Extension-based round-trip conversion (GeoCoordinate <-> GridCoordinate)
  final grid = const GeoCoordinate(
    latitude: 35.1796,
    longitude: 129.0756,
  ).toGrid();
  final approxGeo = grid.toGeo();
  print('Busan grid: $grid -> approx $approxGeo');

  // Compact datetime formatting & parsing (no package:intl required)
  final now = DateTime(2026, 12, 25, 0, 30);
  print(now.toDate());     // 20261225
  print(now.toTime());     // 0030
  print(now.toDateTime()); // 202612250030
  print(DataPortalDateTime.tryParse('20261225', '0030'));
}
```

### 2. Building a Custom `apis.data.go.kr` Endpoint with `DataPortalGateway`

```dart
import 'package:korea_data_core/korea_data_core.dart';

Future<void> main() async {
  final client = DioDataPortalClient(onLog: print);
  final gateway = DataPortalGateway(client: client);

  try {
    final result = await gateway
        .fetch<Map<String, dynamic>>(
          path: '/B552584/ArpltnInforInqireSvc/getCtprvnRltmMesureDnsty',
          dataType: DataType.json,
          buildQuery: () {
            PaginationQuery.validate(pageNo: 1, numOfRows: 10);
            return {
              'serviceKey': ServiceKey.normalize('YOUR_SERVICE_KEY'),
              'returnType': DataType.json.name,
              'sidoName': '서울',
              'pageNo': '1',
              'numOfRows': '10',
            };
          },
          fromMap: (map) => map,
        )
        .run();

    result.match(
      (exception) => switch (exception.type) {
        DataPortalErrorType.api => print(
          'API error [${exception.apiErrorCode?.code}]: '
          '${exception.apiErrorCode?.description}',
        ),
        _ => print('Failed (${exception.type.name}): ${exception.message}'),
      },
      (response) => print('Loaded ${response.items.length} items'),
    );

    // Or use runOrThrow() if you prefer imperative try/catch over Either:
    // final response = await gateway.fetch(...).runOrThrow();
  } finally {
    client.close();
  }
}
```
