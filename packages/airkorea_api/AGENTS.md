# AGENTS.md — `airkorea_api` Rules

Package-specific rules for `packages/airkorea_api`. Always follow the root [`AGENTS.md`](../../AGENTS.md) as well.

## Scope & Endpoints

Korea Environment Corporation AirKorea Open APIs on `apis.data.go.kr`:
- **Air Pollution (`ArpltnInforInqireSvc`)** → `client.airPollution` (`AirPollutionService`):
  - `findByStation` (`getMsrstnAcctoRltmMesureDnsty`), `findBySido` (`getCtprvnRltmMesureDnsty`), `findAllForecasts` (`getMinuDustFrcstDspth`)
- **Monitoring Stations (`MsrstnInfoInqireSvc`)** → `client.station` (`StationService`):
  - `findAll` (`getMsrstnList`), `findAllNearby` (`getNearbyMsrstnList`), `findTmCoordinateByUmd` (`getTMStdrCrdnt`)

## Package-Specific Rules

1. **No Cross-Slice Imports**:
   - `features/air_pollution/` and `features/station/` must never import each other; shared request base (`AirKoreaBaseRequest`), query validation (`AirKoreaQueryValidation`), config (`AirKoreaApiConfig`), and hooks live in `shared/`.
2. **AirKorea API Spec Specifics**:
   - Always send lowercase `returnType=json|xml` (via `DataType.name`), **not** `dataType`.
   - Format `searchDate` as `yyyy-MM-dd`.
   - Preserve endpoint-specific `ver` defaults (`1.3` for station realtime, `1.0` for sido realtime, `1.1` for nearby stations).
3. **Missing-Value (`"-"`) Coercion**:
   - AirKorea returns `"-"` or `""` during sensor maintenance. Always apply `AirKoreaNullableIntHook`, `AirKoreaNullableDoubleHook`, `AirKoreaNullableStringHook`, and `AirKoreaGradeHook` so missing values cleanly parse as `null`.
4. **Typed Enums & Private Bridge**:
   - Maintain `AirSido` (`.queryValue` / `fromName`), `AirQualityGrade` (`.code` / `.label` / `fromCode`), `AirDataTerm`, and `AirPollutantCode`.
   - `AirPollutionService.findBySido` accepts both `AirSido? sido` and `String? sidoName` via private `_resolveSidoName` **inside `buildQuery`** (rejecting both-provided and neither-provided as `Left(DataPortalException.validation)`).
5. **Code Generation**:
   - After modifying `@MappableClass` or `@Superclass` definitions, run:
     `(cd packages/airkorea_api && dart run build_runner build)`
