## 1.0.2

* **FIX**: Replaced `zard` with WASM-compatible `luthor` to achieve full Flutter Web and Dart WASM compatibility.
* **CHORE**: Updated `pubspec.yaml` description to pure English ASCII for `pub.dev` validation.

## 1.0.1

* **DOCS**: Added end-to-end 3-step location-to-air-quality usage examples, regional forecast examples, and `data.go.kr` API key issuance guide to README.

## 1.0.0

* Initial release of `airkorea_api` built on `korea_data_core` (Pure Dart 3, FSD architecture).
* Added `AirKoreaClient` with `airPollution` (`ArpltnInforInqireSvc`: `findByStation`, `findBySido`, `findAllForecasts`) and `station` (`MsrstnInfoInqireSvc`: `findAll`, `findAllNearby`, `findTmCoordinateByUmd`) namespaces.
* Added `dart_mappable` response models (`AirMeasurementItem`, `AirForecastItem`, `NearbyStationItem`, `StationItem`, `TmCoordinateItem`) with `"-"` missing-value hooks and `AirQualityGrade` / `regionalGrades` helpers.
* Added `superclass` merged request DTOs and `zard` boundary validation with `returnType=json|xml` support.
