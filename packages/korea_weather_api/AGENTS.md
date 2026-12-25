# AGENTS.md — `korea_weather_api` Rules

Package-specific rules for `packages/korea_weather_api`. Always follow the root [`AGENTS.md`](../../AGENTS.md) as well.

## Scope & Endpoints

Korea Meteorological Administration (KMA) Open APIs on `apis.data.go.kr`:
- **Short-term (`VilageFcstInfoService_2.0`)** → `client.shortTerm` (`ShortTermForecastService`):
  - `findNowcastByLocation` (`getUltraSrtNcst`), `findUltraForecastByLocation` (`getUltraSrtFcst`), `findForecastByLocation` (`getVilageFcst`), `findVersionByFileType` (`getFcstVersion`)
- **Mid-term (`MidFcstInfoService`)** → `client.midTerm` (`MidTermForecastService`):
  - `findOutlookByStation` (`getMidFcst`), `findLandByRegion` (`getMidLandFcst`), `findTemperatureByRegion` (`getMidTa`), `findSeaByRegion` (`getMidSeaFcst`)

## Package-Specific Rules

1. **No Cross-Slice Imports**:
   - `features/short_term_forecast/` and `features/mid_term_forecast/` must never import each other; shared request base (`KmaBaseRequest`), config (`KmaApiConfig`), and hooks live in `shared/`.
2. **Base Time & Schedule Resolution**:
   - Support both `DateTime? dateTime` (auto-resolved via `WeatherBaseTime.auto`) and `WeatherBaseTime? baseTime` (`auto` / `exact`) on all service methods via package-internal `WeatherBaseTimeResolution.resolveWith(dateTime)` **inside `buildQuery`**.
   - Keep schedule math pure and local in `ShortTermSchedule.find*` and `MidTermSchedule.find`.
3. **Mid-Term Region Sealed Unions (`sealed class` + `enum implements`)**:
   - Expose compile-time safe unions (`MidTermStationCode`, `MidTermLandCode`, `MidTermTemperatureCode`, `MidTermSeaCode`) with `.query(String)` factory constructors and `enum` implementations (`MidTermStation`, `MidTermLandRegion`, `MidTermTemperatureRegion`, `MidTermSeaRegion`) providing `.code`, `.label`, and `fromCode()`.
   - `MidTermForecastService` methods accept these sealed union types directly (`station`, `region`).
4. **Domain Models & Projections**:
   - Use `@MappableField(key: ...)` for clean Dart field names (`value`, `summary`, `regionId`) and `KmaDateTimeHook` / `Flexible*Hook` for XML/JSON parity.
   - Keep grouping/indexing extensions (`ShortTermForecastGrouping`, `UltraShortForecastGrouping`, `UltraShortNowcastIndexing`) as thin interfaces delegating to private `_ForecastGrouping`.
5. **Code Generation**:
   - After modifying `@MappableClass` or `@Superclass` definitions, run:
     `(cd packages/korea_weather_api && dart run build_runner build)`
