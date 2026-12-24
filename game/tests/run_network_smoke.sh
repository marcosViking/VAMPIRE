#!/usr/bin/env bash
set -euo pipefail

PORT="${VAMPIRE_TEST_PORT:-24816}"
SERVER_LOG="$(mktemp)"
CLIENT_LOG="$(mktemp)"
SERVER_PID=""

cleanup() {
  if [[ -n "$SERVER_PID" ]] && kill -0 "$SERVER_PID" 2>/dev/null; then
    kill "$SERVER_PID" 2>/dev/null || true
    wait "$SERVER_PID" 2>/dev/null || true
  fi
  rm -f "$SERVER_LOG" "$CLIENT_LOG"
}
trap cleanup EXIT

godot --headless --path game --script res://tests/network_smoke_test.gd -- server "$PORT" >"$SERVER_LOG" 2>&1 &
SERVER_PID=$!

ready=0
for _ in $(seq 1 40); do
  if grep -q "NETWORK_SERVER_READY" "$SERVER_LOG"; then
    ready=1
    break
  fi
  if ! kill -0 "$SERVER_PID" 2>/dev/null; then
    cat "$SERVER_LOG"
    echo "Dedicated server exited before becoming ready." >&2
    exit 1
  fi
  sleep 0.25
done

if [[ "$ready" -ne 1 ]]; then
  cat "$SERVER_LOG"
  echo "Dedicated server did not become ready." >&2
  exit 1
fi

godot --headless --path game --script res://tests/network_smoke_test.gd -- client 127.0.0.1 "$PORT" >"$CLIENT_LOG" 2>&1
wait "$SERVER_PID"
SERVER_PID=""

cat "$SERVER_LOG"
cat "$CLIENT_LOG"

grep -q "NETWORK_SERVER_PASS" "$SERVER_LOG"
grep -q "NETWORK_CLIENT_PASS" "$CLIENT_LOG"
