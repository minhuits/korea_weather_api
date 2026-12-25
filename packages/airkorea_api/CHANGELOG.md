## 3.0.0

* **BREAKING**: Upgraded `korea_data_core` dependency to `^2.0.0` (re-exported `DataPortalRawResponse` now uses `const DataPortalRawResponse(...)` without `.make`).
* **REFACTOR**: Renamed internal `air_grade.dart` to `air_types.dart`.

## 2.0.0

* **BREAKING / FEAT**: Replaced raw `String sidoName` parameter in `AirPollutionService.findBySido` with compile-time safe `sealed class` + `enum implements` union (`AirSidoCode` / `AirSido`). Pass `AirSido.seoul` directly or wrap custom names with `AirSidoCode.query('...')`.
* **FEAT**: Re-exported `DataPortalTaskExecution.runOrThrow()` from `korea_data_core` (`^1.1.0`).
* **FIX**: Replaced `zard` with WASM-compatible `luthor` to achieve full Flutter Web and Dart WASM compatibility.
* **CHORE**: Updated `pubspec.yaml` description to pure English ASCII and added opt-in live API smoke tests (`test/live_smoke_test.dart`).
* **DOCS**: Added `.env` / GitHub Actions key management guidance, AI Agent Skill installation instructions, and updated README & `example/` to showcase `AirSido`, `AirDataTerm`, `AirPollutantCode`, and `AirQualityGrade`.

## 1.0.1

* **DOCS**: Added end-to-end 3-step location-to-air-quality usage examples, regional forecast examples, and `data.go.kr` API key issuance guide to README.

## 1.0.0

* Initial release of `airkorea_api` built on `korea_data_core` (Pure Dart 3, FSD architecture).
* Added `AirKoreaClient` with `airPollution` (`ArpltnInforInqireSvc`: `findByStation`, `findBySido`, `findAllForecasts`) and `station` (`MsrstnInfoInqireSvc`: `findAll`, `findAllNearby`, `findTmCoordinateByUmd`) namespaces.
* Added `dart_mappable` response models (`AirMeasurementItem`, `AirForecastItem`, `NearbyStationItem`, `StationItem`, `TmCoordinateItem`) with `"-"` missing-value hooks and `AirQualityGrade` / `regionalGrades` helpers.
* Added `superclass` merged request DTOs and `zard` boundary validation with `returnType=json|xml` support.
