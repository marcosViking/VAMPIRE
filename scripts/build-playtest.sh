#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT_BIN="${GODOT_BIN:-godot}"
PLAYTEST_VERSION="${VAMPIRE_PLAYTEST_VERSION:-0.2.0-playtest.1}"
OUTPUT_DIR="${1:-$ROOT_DIR/dist}"

mkdir -p "$OUTPUT_DIR"
OUTPUT_DIR="$(cd "$OUTPUT_DIR" && pwd)"

BINARY_NAME="VAMPIRE-DARK-WORLD-${PLAYTEST_VERSION}-Windows-x86_64.exe"
ZIP_NAME="VAMPIRE-DARK-WORLD-${PLAYTEST_VERSION}-Windows-x86_64.zip"
BINARY_PATH="$OUTPUT_DIR/$BINARY_NAME"

if [[ "$(cat "$ROOT_DIR/game/.godot-version")" != "4.8.0" ]]; then
  echo "Expected project Godot version 4.8.0." >&2
  exit 1
fi

"$GODOT_BIN" --headless --path "$ROOT_DIR/game" --export-debug "Windows Desktop" "$BINARY_PATH"
test -s "$BINARY_PATH"

cp "$ROOT_DIR/docs/playtesting/PLAYTEST-0.2.0.md" "$OUTPUT_DIR/README-PLAYTEST.txt"
cp "$ROOT_DIR/docs/playtesting/THIRD-PARTY-NOTICES.md" "$OUTPUT_DIR/THIRD-PARTY-NOTICES.txt"
cp "$ROOT_DIR/THIRD_PARTY_NOTICES/GODOT_LICENSE.txt" "$OUTPUT_DIR/GODOT_LICENSE.txt"
cp "$ROOT_DIR/THIRD_PARTY_NOTICES/GODOT_COPYRIGHT.txt" "$OUTPUT_DIR/GODOT_COPYRIGHT.txt"

GODOT_VERSION="$("$GODOT_BIN" --version)"
{
  printf 'product=VAMPIRE - DARK WORLD\n'
  printf 'playtest_version=%s\n' "$PLAYTEST_VERSION"
  printf 'godot_version=%s\n' "$GODOT_VERSION"
  printf 'platform=Windows x86_64\n'
  printf 'build_type=debug\n'
  printf 'commit=%s\n' "${GITHUB_SHA:-local}"
  printf 'branch=%s\n' "${GITHUB_REF_NAME:-local}"
  printf 'built_at_utc=%s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  printf 'signed=false\n'
  printf 'hardware_approved=false\n'
  printf 'multiplayer_production=false\n'
} > "$OUTPUT_DIR/BUILD-INFO.txt"

(
  cd "$OUTPUT_DIR"
  sha256sum "$BINARY_NAME" README-PLAYTEST.txt THIRD-PARTY-NOTICES.txt GODOT_LICENSE.txt GODOT_COPYRIGHT.txt BUILD-INFO.txt > SHA256SUMS.txt
  zip -9 "$ZIP_NAME" "$BINARY_NAME" README-PLAYTEST.txt THIRD-PARTY-NOTICES.txt GODOT_LICENSE.txt GODOT_COPYRIGHT.txt BUILD-INFO.txt SHA256SUMS.txt
  test -s "$ZIP_NAME"
)

echo "Playtest package created: $OUTPUT_DIR/$ZIP_NAME"
sha256sum "$OUTPUT_DIR/$ZIP_NAME"
