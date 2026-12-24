# AGENTS.md — Korea Weather & Public Data Monorepo Rules

This repository is a Pure Dart 3 (`sdk: ^3.8.0`) **Dart Pub Workspace** monorepo for Korean Public Data Portal (`apis.data.go.kr`) Open APIs. Follow every rule in this document when adding, modifying, or reviewing code.

---

## 1. Monorepo Scope & Constraints

- **Workspace packages** (`resolution: workspace`):
  - `packages/korea_data_core`: Shared `apis.data.go.kr` core (HTTP, `ServiceKey`, pagination, JSON/XML envelope parsing, `DataPortalDateTime`, `LambertConformalConic`, `GeoCoordinateConversion`/`GridCoordinateConversion`, `DataPortalException`).
  - `packages/korea_weather_api`: KMA Short-term (`VilageFcstInfoService_2.0`) & Mid-term (`MidFcstInfoService`) Forecast APIs.
  - `packages/airkorea_api`: Korea Environment Corporation AirKorea Open APIs (`ArpltnInforInqireSvc`, `MsrstnInfoInqireSvc`).
- **Pure Dart 3 only**:
  - Do **not** depend on `flutter` or `package:meta`.
  - Do **not** import `dart:io` in `lib/` (keep packages platform-agnostic for Flutter Web/Mobile/Desktop/Server).
  - Never disable TLS/SSL verification (no `HttpOverrides`).

---

## 2. Architecture: Feature-Sliced Design (FSD)

### Layer Direction (Strictly Unidirectional)
```
lib/src/client.dart  (Facade root — no `app/` folder)
       │
       ▼
lib/src/features/    (API feature slices: services, queries, resolvers)
       │
       ▼
lib/src/entities/    (Domain models, value objects, domain helpers)
       │
       ▼
lib/src/shared/      (Generic utilities, HTTP, config, hooks, exceptions)
```
- Lower layers must **never** import from higher layers.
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
- Public entrypoints (`lib/<package>.dart`) must re-export with explicit `show` clauses (never blind `export '...';`).
- **Import ordering** (blank line between groups, alphabetical within each group):
  1. `dart:` core libraries
  2. External community packages
  3. Internal workspace packages (`airkorea_api`, `korea_data_core`, `korea_weather_api`)

---

## 3. Tech Stack & 3-Way Role Separation

Do not mix responsibilities across these libraries:

| Concern | Package | Rule |
| :--- | :--- | :--- |
| **Response Models** | `dart_mappable` | Use `@MappableClass()` / `@MappableEnum()` and `MappingHook` (`FlexibleIntHook`, `KmaDateTimeHook`, etc.). Do **not** use `freezed` or `json_serializable`. |
| **Value Objects** | `equatable` | Extend `Equatable` for non-`@MappableClass()` value objects (`GeoCoordinate`, `GridCoordinate`, `KoreaLocation`, `ResponseHeader`, `PaginationInfo`, `WeatherBaseTime`, projection models, etc.) instead of writing manual `operator ==` / `hashCode`. |
| **API Request DTOs** | `superclass` | Compose request DTOs via `@Superclass(...)` (`Merge`, `Pick`, `Omit`) over shared base request classes. |
| **Boundary Validation** | `zard` | Validate inputs and external payloads at boundaries (`ServiceKey`, pagination, coordinates, area codes, response envelope). |
| **HTTP Transport** | `dio` + `error_guard_dio` | Abstract behind `DataPortalClient`; default implementation is `DioDataPortalClient`. |
| **Error & Async FP** | `error_guard` + `error_guard_fpdart` + `fpdart` | Return `DataPortalTask<R>` (`TaskEither<DataPortalException, R>`) and `Option<T>`. Errors extend `CustomCheckedException<Object?>` with `DataPortalErrorType` / `DataPortalApiErrorCode` enums. |
| **XML/JSON & Strings** | `xml2json` + `string_extensions` | Normalize XML via Parker format before envelope decoding. |

---

## 4. Dart 3.8, Constructors & Functional Style

- **Constructors**:
  - Do **not** annotate classes with `@immutable` (no `package:meta`).
  - Default constructors must be `const` with explicit required parameters.
  - Put default values, normalization, and validation in `factory` constructors (e.g., `DateTime? dateTime` defaults to `DateTime.new()` inside the factory).
- **Null Safety & Exceptions**:
  - **Zero `!`** non-null assertion operators in `lib/` and `test/`.
  - Never catch or swallow Dart `Error` / `UncheckedError` — only handle expected failures through `error_guard` / `DataPortalTask`.
- **Date & Time**:
  - Use local `DateTime` (`DateTime.new()`); do **not** apply manual UTC+9 timezone conversion.
  - Use `DataPortalDateTime` extension (`toDate()`, `toTime()`, `toDateTime()`, `DataPortalDateTime.tryParse(...)`).
- **Extension Interface Pattern**:
  - Implement non-trivial extension logic inside a private `abstract final class` (`_DataPortalDateTime`, `_KmaGrid`, `_UriRedactor`, `_ForecastGrouping`), keeping the public `extension` as a thin interface delegating to it.
- **Modern Dart 3.8 Syntax**:
  - Use Dart 3.8 null-aware map elements (`'key': ?value`, `?key: value`), pattern matching (`switch` expressions, map/record destructuring), and extension methods.
  - Follow `analysis_options.yaml`: `always_declare_return_types`, `prefer_const_constructors`, `prefer_final_locals`, `prefer_single_quotes`, `cancel_subscriptions`, `close_sinks`, `unawaited_futures`.
- **SRP & Clean Code**:
  - Keep pure math/algorithms separate from domain adapters (e.g., `LambertConformalConic` vs `KmaGrid`).
  - Keep query builders, response decoders, envelope parsers, and service facades in distinct single-responsibility units.
  - Replace magic numbers with named constants; eliminate duplicated logic (DRY).

---

## 5. Naming Conventions

Follow **Apple Swift API Design Guidelines**, standard English grammar, and Clean Code:

- **Class vs Method Priority**:
  - Class names take priority over method names and must be clear domain nouns containing the domain keyword.
  - Method names must be short, intuitive role verbs and must **not** repeat words already stated by the class name.
- **No Dart Keywords as Function/Method Names**:
  - Never name a function or method after a Dart keyword or reserved/contextual token (e.g., do **not** use `get`; use `fetch`, `request`, `execute`, or `resolve`).
- **Verb Semantics & Pairs**:
  - `fetch*`: High-level remote API data retrieval (`fetchForecast`, `fetchOutlook`, `fetchLand`).
  - `request`: Low-level HTTP transport call (`DataPortalClient.request`).
  - `from*` / `to*`: Conversions (`toDate`, `toTime`, `toDateTime`, `toGrid`, `toGeo`).
  - `make`: Factory constructing an instance from non-trivial inputs (`DataPortalRawResponse.make`).
  - `tryParse`: Fallible parsing without throwing.
  - Keep symmetric antonym pairs consistent (`encode`/`decode`, `toGrid`/`toGeo`).
- **Non-mutating Operations**:
  - Methods returning a transformed copy use `-ed` or `-ing` forms (`groupedByForecastTime()`, `indexedByCategory()`, `redactingServiceKey()`).
- **Booleans**:
  - Read as grammatical assertions (`isSuccess`, `hasData`); never combine `is` with a base verb (e.g., no `isFetch`).
- **Plurality & Clarity**:
  - Strictly distinguish singular objects from collections (`item` vs `items`, `regionId` vs `regionIds`).
  - Avoid cryptic abbreviations in public APIs (`stationId`, `regionId`, `forecastDate`, `forecastTime`, `baseDateTime`).

---

## 6. Public Data Portal (`apis.data.go.kr`) Rules

- **Spec Fidelity**: Verify endpoint paths, query parameter names, date/time formats, and response fields against official `apis.data.go.kr` documentation before implementing.
- **Secret Hygiene**: Never leak `serviceKey` in logs, URLs, `toString()`, or exception messages — always sanitize with `redactingServiceKey()` (`REDACTED`).
- **AirKorea (`airkorea_api`) Specifics**:
  - Uses `returnType=json|xml` (lowercase via `DataType.name`), not `dataType`.
  - JSON `body.items` is a direct `List` (already supported by `ResponseEnvelope`).

---

## 7. Verification & Git Workflow

Run these checks before committing changes:

```bash
# 1. Code generation (when @MappableClass / @Superclass changes)
(cd packages/korea_weather_api && dart run build_runner build --delete-conflicting-outputs)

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
