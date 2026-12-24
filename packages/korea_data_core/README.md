# korea_data_core

Shared Pure Dart 3 core utilities for Korean Public Data Portal (`data.go.kr`) Open APIs.

## Features

- **Pluggable HTTP Abstraction**: `DataPortalClient` with default `DioDataPortalClient` (`package:dio` + `package:error_guard_dio`), easily injectable with custom `Dio` instances or mock clients.
- **Service Key Normalization**: `ServiceKeyNormalizer` accepts both Encoding and Decoding keys without double-encoding issues.
- **Unified JSON & XML Parsing**: `ResponseParser` converts XML payloads via `xml2json` Parker format, normalizes single-item lists, and parses `<OpenAPI_ServiceResponse>` gateway errors automatically.
- **Structured Error Handling**: `DataPortalException` built on `error_guard` (`CustomCheckedException`) and `error_guard_fpdart` (`DataPortalTask`) with `DataPortalErrorType` & `DataPortalApiErrorCode` enums.
- **Data Portal Datetime & Location Utilities**: Pure Dart `DataPortalDateTime` (`yyyyMMdd`/`HHmm`/`yyyyMMddHHmm`, no `intl` required) and `LambertConformalConic` / `GeoCoordinateConversion` / `GridCoordinateConversion` / `KoreaLocation`.
