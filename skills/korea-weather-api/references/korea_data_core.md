# `korea_data_core` Reference

Use `korea_data_core` (`^2.0.0`) when building custom Korean Public Data Portal
(`apis.data.go.kr`) clients or reusing coordinate, datetime, and envelope
parsing utilities.

## 1. Transport & Gateway

- **`DataPortalClient`**: Abstract transport interface (`request(Uri, {headers, timeout})` and `close()`).
- **`DioDataPortalClient`**: Default `dio` + `error_guard_dio` implementation.
  Redacts `serviceKey` / `ServiceKey` in logs via `UriRedaction.redactingServiceKey()`.
- **`DataPortalGateway`**: Composes URI building → request → HTTP 2xx check →
  `ResponseEnvelope.parse` using `FpErrorGuard` (`error_guard_fpdart`).
- **`DataPortalTaskExecution.runOrThrow()`**: Optional imperative helper on any
  `DataPortalTask<R>` / `DataPortalResponseTask<T>` that resolves to `Future<R>`
  and throws `DataPortalException` on `Left`.

```dart
final gateway = DataPortalGateway(
  client: DioDataPortalClient(onLog: print),
  timeout: const Duration(seconds: 15),
);

final task = gateway.fetch<MyModel>(
  path: '/B552584/MyService/myOperation',
  dataType: DataType.json,
  buildQuery: () => {
    'serviceKey': ServiceKey.normalize(rawKey),
    'pageNo': '1',
    'numOfRows': '10',
  },
  fromMap: MyModel.fromMap,
);
```

## 2. Unified JSON & XML Envelope Parsing

- `ResponseEnvelope.parse<T>(...)` returns `DataPortalEither<DataPortalResponse<T>>`.
- `ResponseEnvelope.parseOrThrow<T>(...)` is the throwing convenience wrapper.
- Automatically handles:
  - Standard JSON `{response: {header, body: {items: {item: [...]}}}}`
  - Direct JSON list `{response: {header, body: {items: [...]}}}` (AirKorea)
  - XML via `xml2json` Parker format (including single `<item>` map normalization)
  - `<OpenAPI_ServiceResponse><cmmMsgHeader>` gateway errors even when JSON was requested

## 3. Coordinates & Location

```dart
// From WGS84 latitude/longitude (automatically validates & converts to KMA nx/ny)
final seoul = KoreaLocation.fromLatLng(
  latitude: 37.5635694,
  longitude: 126.9800083,
);

// Directly from KMA DFS grid coordinates
final gridLoc = KoreaLocation.fromGrid(nx: 60, ny: 127);

// Extension interfaces
final grid = const GeoCoordinate(latitude: 37.5635694, longitude: 126.9800083).toGrid();
final approxGeo = grid.toGeo();
```

## 4. Compact DateTime (`DataPortalDateTime`)

```dart
final now = DateTime(2026, 12, 24, 5, 30);
now.toDate();     // '20261224'
now.toTime();     // '0530'
now.toDateTime(); // '202612240530'

final parsed = DataPortalDateTime.tryParse('20261224', '0530'); // DateTime(2026, 12, 24, 5, 30)
```
