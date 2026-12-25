# AGENTS.md — `korea_data_core` Rules

Package-specific rules for `packages/korea_data_core`. Always follow the root [`AGENTS.md`](../../AGENTS.md) as well.

## Scope & Responsibilities

Shared, domain-neutral foundation for Korean Public Data Portal (`apis.data.go.kr`) Open APIs:
- **Transport & Gateway**: `DataPortalClient`, `DioDataPortalClient`, `DataPortalGateway`
- **Security & Query Helpers**: `ServiceKey`, `PaginationQuery`, `UriRedaction`
- **Envelope & Payload Decoding**: `Payload`, `ResponseEnvelope`, `DataPortalResponse`, `ResponseHeader`, `PaginationInfo`
- **Error & Execution Boundaries**: `DataPortalException`, `DataPortalErrorType`, `DataPortalApiErrorCode`, `DataPortalTask`, `DataPortalEither`, `DataPortalResponseTask`, `DataPortalTaskExecution.runOrThrow()`
- **DateTime & Coordinates**: `DataPortalDateTime`, `LambertConformalConic`, `GeoCoordinate`, `GridCoordinate`, `KoreaLocation`, `GeoCoordinateConversion`, `GridCoordinateConversion`

## Package-Specific Rules

1. **Domain-Neutral Only**: Never add KMA-specific or AirKorea-specific models, paths, or enums here.
2. **Transport (`DioDataPortalClient`)**:
   - Omit `sendTimeout` on body-less `GET` requests (avoids `dio` runtime warnings).
   - Always redact `serviceKey` / `ServiceKey` via `UriRedaction.redactingServiceKey()` before calling `onLog`.
3. **Gateway & Error Boundaries (`DataPortalGateway`, `Payload`)**:
   - Route fallible boundaries through `FpErrorGuard.run` / `FpErrorGuard.runAsync` and unwrap `DataPortalException` from `exception.cause`.
   - Keep `DataPortalTaskExecution.runOrThrow()` as a thin imperative convenience wrapper over `.run()` — never bypass `DataPortalTask` in core APIs.
4. **Envelope Parsing (`ResponseEnvelope`)**:
   - Support standard JSON (`body.items.item`), direct JSON `List` (`body.items`), XML Parker single-item `Map` normalization, and `<OpenAPI_ServiceResponse>` gateway XML errors even when JSON was requested.
5. **Pure Math vs Domain Adapter**:
   - Keep `LambertConformalConic` (in `shared/`) completely independent from KMA DFS grid parameters (`_KmaGrid` in `entities/`).
6. **Extension Interfaces**:
   - Keep `DataPortalDateTime`, `GeoCoordinateConversion`, `GridCoordinateConversion`, and `UriRedaction` as thin public interfaces delegating to private `abstract final class` implementations.
