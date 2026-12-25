## 4.0.0

* **BREAKING**: Unified mid-term symbols under `Mid*` (`MidForecastService`, `MidSchedule`, `MidStationCode` / `MidStation`, `MidLandCode` / `MidLandRegion`, `MidTemperatureCode` / `MidTemperatureRegion`, `MidSeaCode` / `MidSeaRegion`).
* **BREAKING**: Upgraded `korea_data_core` dependency to `^2.0.0` (removed `DataPortalRawResponse.make` in favor of `const DataPortalRawResponse`).
* **REFACTOR**: Renamed internal `mid_term_region.dart` to `mid_code.dart`.

## 3.0.0

* **BREAKING / FEAT**: Replaced raw `String` `stationId` / `regionId` parameters in `MidTermForecastService` with compile-time safe `sealed class` + `enum implements` unions (`MidTermStationCode` / `MidTermStation`, `MidTermLandCode` / `MidTermLandRegion`, `MidTermTemperatureCode` / `MidTermTemperatureRegion`, `MidTermSeaCode` / `MidTermSeaRegion`). Pass enum values directly or wrap custom codes with `.query('...')`.
* **FEAT**: Added convenient `DateTime? dateTime` parameter across all `ShortTermForecastService` and `MidTermForecastService` methods (auto-resolving to `WeatherBaseTime.auto(dateTime)` while keeping `WeatherBaseTime? baseTime` for explicit control).
* **FEAT**: Re-exported `DataPortalTaskExecution.runOrThrow()` from `korea_data_core` (`^1.1.0`).
* **FIX**: Replaced `zard` with WASM-compatible `luthor` to achieve full Flutter Web and Dart WASM compatibility.
* **CHORE**: Expanded `equatable` constraint to `>=2.0.7 <4.0.0`, updated `pubspec.yaml` description to pure English ASCII, and added opt-in live API smoke tests (`test/live_smoke_test.dart`).
* **DOCS**: Added `.env` / GitHub Actions key management guidance, AI Agent Skill installation instructions, and updated README & `example/` to showcase all enums and domain helpers.

## 2.0.1

* **DOCS**: Added detailed short-term/mid-term usage examples, v1.x to v2.0.0 migration `diff` & mapping table, and `data.go.kr` API key issuance guide to README.

## 2.0.0

* **BREAKING**: Migrated to Pure Dart 3 (`sdk: ^3.8.0`) within a Dart Pub Workspace monorepo (`korea_data_core`, `korea_weather_api`, `airkorea_api`).
* **BREAKING**: Removed Flutter SDK dependency, `pretty_dio_logger`, `intl`, and global `WeatherHttpOverrides`. Upgraded transport layer to `dio` v5 + `error_guard_dio` via `DataPortalClient` / `DioDataPortalClient`.
* **BREAKING**: Redesigned Public API around `KoreaWeatherClient` (`client.shortTerm.*`, `client.midTerm.*`) returning `DataPortalResponseTask<T>` (`fpdart` + `error_guard_fpdart`).
* **FIX**: Fixed `ShortTermSchedule` to compute release times strictly from passed local `DateTime` (`DateTime.new`), resolving historical date lookup (Issue #1), midnight `2400` formatting bug, and `ForecastVersion` `month - 30` bug.
* **FEAT**: Added Mid-term Forecast (`MidFcstInfoService`) service namespace (`client.midTerm.*`): `findOutlookByStation`, `findLandByRegion`, `findTemperatureByRegion`, `findSeaByRegion` with `toDailyForecasts()` projections and `MidTermSchedule.find` (`0600` / `1800`).
* **FEAT**: Adopted 4-way separation of concerns: `dart_mappable` (models & `MappingHook`), `equatable` (value objects), `superclass` (merged API request DTOs with `toQuery()`), and `zard` (runtime schema validation).
* **FEAT**: Added `KoreaLocation.fromLatLng` & `KoreaLocation.fromGrid`, `WeatherBaseTime.auto` & `WeatherBaseTime.exact`, `DataPortalException` with `DataPortalErrorType` & `DataPortalApiErrorCode` enums, `xml2json` unified JSON/XML parsing, and `ForecastGroup` domain helpers (`groupedByForecastTime`, `indexedByCategory`).

## 1.0.4

* DateTimeAdapter Class Code Recycle
* ChangeMapParameter Class Code Recycle
* MapAdapter Class Code Recycle
* LICENSE 문서 업데이트: 연도와 저작권 소유자의 이름 추가

## 1.0.3

* Request Models Code Recycle : 불필요한 Json Key 제거

## 1.0.2

* README 문서 업데이트

## 1.0.1

* README 문서 업데이트

## 1.0.0

* initial release version.

## 0.0.1

* Describe initial release.
