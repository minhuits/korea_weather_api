## 0.1.0

* Initial release of `korea_data_core` shared public data portal core package.
* Added `KoreaDataHttpClient`, `DioKoreaDataClient` (`dio` + `error_guard_dio`), `KoreaDataExecutor`, `QueryValidator`, `ServiceKeyNormalizer`, and `ResponseParser` (`xml2json` + `zard`).
* Added `KoreaDataException` (`error_guard` `CustomCheckedException`) with `KoreaDataErrorType` and `KoreaDataApiErrorCode` enums.
* Added pure Dart `CompactDateTime`, `LambertConformalConic`, `GridConverter`, and `KoreaLocation`.
