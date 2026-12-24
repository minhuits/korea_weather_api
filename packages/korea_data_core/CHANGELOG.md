## 1.0.1

* **DOCS**: Added detailed usage examples (`KoreaLocation`, `DataPortalDateTime`, `DataPortalGateway`) and `data.go.kr` API key issuance guide to README.

## 1.0.0

* Initial release of `korea_data_core` shared Korean Public Data Portal (`apis.data.go.kr`) core package.
* Added `DataPortalClient`, `DioDataPortalClient` (`dio` + `error_guard_dio`), `DataPortalGateway`, `PaginationQuery`, `ServiceKey`, `Payload`, and `ResponseEnvelope` (`xml2json` + `zard`).
* Added `DataPortalException` (`error_guard` `CustomCheckedException`), `DataPortalTask`, `DataPortalResponseTask`, `DataPortalEither` (`error_guard_fpdart` `FpErrorGuard`), and `DataPortalErrorType` / `DataPortalApiErrorCode` enums.
* Added pure Dart `DataPortalDateTime`, `LambertConformalConic`, `GeoCoordinateConversion` / `GridCoordinateConversion`, and `KoreaLocation` (`Equatable` value objects).
