# AGENTS.md — Korea Weather & Public Data Monorepo Rules

This repository is a Pure Dart 3 (`sdk: ^3.8.0`) **Dart Pub Workspace** monorepo for Korean Public Data Portal (`apis.data.go.kr`) Open APIs. Follow every rule in this document when adding, modifying, or reviewing code.

---

## 1. Monorepo Scope & Constraints

- **Workspace packages** (`resolution: workspace`):
  - `packages/korea_data_core`: Shared `apis.data.go.kr` core (`DataPortalClient`, `DioDataPortalClient`, `DataPortalGateway`, `ServiceKey`, `PaginationQuery`, `Payload`, `ResponseEnvelope`, `DataPortalDateTime`, `LambertConformalConic`, `GeoCoordinateConversion`/`GridCoordinateConversion`, `KoreaLocation`, `DataPortalException`).
  - `packages/korea_weather_api`: KMA Short-term (`VilageFcstInfoService_2.0`) & Mid-term (`MidFcstInfoService`) Forecast APIs.
  - `packages/airkorea_api`: Korea Environment Corporation AirKorea Open APIs (`ArpltnInforInqireSvc`, `MsrstnInfoInqireSvc`).
- **Pure Dart 3 only**:
  - Do **not** depend on `flutter` or `package:meta`.
  - Do **not** import `dart:io` in `lib/` (keep packages platform-agnostic for Flutter Web/Mobile/Desktop/Server).
  - Never disable TLS/SSL verification (no `HttpOverrides`).
  - Keep `pubspec.yaml` dependencies minimal (zero unused direct dependencies) and **WASM-compatible** (never depend on packages that transitively import `dart:io` unconditionally).
  - Keep `pubspec.yaml` `description` in pure English ASCII between 60 and 180 characters for `pub.dev` Pana scoring.

---

## 2. Architecture: Feature-Sliced Design (FSD)

### Layer Direction (Strictly Unidirectional)
```
lib/src/client.dart  (Facade root — no `app/` folder)
       │
       ▼
lib/src/features/    (API feature slices: services, queries, schedules)
       │
       ▼
lib/src/entities/    (Domain models, value objects, domain helpers)
       │
       ▼
lib/src/shared/      (Generic utilities, base requests, config, hooks, exceptions)
```
- Lower layers must **never** import from higher layers.
- **No cross-slice imports**: Sibling folders under `features/` must **never** import from one another; lift shared base requests or validation helpers to `shared/`.
- Do **not** create an `app/` folder; place package-wide configuration/utilities in `shared/` and the client facade at `lib/src/client.dart`.

### Folder & File Minimalism
- **No small subfolders**: Do not create a subfolder when it would contain **3 or fewer files**.
- **No single-slice wrapper folders**: If an API/domain has a single feature and is not expected to expand, keep files flat without extra nesting.
- **Shorten redundant prefixes**: Omit prefixes already implied by the parent folder or package (e.g., `short_term_forecast/schedule.dart`, not `short_term_forecast/short_term_schedule.dart`).
- **1:1 file-to-class alignment**: Align each file's name with its primary exported class or extension.

### Barrels & Imports
- Every package has an internal barrel at `lib/src/index.dart` (plus layer barrels `shared.dart`, `entities.dart`, etc.).
- **All internal imports** must go through the package's `src/index.dart` barrel with explicit `show`:
  ```dart
  import 'package:korea_weather_api/src/index.dart' show ShortTermQuery;
  ```
- **Zero relative imports** (`./`, `../`) anywhere in `lib/` or `test/`.
- Public entrypoints (`lib/<package>.dart`) must re-export with explicit `show` clauses (alphabetically sorted, never blind `export '...';`).
- **Import ordering** (blank line between groups, alphabetical within each group):
  1. `dart:` core libraries
  2. External community packages
  3. Internal workspace packages (`airkorea_api`, `korea_data_core`, `korea_weather_api`)

---

## 3. Tech Stack & 4-Way Role Separation

Do not mix responsibilities across these libraries:

| Concern | Package | Rule |
| :--- | :--- | :--- |
| **Response Models** | `dart_mappable` | Use `@MappableClass()` / `@MappableEnum()`, `@MappableField(key: ...)` for clean Dart domain field names, and `MappingHook` (`FlexibleIntHook`, `KmaDateTimeHook`, `AirKoreaNullable*Hook`). Do **not** use `freezed` or `json_serializable`. |
| **Value Objects** | `equatable` | Extend `Equatable` for non-`@MappableClass()` value objects (`GeoCoordinate`, `GridCoordinate`, `KoreaLocation`, `ResponseHeader`, `PaginationInfo`, `WeatherBaseTime`, projection models, etc.) instead of writing manual `operator ==` / `hashCode`. |
| **API Request DTOs** | `superclass` | Compose request DTOs via `@Superclass(...)` (`Merge`, `Pick`, `Omit`) over shared base request classes (`shared/request.dart`), serializing with `toQuery()`. |
| **Boundary Validation** | Pure Dart + `error_guard` | Validate inputs and external payloads at boundaries (`ServiceKey`, pagination, coordinates, area codes, response envelope) using pure Dart checks without `dart:io`-dependent schema libraries. |
| **Transport** | `dio` + `error_guard_dio` | Abstract behind `DataPortalClient`; default implementation is `DioDataPortalClient` (omit `sendTimeout` on body-less `GET` requests). |
| **Error & Async FP** | `error_guard` + `error_guard_fpdart` + `fpdart` | Use `FpErrorGuard.run`, `FpErrorGuard.runAsync`, `toCustomEitherIf`, `toCustomTaskEitherIf`, and `toLeft` instead of raw `try/catch` or `Either.tryCatch`. Return `DataPortalResponseTask<T>` (`DataPortalTask<DataPortalResponse<T>>`) and `Option<T>`. Errors extend `CustomCheckedException<Object?>` with `DataPortalErrorType` / `DataPortalApiErrorCode` enums. |
| **XML/JSON & Strings** | `xml2json` + `string_extensions` | Normalize XML via Parker format before envelope decoding. |

---

## 4. Dart 3.8, Constructors & Functional Style

- **Constructors**:
  - Do **not** annotate classes with `@immutable` (no `package:meta`).
  - **Zero `late`**: Avoid `late` fields — when initialization requires derived values or shared dependencies, compute them in a `factory` constructor and delegate to a private `const _(...)` constructor.
  - Default constructors must be `const` with explicit required parameters.
  - Put default values, normalization, and validation in `factory` constructors (e.g., `DateTime? dateTime` defaults to `DateTime.now()` inside the factory).
- **Null Safety & Exceptions**:
  - **Zero `!`** non-null assertion operators in `lib/` and `test/`.
  - Never catch or swallow Dart `Error` / `UncheckedError` — always route fallible boundaries through `FpErrorGuard` / `DataPortalTask`.
- **Date & Time**:
  - Use local `DateTime` (`DateTime.new`); do **not** apply manual UTC+9 timezone conversion.
  - Use `DataPortalDateTime` extension (`toDate()`, `toTime()`, `toDateTime()`, `DataPortalDateTime.tryParse(...)`).
- **Extension Interface Pattern**:
  - Implement non-trivial extension logic inside a private `abstract final class` (`_DataPortalDateTime`, `_KmaGrid`, `_UriRedactor`, `_ForecastGrouping`), keeping the public `extension` as a thin interface delegating to it.
- **Modern Dart 3.8 Syntax**:
  - Use Dart 3.8 null-aware map elements (`'key': ?value`, `?key: value`), pattern matching (`switch` expressions, `if (x case final v?)`, map/record destructuring), and extension methods.
  - Follow `analysis_options.yaml`: `always_declare_return_types`, `prefer_const_constructors`, `prefer_final_locals`, `prefer_single_quotes`, `cancel_subscriptions`, `close_sinks`, `unawaited_futures`.
- **SRP & Clean Code**:
  - Keep pure math/algorithms separate from domain adapters (`LambertConformalConic` vs `_KmaGrid`).
  - Keep query builders, response decoders, envelope parsers, and service facades in distinct single-responsibility units.
  - Replace magic numbers with named constants; eliminate duplicated logic (DRY).

---

## 5. Naming & Documentation Conventions

Priority order: **1. Effective Dart** → **2. Apple Swift API Design Guidelines** → Clean Code.

- **Class vs Method Priority**:
  - Class names take priority over method names and must be clear domain nouns containing the domain keyword.
  - Method names must be short, intuitive role verbs and must **not** repeat words already stated by the class name.
  - Name extensions by role without an `X` suffix (`DataPortalDateTime`, `GeoCoordinateConversion`, `UriRedaction`, `ShortTermForecastGrouping`).
- **No Dart Keywords as Function/Method Names**:
  - Never name a function or method after a Dart keyword or reserved/contextual token (e.g., do **not** use `get`; use `fetch`, `find`, `request`, or `execute`).
- **Verb Semantics & Pairs (JPA `findAll` / `findBy` / `find`)**:
  - `findAll` / `findAll*`: Collection/list queries with optional or spatial filters (`station.findAll`, `station.findAllNearby`, `airPollution.findAllForecasts`).
  - `findBy*` / `find<Target>By*`: Key-based conditional lookup across all services (`shortTerm.findForecastByLocation`, `midTerm.findOutlookByStation`, `midTerm.findLandByRegion`, `airPollution.findByStation`, `airPollution.findBySido`, `station.findTmCoordinateByUmd`).
  - `find<Target>`: Pure local schedule/value lookup (`ShortTermSchedule.findForecast`, `MidTermSchedule.find`).
  - `fetch`: Core gateway transport dispatch (`DataPortalGateway.fetch`).
  - `request`: Low-level client transport call (`DataPortalClient.request`).
  - `from*` / `to*`: Symmetric conversions (`fromLatLng`/`fromGrid`, `toDate`/`toTime`/`toDateTime`, `toGrid`/`toGeo`, `toQuery`).
  - `parse` / `parseOrThrow` / `tryParse`: Never embed return types like `Either` in method names (`ResponseEnvelope.parse`, `ResponseEnvelope.parseOrThrow`, `DataPortalDateTime.tryParse`).
  - `make`: Factory constructing an instance from non-trivial inputs (`DataPortalRawResponse.make`).
- **Non-mutating Operations**:
  - Methods returning a transformed copy use `-ed` or `-ing` forms (`groupedByForecastTime()`, `indexedByCategory()`, `redactingServiceKey()`).
- **Booleans**:
  - Read as grammatical assertions (`isSuccess`, `hasMore`); never combine `is` with a base verb (e.g., no `isFetch`).
- **Plurality & Clarity**:
  - Strictly distinguish singular objects from collections (`item` vs `items`, `regionId` vs `regionIds`).
  - Avoid cryptic abbreviations in public APIs (`stationId`, `regionId`, `resultMessage`, `value`, `summary`, `client`).
- **Effective Dart Doc Comments (`///`)**:
  - Document public APIs only — do **not** put `///` on private classes or `_` members.
  - Use third-person verbs for methods (`Fetches ...`, `Finds ...`), noun phrases for properties, `"Whether ..."` for booleans, and end sentences with a period.
  - Never put generic type arguments inside `[...]` links (write `[DataPortalResponse]`, not `[DataPortalResponse<T>]`), and use `[ClassName.new]` for unnamed constructors.

---

## 6. Public Data Portal (`apis.data.go.kr`) Rules

- **Spec Fidelity**: Verify endpoint paths, query parameter names, date/time formats, and response fields against official `apis.data.go.kr` documentation before implementing.
- **Secret Hygiene**: Never expose `serviceKey` via public getters, logs, URLs, `toString()`, or exception messages — always sanitize with `redactingServiceKey()` (`REDACTED`).
- **AirKorea (`airkorea_api`) Specifics**:
  - Uses `returnType=json|xml` (lowercase via `DataType.name`), not `dataType`.
  - JSON `body.items` is a direct `List` (supported by `ResponseEnvelope`).
  - Missing numeric values arrive as `"-"` or `""` (coerced to `null` via `AirKoreaNullable*Hook`).

---

## 7. Verification & Git Workflow

Run these checks before committing changes:

```bash
# 1. Code generation (when @MappableClass / @Superclass changes)
(cd packages/korea_weather_api && dart run build_runner build)
(cd packages/airkorea_api && dart run build_runner build)

# 2. Formatting & static analysis (from repo root)
dart format --output=none --set-exit-if-changed .
dart analyze

# 3. Tests per package
(cd packages/korea_data_core && dart test)
(cd packages/korea_weather_api && dart test)
(cd packages/airkorea_api && dart test)
```

- Keep `LICENSE` present in every publishable package under `packages/*`.
- Do **not** push to remote or open PRs unless explicitly asked by the user.
