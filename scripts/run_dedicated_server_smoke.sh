#!/usr/bin/env bash
set -euo pipefail

SERVER_BIN="${1:?Usage: run_dedicated_server_smoke.sh <server-binary>}"
PORT="${VAMPIRE_SERVER_TEST_PORT:-24817}"
SERVER_LOG="$(mktemp)"
CLIENT1_LOG="$(mktemp)"
CLIENT2_LOG="$(mktemp)"
SERVER_PID=""
CLIENT1_PID=""
CLIENT2_PID=""

cleanup() {
  for pid in "$CLIENT1_PID" "$CLIENT2_PID" "$SERVER_PID"; do
    if [[ -n "$pid" ]] && kill -0 "$pid" 2>/dev/null; then
      kill "$pid" 2>/dev/null || true
      wait "$pid" 2>/dev/null || true
    fi
  done
  rm -f "$SERVER_LOG" "$CLIENT1_LOG" "$CLIENT2_LOG"
}
trap cleanup EXIT

chmod +x "$SERVER_BIN"
echo "Starting exported dedicated server: $SERVER_BIN --headless -- --port=$PORT"
"$SERVER_BIN" --headless -- --port="$PORT" >"$SERVER_LOG" 2>&1 &
SERVER_PID=$!

ready=0
for _ in $(seq 1 60); do
  if grep -q "VAMPIRE_DEDICATED_SERVER_READY" "$SERVER_LOG"; then
    ready=1
    break
  fi
  if ! kill -0 "$SERVER_PID" 2>/dev/null; then
    break
  fi
  sleep 0.25
done

if [[ "$ready" -ne 1 ]]; then
  echo "Dedicated server failed to become ready. Server log:" >&2
  cat "$SERVER_LOG" >&2
  exit 1
fi

echo "Starting two concurrent clients against exported server."
godot --headless --path game --script res://tests/network_smoke_test.gd -- client 127.0.0.1 "$PORT" >"$CLIENT1_LOG" 2>&1 &
CLIENT1_PID=$!
godot --headless --path game --script res://tests/network_smoke_test.gd -- client 127.0.0.1 "$PORT" >"$CLIENT2_LOG" 2>&1 &
CLIENT2_PID=$!

set +e
wait "$CLIENT1_PID"
CLIENT1_STATUS=$?
CLIENT1_PID=""
wait "$CLIENT2_PID"
CLIENT2_STATUS=$?
CLIENT2_PID=""
set -e

echo "===== EXPORTED SERVER LOG ====="
cat "$SERVER_LOG"
echo "===== CLIENT 1 LOG (exit $CLIENT1_STATUS) ====="
cat "$CLIENT1_LOG"
echo "===== CLIENT 2 LOG (exit $CLIENT2_STATUS) ====="
cat "$CLIENT2_LOG"

if [[ "$CLIENT1_STATUS" -ne 0 || "$CLIENT2_STATUS" -ne 0 ]]; then
  echo "One or more clients exited unsuccessfully." >&2
  exit 1
fi

server_pass=0
for _ in $(seq 1 20); do
  if grep -q "NETWORK_SERVER_PASS" "$SERVER_LOG"; then
    server_pass=1
    break
  fi
  if ! kill -0 "$SERVER_PID" 2>/dev/null; then
    break
  fi
  sleep 0.25
done

if [[ "$server_pass" -ne 1 ]]; then
  echo "Exported server did not confirm the two-client authority test within the grace window." >&2
  cat "$SERVER_LOG" >&2
  exit 1
fi
grep -q "NETWORK_CLIENT_PASS" "$CLIENT1_LOG"
grep -q "NETWORK_CLIENT_PASS" "$CLIENT2_LOG"

kill "$SERVER_PID" 2>/dev/null || true
wait "$SERVER_PID" 2>/dev/null || true
SERVER_PID=""

echo "PASS: exported Linux dedicated-server binary accepted two concurrent smoke clients."
