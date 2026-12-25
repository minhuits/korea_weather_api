---
name: korea-weather-api
description: >-
  Guides Dart and Flutter applications using the Korean Public Data Portal
  package suite (korea_data_core, korea_weather_api, airkorea_api). Use when
  integrating KMA short-term/mid-term weather forecasts
  (VilageFcstInfoService_2.0, MidFcstInfoService), AirKorea real-time air
  quality or monitoring stations (ArpltnInforInqireSvc, MsrstnInfoInqireSvc),
  converting WGS84 coordinates to KMA DFS grid coordinates, or handling
  DataPortalResponseTask and DataPortalException errors.
---

# Using the Korea Public Data Package Suite

Pure Dart 3 (`sdk: ^3.8.0`) packages for Korean Public Data Portal
(`apis.data.go.kr`) Open APIs, compatible with Flutter (iOS, Android, Web,
Desktop) and Dart Server/CLI.

## 1. Choosing Packages

Install only the packages required by the target project, and read only the
corresponding reference files:

| Use Case | Package | Reference |
| :--- | :--- | :--- |
| Shared core (HTTP, XML/JSON, errors, grid, datetime) | `korea_data_core: ^1.1.0` | [Core Guide](./references/korea_data_core.md) |
| KMA Short-term & Mid-term Weather Forecasts | `korea_weather_api: ^3.0.0` | [Weather Guide](./references/korea_weather_api.md) |
| AirKorea Air Quality & Monitoring Stations | `airkorea_api: ^2.0.0` | [AirKorea Guide](./references/airkorea_api.md) |
| Environment Key Management (`flutter_dotenv`) & `Dio` Caching | All packages | [Env & Caching Guide](./references/env_guide.md) |

`korea_weather_api` and `airkorea_api` re-export the core types
(`DataPortalClient`, `DioDataPortalClient`, `DataPortalException`,
`DataPortalErrorType`, `DataPortalApiErrorCode`, `DataPortalResponseTask`,
`DataType`, `KoreaLocation`, `DataPortalDateTime`), so consumers rarely need to
import `korea_data_core` directly.

## 2. Core Patterns

### Functional Error Handling (`DataPortalResponseTask<T>`)
Every service endpoint returns a lazy `DataPortalResponseTask<T>`
(`TaskEither<DataPortalException, DataPortalResponse<T>>`). Execute with
`.run()` and exhaustively handle `Left` and `Right` via `.match(...)` (or call
`.runOrThrow()` for imperative `async`/`await` + `try/catch`):

```dart
final result = await client.shortTerm.findForecastByLocation(location: seoul).run();

result.match(
  (exception) => switch (exception.type) {
    DataPortalErrorType.api => print(
      'API error [${exception.apiErrorCode?.code ?? exception.rawResultCode}]: '
      '${exception.apiErrorCode?.description ?? exception.rawResultMessage}',
    ),
    DataPortalErrorType.http => print('HTTP ${exception.statusCode}'),
    DataPortalErrorType.network => print('Network failure: ${exception.message}'),
    DataPortalErrorType.parse => print('Parse failure: ${exception.message}'),
    DataPortalErrorType.validation => print('Invalid input: ${exception.message}'),
  },
  (response) {
    print('Items: ${response.items.length}, hasMore: ${response.pagination.hasMore}');
  },
);
```

### Custom `Dio` / Mock `DataPortalClient` Injection & Lifecycle
- Inject a custom `Dio` instance via `DioDataPortalClient(dio: customDio)` or
  implement `DataPortalClient` directly for tests.
- Always call `client.close()` in a `finally` block (or DI dispose hook) when the
  client owns its underlying `Dio` instance.

```dart
final weather = KoreaWeatherClient(
  serviceKey: envKey, // Encoding or Decoding key — normalized automatically
  client: DioDataPortalClient(dio: customDio, onLog: print),
);
try {
  // ...
} finally {
  weather.close();
}
```

## 3. Anti-Patterns to Avoid

1. **Do not manually URL-encode `serviceKey`**: `ServiceKey.normalize` accepts
   both Encoding and Decoding keys and prevents `%2B`/`%2F`/`%3D`
   double-encoding automatically.
2. **Do not bypass TLS/SSL (`HttpOverrides`)**: All packages are Pure Dart 3 and
   use standard HTTPS endpoints on `apis.data.go.kr`.
3. **Do not log raw request URIs**: Use `uri.redactingServiceKey()` so secrets
   are masked as `REDACTED`.
4. **Do not convert `DateTime` manually to UTC+9**: Pass standard local
   `DateTime` values (`DateTime.new` / `DateTime.now()`).
5. **Do not swallow Dart `Error`**: Only expected failures arrive in `Left`;
   programmer bugs (`Error` / `UncheckedError`) propagate uncaught via
   `error_guard_fpdart`.
