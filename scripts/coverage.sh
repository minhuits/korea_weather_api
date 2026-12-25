#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PACKAGES=(
  "korea_data_core"
  "korea_weather_api"
  "airkorea_api"
)

MIN_COVERAGE=""

usage() {
  cat <<'EOF'
Usage: scripts/coverage.sh [--min <percent>]

Collects line coverage across all workspace packages, excludes generated files
(*.mapper.dart, *.superclass.dart), writes a combined LCOV report to
coverage/lcov.info, and prints a per-package summary table.

Options:
  --min <percent>   Fail if total line coverage is below <percent> (e.g. 75)
  -h, --help        Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --min)
      [[ $# -ge 2 ]] || { echo "Error: --min requires a percentage." >&2; exit 1; }
      MIN_COVERAGE="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: Unknown argument: $1" >&2
      exit 1
      ;;
  esac
done

cd "$ROOT_DIR"
rm -rf "$ROOT_DIR/coverage"
mkdir -p "$ROOT_DIR/coverage"

COMBINED_LCOV="$ROOT_DIR/coverage/lcov.info"
: > "$COMBINED_LCOV"

for pkg in "${PACKAGES[@]}"; do
  pkg_dir="$ROOT_DIR/packages/$pkg"
  raw_dir="$ROOT_DIR/coverage/$pkg"
  raw_lcov="$ROOT_DIR/coverage/${pkg}.raw.info"
  filtered_lcov="$ROOT_DIR/coverage/${pkg}.info"

  echo "Collecting coverage for $pkg..."
  (cd "$pkg_dir" && dart test --coverage="$raw_dir")

  dart run coverage:format_coverage \
    --lcov \
    --in="$raw_dir" \
    --out="$raw_lcov" \
    --packages="$ROOT_DIR/.dart_tool/package_config.json" \
    --report-on="$pkg_dir/lib" \
    --check-ignore

  # Filter out generated dart_mappable & superclass files
  awk '
    /^SF:/ {
      skip = ($0 ~ /\.mapper\.dart$/ || $0 ~ /\.superclass\.dart$/)
    }
    !skip { print }
  ' "$raw_lcov" > "$filtered_lcov"

  cat "$filtered_lcov" >> "$COMBINED_LCOV"
done

python3 - "$ROOT_DIR/coverage" "$MIN_COVERAGE" <<'PY'
import pathlib
import sys

cov_dir = pathlib.Path(sys.argv[1])
min_cov = float(sys.argv[2]) if sys.argv[2] else None
packages = ["korea_data_core", "korea_weather_api", "airkorea_api"]

def summarize(lcov_path: pathlib.Path):
    lf = lh = 0
    for line in lcov_path.read_text().splitlines():
        if line.startswith("LF:"):
            lf += int(line[3:])
        elif line.startswith("LH:"):
            lh += int(line[3:])
    pct = (lh / lf * 100.0) if lf else 0.0
    return lh, lf, pct

lines = [
    "",
    "| Package | Covered Lines | Total Lines | Coverage |",
    "| :--- | ---: | ---: | ---: |",
]
total_lh = total_lf = 0
for pkg in packages:
    lh, lf, pct = summarize(cov_dir / f"{pkg}.info")
    total_lh += lh
    total_lf += lf
    lines.append(f"| `{pkg}` | {lh} | {lf} | {pct:.1f}% |")

total_pct = (total_lh / total_lf * 100.0) if total_lf else 0.0
lines.append(f"| **Total** | **{total_lh}** | **{total_lf}** | **{total_pct:.1f}%** |")

summary = "\n".join(lines)
print(summary)
(cov_dir / "summary.md").write_text(summary + "\n")

if min_cov is not None and total_pct < min_cov:
    print(f"\nError: Total coverage {total_pct:.1f}% is below minimum {min_cov:.1f}%.", file=sys.stderr)
    sys.exit(1)
PY

echo ""
echo "LCOV report written to: coverage/lcov.info"
