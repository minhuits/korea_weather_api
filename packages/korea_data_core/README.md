# korea_data_core

Shared Pure Dart 3 core utilities for Korean Public Data Portal (`apis.data.go.kr`) Open APIs.

## Features

- **Pluggable Client & Gateway**: `DataPortalClient` with default `DioDataPortalClient` (`package:dio` + `package:error_guard_dio`) and reusable `DataPortalGateway` returning `DataPortalResponseTask<T>`.
- **Service Key Normalization**: `ServiceKey.normalize` accepts both Encoding and Decoding keys without double-encoding issues, and `UriRedaction.redactingServiceKey()` masks keys before logging.
- **Unified JSON & XML Parsing**: `Payload` and `ResponseEnvelope` decode JSON and XML (`xml2json` Parker format), normalize direct JSON lists and single-item XML nodes, and map `<OpenAPI_ServiceResponse>` gateway errors automatically.
- **Structured Error Handling**: `DataPortalException` built on `error_guard` (`CustomCheckedException`) and `error_guard_fpdart` (`FpErrorGuard`, `DataPortalTask`, `DataPortalEither`) with `DataPortalErrorType` & `DataPortalApiErrorCode` enums.
- **Data Portal Datetime & Location Utilities**: Pure Dart `DataPortalDateTime` (`yyyyMMdd` / `HHmm` / `yyyyMMddHHmm`, no `intl` required), `LambertConformalConic`, `GeoCoordinateConversion` / `GridCoordinateConversion`, and `KoreaLocation`.
