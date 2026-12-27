#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_COMMIT="$(git -C "$ROOT_DIR" rev-parse HEAD)"
BUILD_SOURCE_COMMIT="${VAMPIRE_BUILD_SOURCE_COMMIT:-$BUILD_COMMIT}"
BUILD_TREE="$(git -C "$ROOT_DIR" rev-parse 'HEAD^{tree}')"
BUILD_BRANCH="${VAMPIRE_BUILD_BRANCH:-${GITHUB_REF_NAME:-$(git -C "$ROOT_DIR" branch --show-current)}}"
GODOT_BIN="${GODOT_BIN:-godot}"
PLAYTEST_VERSION="${VAMPIRE_PLAYTEST_VERSION:-0.3.0-visual-alpha.1}"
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

cp "$ROOT_DIR/docs/playtesting/PLAYTEST-0.3.0.md" "$OUTPUT_DIR/README-PLAYTEST.txt"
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
  printf 'commit=%s\n' "$BUILD_COMMIT"
  printf 'source_commit=%s\n' "$BUILD_SOURCE_COMMIT"
  printf 'tree=%s\n' "$BUILD_TREE"
  printf 'branch=%s\n' "${BUILD_BRANCH:-detached}"
  printf 'built_at_utc=%s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  printf 'signed=false\n'
  printf 'hardware_approved=false\n'
  printf 'multiplayer_production=false\n'
} > "$OUTPUT_DIR/BUILD-INFO.txt"
cat "$OUTPUT_DIR/BUILD-INFO.txt"

(
  cd "$OUTPUT_DIR"
  sha256sum "$BINARY_NAME" README-PLAYTEST.txt THIRD-PARTY-NOTICES.txt GODOT_LICENSE.txt GODOT_COPYRIGHT.txt BUILD-INFO.txt > SHA256SUMS.txt
  sha256sum -c SHA256SUMS.txt
  rm -f "$ZIP_NAME"
  zip -9 "$ZIP_NAME" "$BINARY_NAME" README-PLAYTEST.txt THIRD-PARTY-NOTICES.txt GODOT_LICENSE.txt GODOT_COPYRIGHT.txt BUILD-INFO.txt SHA256SUMS.txt
  test -s "$ZIP_NAME"
)

SERVER_DIR="$OUTPUT_DIR/dedicated-server"
rm -rf "$SERVER_DIR"
mkdir -p "$SERVER_DIR"
SERVER_BINARY_NAME="VAMPIRE-DARK-WORLD-${PLAYTEST_VERSION}-Dedicated-Server-Linux.x86_64"
SERVER_BINARY="$SERVER_DIR/$SERVER_BINARY_NAME"
SERVER_ZIP_NAME="VAMPIRE-DARK-WORLD-${PLAYTEST_VERSION}-Dedicated-Server-Linux-x86_64.zip"

echo "Exporting Linux dedicated server to: $SERVER_BINARY"
set +e
"$GODOT_BIN" --headless --path "$ROOT_DIR/game" --export-debug "Linux Dedicated Server" "$SERVER_BINARY"
SERVER_EXPORT_STATUS=$?
set -e
echo "Linux export exit code: $SERVER_EXPORT_STATUS"
if [[ -e "$SERVER_BINARY" ]]; then
  ls -lh "$SERVER_BINARY"
  file "$SERVER_BINARY"
else
  echo "Linux server executable was not created at the requested export path." >&2
fi
if [[ "$SERVER_EXPORT_STATUS" -ne 0 ]]; then
  exit "$SERVER_EXPORT_STATUS"
fi
if [[ ! -s "$SERVER_BINARY" ]]; then
  echo "Linux dedicated server export is missing or empty." >&2
  exit 1
fi
chmod +x "$SERVER_BINARY"

# Verifica o executável Linux exportado, não apenas o harness executado pelo editor.
bash "$ROOT_DIR/scripts/run_dedicated_server_smoke.sh" "$SERVER_BINARY"

cp "$ROOT_DIR/docs/playtesting/PLAYTEST-0.3.0.md" "$SERVER_DIR/README-PLAYTEST.txt"
cp "$ROOT_DIR/docs/playtesting/THIRD-PARTY-NOTICES.md" "$SERVER_DIR/THIRD-PARTY-NOTICES.txt"
cp "$ROOT_DIR/THIRD_PARTY_NOTICES/GODOT_LICENSE.txt" "$SERVER_DIR/GODOT_LICENSE.txt"
cp "$ROOT_DIR/THIRD_PARTY_NOTICES/GODOT_COPYRIGHT.txt" "$SERVER_DIR/GODOT_COPYRIGHT.txt"
{
  printf 'product=VAMPIRE - DARK WORLD\n'
  printf 'playtest_version=%s\n' "$PLAYTEST_VERSION"
  printf 'godot_version=%s\n' "$GODOT_VERSION"
  printf 'platform=Linux x86_64\n'
  printf 'build_type=dedicated-server-smoke\n'
  printf 'commit=%s\n' "$BUILD_COMMIT"
  printf 'source_commit=%s\n' "$BUILD_SOURCE_COMMIT"
  printf 'tree=%s\n' "$BUILD_TREE"
  printf 'built_at_utc=%s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  printf 'purpose=ENet transport and two-client authority smoke only\n'
  printf 'production_multiplayer=false\n'
} > "$SERVER_DIR/BUILD-INFO.txt"
cat "$SERVER_DIR/BUILD-INFO.txt"

(
  cd "$SERVER_DIR"
  sha256sum "$SERVER_BINARY_NAME" README-PLAYTEST.txt THIRD-PARTY-NOTICES.txt GODOT_LICENSE.txt GODOT_COPYRIGHT.txt BUILD-INFO.txt > SHA256SUMS.txt
  sha256sum -c SHA256SUMS.txt
  rm -f "$SERVER_ZIP_NAME"
  zip -9 "$SERVER_ZIP_NAME" "$SERVER_BINARY_NAME" README-PLAYTEST.txt THIRD-PARTY-NOTICES.txt GODOT_LICENSE.txt GODOT_COPYRIGHT.txt BUILD-INFO.txt SHA256SUMS.txt
  test -s "$SERVER_ZIP_NAME"
)

echo "Windows playtest package created: $OUTPUT_DIR/$ZIP_NAME"
sha256sum "$OUTPUT_DIR/$ZIP_NAME"
echo "Linux dedicated-server smoke package created: $SERVER_DIR/$SERVER_ZIP_NAME"
sha256sum "$SERVER_DIR/$SERVER_ZIP_NAME"
