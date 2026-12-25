#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ALL_PACKAGES=(
  "korea_data_core"
  "korea_weather_api"
  "airkorea_api"
)

MODE="dry-run"
CREATE_TAGS=false
PUSH_REMOTE=false
SKIP_CHECKS=false
TARGET_PACKAGES=()

usage() {
  cat <<'EOF'
Usage: scripts/publish.sh [options]

Publishes packages in the Korea Public Data Dart Pub Workspace in dependency order:
  1. korea_data_core
  2. korea_weather_api
  3. airkorea_api

Options:
  --dry-run             Run `dart pub publish --dry-run` (default)
  --publish             Actually publish packages to pub.dev
  --package <name>      Target a specific package (repeatable)
  --tag                 Create annotated git tags (<pkg>-v<version>) after publish
  --push                Push current branch and tags (`git push origin <branch> --follow-tags`) after publish
  --skip-checks         Skip format, analyze, and test pre-flight checks
  -h, --help            Show this help message

Examples:
  scripts/publish.sh
  scripts/publish.sh --package korea_data_core
  scripts/publish.sh --publish --tag --push
EOF
}

log() {
  printf '\n[%s] %s\n' "$(date '+%H:%M:%S')" "$1"
}

die() {
  printf 'Error: %s\n' "$1" >&2
  exit 1
}

read_version() {
  local pubspec="$1"
  awk '/^version:[[:space:]]*/ { print $2; exit }' "$pubspec"
}

validate_package_name() {
  local candidate="$1"
  for pkg in "${ALL_PACKAGES[@]}"; do
    if [[ "$pkg" == "$candidate" ]]; then
      return 0
    fi
  done
  die "Unknown package '$candidate'. Valid packages: ${ALL_PACKAGES[*]}"
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run)
      MODE="dry-run"
      shift
      ;;
    --publish)
      MODE="publish"
      shift
      ;;
    --package)
      [[ $# -ge 2 ]] || die "--package requires a package name."
      validate_package_name "$2"
      TARGET_PACKAGES+=("$2")
      shift 2
      ;;
    --tag)
      CREATE_TAGS=true
      shift
      ;;
    --push)
      PUSH_REMOTE=true
      shift
      ;;
    --skip-checks)
      SKIP_CHECKS=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      die "Unknown argument: $1 (use --help for usage)"
      ;;
  esac
done

if [[ ${#TARGET_PACKAGES[@]} -eq 0 ]]; then
  TARGET_PACKAGES=("${ALL_PACKAGES[@]}")
fi

cd "$ROOT_DIR"

if [[ "$MODE" == "publish" ]]; then
  if [[ -n "$(git status --porcelain)" ]]; then
    die "Git working tree is dirty. Commit or stash changes before publishing."
  fi
fi

if [[ "$SKIP_CHECKS" == false ]]; then
  log "Running workspace pre-flight checks"
  dart pub get
  dart format --output=none --set-exit-if-changed .
  dart analyze

  for pkg in "${TARGET_PACKAGES[@]}"; do
    log "Testing $pkg"
    (cd "$ROOT_DIR/packages/$pkg" && dart test)
  done
fi

for pkg in "${TARGET_PACKAGES[@]}"; do
  pkg_dir="$ROOT_DIR/packages/$pkg"
  version="$(read_version "$pkg_dir/pubspec.yaml")"
  [[ -n "$version" ]] || die "Could not read version from $pkg_dir/pubspec.yaml"

  if [[ "$MODE" == "dry-run" ]]; then
    log "Dry-run publish: $pkg ($version)"
    (cd "$pkg_dir" && dart pub publish --dry-run)
  else
    log "Publishing $pkg ($version) to pub.dev"
    set +e
    publish_output="$(cd "$pkg_dir" && dart pub publish --force 2>&1)"
    publish_status=$?
    set -e
    printf '%s\n' "$publish_output"

    if [[ $publish_status -ne 0 ]]; then
      if [[ "$publish_output" == *"already exists"* ]]; then
        log "$pkg ($version) already exists on pub.dev; skipping."
      else
        die "Failed to publish $pkg ($version) (exit code $publish_status)."
      fi
    fi

    if [[ "$CREATE_TAGS" == true ]]; then
      tag_name="${pkg}-v${version}"
      if git rev-parse "$tag_name" >/dev/null 2>&1; then
        log "Tag $tag_name already exists; skipping."
      else
        git tag -a "$tag_name" -m "Release $pkg $version"
        log "Created tag $tag_name"
      fi
    fi
  fi
done

if [[ "$MODE" == "publish" && "$PUSH_REMOTE" == true ]]; then
  branch="$(git rev-parse --abbrev-ref HEAD)"
  log "Pushing $branch and tags to origin"
  git push origin "$branch" --follow-tags
fi

log "Completed ($MODE) for: ${TARGET_PACKAGES[*]}"
