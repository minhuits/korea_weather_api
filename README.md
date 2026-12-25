# Korea Public Data Open API Monorepo

Dart Pub Workspace monorepo for Korean Public Data Portal (`apis.data.go.kr`) Pure Dart 3 packages, organized with Feature-Sliced Design (FSD).

## Packages

| Package | Version | Description | Status |
| :--- | :--- | :--- | :--- |
| [`korea_data_core`](packages/korea_data_core) | `2.0.0` | Shared HTTP abstraction, `serviceKey` normalization, JSON/XML (`xml2json`) parsing, `error_guard` + `fpdart` error handling, compact datetime formatting, and KMA grid conversion. | Phase 1 Complete |
| [`korea_weather_api`](packages/korea_weather_api) | `4.0.0` | Korea Meteorological Administration (KMA) Forecast Open APIs — Short-term (`VilageFcstInfoService_2.0`) & Mid-term (`MidFcstInfoService`). | Phase 1–2 Complete |
| [`airkorea_api`](packages/airkorea_api) | `3.0.0` | Korea Environment Corporation AirKorea Open APIs (`ArpltnInforInqireSvc`, `MsrstnInfoInqireSvc`). | Phase 3 Complete |

## Agent Skill (Recommended)

AI coding agents (Antigravity, Claude Code, Codex, Cursor, etc.) can install the companion skill [`skills/korea-weather-api`](skills/korea-weather-api) for guided integration, error handling patterns, `.env`/GitHub Actions key setup, and `Dio` caching references:

```bash
npx skills add minhuits/korea_weather_api --skill korea-weather-api
```

Or copy `skills/korea-weather-api/` directly into your workspace `.agents/skills/` directory.

## Development

Requires Dart SDK `^3.8.0`:

```bash
dart pub get
dart format --output=none --set-exit-if-changed .
dart analyze
(cd packages/korea_data_core && dart test)
(cd packages/korea_weather_api && dart test)
(cd packages/airkorea_api && dart test)

# Collect LCOV coverage across all packages (outputs coverage/lcov.info)
./scripts/coverage.sh

# Optional: run live API smoke tests with a real data.go.kr key
DATA_GO_KR_SERVICE_KEY="YOUR_KEY" dart test packages/korea_weather_api/test/live_smoke_test.dart
DATA_GO_KR_SERVICE_KEY="YOUR_KEY" dart test packages/airkorea_api/test/live_smoke_test.dart
```

To regenerate `dart_mappable` / `superclass` outputs:

```bash
(cd packages/korea_weather_api && dart run build_runner build)
(cd packages/airkorea_api && dart run build_runner build)
```

## Publishing

Use [`scripts/publish.sh`](scripts/publish.sh) to validate and publish workspace packages in dependency order (`korea_data_core` → `korea_weather_api` → `airkorea_api`).

### Options

| Option | Default | Description |
| :--- | :--- | :--- |
| `--dry-run` | Enabled | Runs `dart pub publish --dry-run` without publishing, tagging, or pushing. |
| `--publish` | Off | Publishes packages to `pub.dev` (`dart pub publish --force`). Fails fast if the Git working tree has uncommitted changes. |
| `--package <name>` | All packages | Targets a specific workspace package (`korea_data_core`, `korea_weather_api`, `airkorea_api`). Repeatable to select multiple packages. |
| `--tag` | Off | Creates annotated Git tags (`<package>-v<version>`) after publishing. Skips tags that already exist. *(Ignored in `--dry-run`.)* |
| `--push` | Off | Pushes the current branch and annotated tags (`git push origin <branch> --follow-tags`) after publishing. *(Ignored in `--dry-run`.)* |
| `--skip-checks` | Off | Skips pre-flight `dart pub get`, `dart format`, `dart analyze`, and `dart test` checks. |
| `-h`, `--help` | — | Prints CLI usage and exits. |

### Examples

```bash
# Dry-run all packages (runs format, analyze, test, and pub publish --dry-run)
./scripts/publish.sh

# Dry-run specific packages only
./scripts/publish.sh --package korea_data_core --package korea_weather_api

# Dry-run without re-running pre-flight checks
./scripts/publish.sh --skip-checks

# Publish all packages, create per-package git tags, and push to origin
./scripts/publish.sh --publish --tag --push
```
