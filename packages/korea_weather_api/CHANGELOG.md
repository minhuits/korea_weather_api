## 2.0.0

* **BREAKING**: Migrated to Pure Dart 3 (`sdk: ^3.8.0`) within a Dart Pub Workspace monorepo (`korea_data_core`, `korea_weather_api`, `airkorea_api`).
* **BREAKING**: Removed Flutter SDK dependency, `pretty_dio_logger`, `intl`, and global `WeatherHttpOverrides`. Upgraded HTTP layer to `dio` v5 + `error_guard_dio` via `DataPortalClient`.
* **BREAKING**: Redesigned Public API around `KoreaWeatherClient` (`client.shortTerm.*`) returning `DataPortalTask<DataPortalResponse<T>>` (`fpdart` + `error_guard_fpdart`).
* **FIX**: Fixed `ShortTermDateTimeResolver` to compute release times strictly from passed `DateTime` in KST (UTC+9), resolving historical date lookup (Issue #1), midnight `2400` formatting bug, and `ForecastVersion` `month - 30` bug.
* **FEAT**: Added Mid-term Forecast (`MidFcstInfoService`) service namespace (`client.midTerm.*`): `getOutlook`, `getLandForecast`, `getTemperature`, `getSeaForecast` with `toDailyForecasts()` helpers and `MidTermDateTimeResolver` (`0600` / `1800`).
* **FEAT**: Adopted 3-way separation of concerns: `dart_mappable` (models & `FlexibleIntHook`), `superclass` (merged API request DTOs), and `zard` (runtime schema validation).
* **FEAT**: Added `KoreaLocation.fromLatLng` & `KoreaLocation.grid`, `WeatherBaseTime.auto` & `WeatherBaseTime.manual`, `DataPortalException` with `DataPortalErrorType` & `DataPortalApiErrorCode` enums, `xml2json` unified JSON/XML parsing, and `ForecastGroup` domain helpers (`groupByForecastTime`).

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
