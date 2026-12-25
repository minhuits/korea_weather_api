# AGENTS.md — Korea Public Data Monorepo Rules

Workspace-wide rules for this Pure Dart 3 (`sdk: ^3.8.0`) **Dart Pub Workspace** monorepo (`apis.data.go.kr`).
For package-specific API specs and patterns, also follow each package's `AGENTS.md`:

| Package | Package Rules |
| :--- | :--- |
| `packages/korea_data_core` | [`packages/korea_data_core/AGENTS.md`](packages/korea_data_core/AGENTS.md) |
| `packages/korea_weather_api` | [`packages/korea_weather_api/AGENTS.md`](packages/korea_weather_api/AGENTS.md) |
| `packages/airkorea_api` | [`packages/airkorea_api/AGENTS.md`](packages/airkorea_api/AGENTS.md) |

---

## 1. Platform & Dependency Constraints

- **Pure Dart 3 only**: Never depend on `flutter` or `package:meta`, never import `dart:io` in `lib/`, and never bypass TLS/SSL (`HttpOverrides`).
- **pub.dev 160/160 hygiene**:
  - Zero unused direct dependencies; all dependencies must be **WASM-compatible** (no unconditional transitive `dart:io`).
  - `pubspec.yaml` `description` must be pure English ASCII between **60 and 180 characters**.
  - Keep `LICENSE` present in every package under `packages/*`.

---

## 2. Architecture: Feature-Sliced Design (FSD)

```
lib/src/client.dart  (Facade root — no `app/` folder)
       │
       ▼
lib/src/features/    (API feature slices: services, queries, schedules)
       │
       ▼
lib/src/entities/    (Domain models, enums, value objects, helpers)
       │
       ▼
lib/src/shared/      (Generic utilities, base requests, config, hooks, exceptions)
```

- **Strictly unidirectional**: Lower layers never import higher layers; sibling slices under `features/` never import each other (lift shared code to `shared/`).
- **Minimal folders**: No subfolders with ≤ 3 files; 1:1 file-to-class alignment; omit redundant parent prefixes.
- **Barrels & imports**:
  - Internal imports always go through `package:<pkg>/src/index.dart` with explicit `show`.
  - **Zero relative imports** (`./`, `../`) in `lib/` and `test/`.
  - Public entrypoints (`lib/<pkg>.dart`) re-export with alphabetically sorted `show` clauses.
  - Import order (blank line between groups, alphabetical within): `dart:` → external packages → workspace packages.

---

## 3. Tech Stack (4-Way Role Separation)

| Concern | Package | Rule |
| :--- | :--- | :--- |
| **Response Models** | `dart_mappable` | `@MappableClass()` / `@MappableField(key: ...)` / `MappingHook`. No `freezed` or `json_serializable`. |
| **Value Objects** | `equatable` | Extend `Equatable` for non-`@MappableClass()` value objects (`equatable: '>=2.0.7 <4.0.0'`). |
| **Request DTOs** | `superclass` | Compose via `@Superclass(...)` over shared base requests; serialize via `toQuery()`. |
| **Validation** | `luthor` | Boundary validation (WASM-compatible). |
| **Transport & FP Errors** | `dio` + `error_guard*` + `fpdart` | Use `FpErrorGuard` / `DataPortalGateway` / `DataPortalResponseTask<T>`; never swallow Dart `Error`. |

---

## 4. Dart 3.8 Style & Naming

- **Zero `late`**, **Zero `!`** in `lib/` and `test/`. Use unnamed `factory` + private `const _(...)` when derived initialization is needed.
- Use local `DateTime` (no manual UTC+9 offset) and Dart 3.8 null-aware map elements (`'k': ?v`) / pattern matching.
- Implement non-trivial extension logic in a private `abstract final class` and keep the public `extension` as a thin interface (no `X` suffix).
- **Naming** (1. Effective Dart → 2. Apple Swift → Clean Code):
  - Never use Dart keywords as method names (no `get`).
  - JPA verb convention: `findAll*` (collections), `findBy*` / `find<Target>By*` (keyed lookups), `find<Target>` (local lookup), `fetch` (gateway), `request` (client), `from*`/`to*` (conversions), `parse`/`parseOrThrow`/`tryParse` (no return types in names).
  - Dual enum/raw inputs use a single method + private bridge inside `buildQuery` (returning `Left(DataPortalException.validation)` on conflicts).
- **Doc comments (`///`)**: Public APIs only (never on `_` members), third-person verbs, end with a period, no generic type arguments inside `[...]` links.
- **Secret hygiene**: Never expose `serviceKey` in getters, logs, URIs, `toString()`, or exceptions — always redact via `redactingServiceKey()`.

---

## 5. Pre-Release Docs & Verification

Always check documentation **first** before bumping versions, tagging, or publishing:
1. Public `///` doc comments match current signatures and behavior.
2. Root & package `README.md` examples compile, use provided enums/classes, and follow import/formatting rules.
3. `example/*.dart`, `CHANGELOG.md`, `AGENTS.md`, and `skills/korea-weather-api/*` are up to date.

Then run verification from the repo root:

```bash
dart format --output=none --set-exit-if-changed .
dart analyze --fatal-infos
(cd packages/korea_data_core && dart test)
(cd packages/korea_weather_api && dart test)
(cd packages/airkorea_api && dart test)
```

Do **not** push to remote or publish unless explicitly requested by the user.
