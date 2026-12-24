## 0.1.0

* Initial release of `korea_data_core` shared public data portal core package.
* Added `DataPortalClient`, `DioDataPortalClient` (`dio` + `error_guard_dio`), `KoreaDataExecutor`, `QueryValidator`, `ServiceKeyNormalizer`, and `ResponseParser` (`xml2json` + `zard`).
* Added `DataPortalException` (`error_guard` `CustomCheckedException`) with `DataPortalErrorType` and `DataPortalApiErrorCode` enums.
* Added pure Dart `CompactDateTime`, `LambertConformalConic`, `GridConverter`, and `KoreaLocation`.
