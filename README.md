# Korea Public Data Open API Monorepo

Dart Pub Workspace monorepo for Korean Public Data Portal (`apis.data.go.kr`) Pure Dart 3 packages, organized with Feature-Sliced Design (FSD).

## Packages

| Package | Version | Description | Status |
| :--- | :--- | :--- | :--- |
| [`korea_data_core`](packages/korea_data_core) | `0.1.0` | Shared HTTP abstraction, `serviceKey` normalization, JSON/XML (`xml2json`) parsing, `error_guard` + `fpdart` error handling, compact datetime formatting, and KMA grid conversion. | Phase 1 Complete |
| [`korea_weather_api`](packages/korea_weather_api) | `2.0.0` | Korea Meteorological Administration (KMA) Forecast Open APIs — Short-term (`VilageFcstInfoService_2.0`) & Mid-term (`MidFcstInfoService`). | Phase 1–2 Complete |
| [`airkorea_api`](packages/airkorea_api) | `0.1.0` | Korea Environment Corporation AirKorea Open APIs (`ArpltnInforInqireSvc`, `MsrstnInfoInqireSvc`). | Phase 3 Complete |

## Development

Requires Dart SDK `^3.8.0`:

```bash
dart pub get
dart format --output=none --set-exit-if-changed .
dart analyze
(cd packages/korea_data_core && dart test)
(cd packages/korea_weather_api && dart test)
(cd packages/airkorea_api && dart test)
```

To regenerate `dart_mappable` / `superclass` outputs:

```bash
(cd packages/korea_weather_api && dart run build_runner build)
(cd packages/airkorea_api && dart run build_runner build)
```

## Publishing

Use [`scripts/publish.sh`](scripts/publish.sh) to validate and publish workspace packages in dependency order (`korea_data_core` → `korea_weather_api` → `airkorea_api`):

```bash
# Dry-run all packages (runs format, analyze, test, and pub publish --dry-run)
./scripts/publish.sh

# Dry-run a single package
./scripts/publish.sh --package korea_data_core

# Publish all packages and create per-package git tags
./scripts/publish.sh --publish --tag
```
