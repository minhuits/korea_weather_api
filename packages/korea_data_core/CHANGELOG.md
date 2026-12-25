## 2.0.0

* **BREAKING**: Removed `DataPortalRawResponse.make` factory and unified `headers = const {}` default into the `const DataPortalRawResponse(...)` default constructor.

## 1.1.0

* **FEAT**: Added `DataPortalTaskExecution.runOrThrow()` extension on `DataPortalTask<R>` / `DataPortalResponseTask<T>` for imperative `async`/`await` + `try/catch` callers.
* **FIX**: Replaced `zard` (which transitively imported `dart:io`) with WASM-compatible `luthor` to achieve full Flutter Web and Dart WASM compatibility.
* **CHORE**: Expanded `equatable` constraint to `>=2.0.7 <4.0.0` (supports `equatable` 3.0.0) and shortened `pubspec.yaml` description to pure ASCII within 60–180 characters.
* **DOCS**: Updated README and examples to showcase `KoreaLocation.seoul`, `PaginationQuery.validate`, `DataPortalErrorType`, and the companion AI Agent Skill.

## 1.0.1

* **DOCS**: Added detailed usage examples (`KoreaLocation`, `DataPortalDateTime`, `DataPortalGateway`) and `data.go.kr` API key issuance guide to README.

## 1.0.0

* Initial release of `korea_data_core` shared Korean Public Data Portal (`apis.data.go.kr`) core package.
* Added `DataPortalClient`, `DioDataPortalClient` (`dio` + `error_guard_dio`), `DataPortalGateway`, `PaginationQuery`, `ServiceKey`, `Payload`, and `ResponseEnvelope` (`xml2json` + `zard`).
* Added `DataPortalException` (`error_guard` `CustomCheckedException`), `DataPortalTask`, `DataPortalResponseTask`, `DataPortalEither` (`error_guard_fpdart` `FpErrorGuard`), and `DataPortalErrorType` / `DataPortalApiErrorCode` enums.
* Added pure Dart `DataPortalDateTime`, `LambertConformalConic`, `GeoCoordinateConversion` / `GridCoordinateConversion`, and `KoreaLocation` (`Equatable` value objects).
