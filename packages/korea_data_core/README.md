# korea_data_core

Shared Pure Dart 3 core utilities for Korean Public Data Portal (`apis.data.go.kr`) Open APIs.

## Features

- **Pluggable Client & Gateway**: `DataPortalClient` with default `DioDataPortalClient` (`package:dio` + `package:error_guard_dio`) and reusable `DataPortalGateway` returning `DataPortalResponseTask<T>`.
- **Service Key Normalization**: `ServiceKey.normalize` accepts both Encoding and Decoding keys without double-encoding issues, and `UriRedaction.redactingServiceKey()` masks keys before logging.
- **Unified JSON & XML Parsing**: `Payload` and `ResponseEnvelope` decode JSON and XML (`xml2json` Parker format), normalize direct JSON lists and single-item XML nodes, and map `<OpenAPI_ServiceResponse>` gateway errors automatically.
- **Structured Error Handling**: `DataPortalException` built on `error_guard` (`CustomCheckedException`) and `error_guard_fpdart` (`FpErrorGuard`, `DataPortalTask`, `DataPortalEither`) with `DataPortalErrorType` & `DataPortalApiErrorCode` enums.
- **Data Portal Datetime & Location Utilities**: Pure Dart `DataPortalDateTime` (`yyyyMMdd` / `HHmm` / `yyyyMMddHHmm`, no `intl` required), `LambertConformalConic`, `GeoCoordinateConversion` / `GridCoordinateConversion`, and `KoreaLocation`.

---

## Installation

```yaml
dependencies:
  korea_data_core: ^1.0.0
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
  // WGS84 -> KMA DFS grid (nx, ny)
  final seoul = KoreaLocation.fromLatLng(
    latitude: 37.5635694,
    longitude: 126.9800083,
  );
  print('Seoul grid: nx=${seoul.nx}, ny=${seoul.ny}'); // nx=60, ny=127

  // Extension-based round-trip conversion
  final approxGeo = seoul.grid.toGeo();
  print('Approx geo: ${approxGeo.latitude}, ${approxGeo.longitude}');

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
          buildQuery: () => {
            'serviceKey': ServiceKey.normalize('YOUR_SERVICE_KEY'),
            'returnType': DataType.json.name,
            'sidoName': '서울',
            'pageNo': '1',
            'numOfRows': '10',
          },
          fromMap: (map) => map,
        )
        .run();

    result.match(
      (exception) => print('Failed (${exception.type.name}): ${exception.message}'),
      (response) => print('Loaded ${response.items.length} items'),
    );
  } finally {
    client.close();
  }
}
```
