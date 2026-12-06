#!/usr/bin/env bash
# Smoke test for Hoomi 3D Printing module backend API.
# Hits each top-level GET endpoint with provided credentials and prints
# PASS/FAIL summary. Set PRINTING_PASSWORD (and optionally PRINTING_EMAIL +
# API) via env vars. Exit code = number of failed assertions, capped at 255.

set -uo pipefail

API="${API:-https://hoomi-backend.kinan.me}"
EMAIL="${PRINTING_EMAIL:-kinan@kinan.online}"
PASSWORD="${PRINTING_PASSWORD:?set PRINTING_PASSWORD to the test account password}"

if ! command -v curl >/dev/null 2>&1; then
  echo "curl required" >&2
  exit 2
fi
if ! command -v jq >/dev/null 2>&1; then
  echo "jq required" >&2
  exit 2
fi

PASS=0
FAIL=0

login() {
  curl -fsS -X POST "$API/api/v1/users/login" \
    -H "Content-Type: application/json" \
    -d "{\"email\":\"$EMAIL\",\"password\":\"$PASSWORD\"}" \
    | jq -r .token
}

JWT="$(login)"
if [[ -z "$JWT" || "$JWT" == "null" ]]; then
  echo "login failed for $EMAIL" >&2
  exit 3
fi

assert_200() {
  local path="$1"
  local code
  code=$(curl -s -o /dev/null -w "%{http_code}" \
    -H "Authorization: Bearer $JWT" \
    "$API$path")
  if [[ "$code" == "200" ]]; then
    printf "  ✓ %s\n" "$path"
    PASS=$((PASS + 1))
  else
    printf "  ✗ %s (got %s)\n" "$path" "$code"
    FAIL=$((FAIL + 1))
  fi
}

echo "Hoomi Printing — live smoke against $API"

assert_200 "/api/v1/printing/stats"
assert_200 "/api/v1/printing/analytics/summary"
assert_200 "/api/v1/printing/analytics/breakdown"
assert_200 "/api/v1/printing/analytics/time"
assert_200 "/api/v1/printing/analytics/costs"

assert_200 "/api/v1/printing/spools"
assert_200 "/api/v1/printing/spools/low"

assert_200 "/api/v1/printing/materials"
assert_200 "/api/v1/printing/manufacturers"
assert_200 "/api/v1/printing/printers"
assert_200 "/api/v1/printing/settings"
assert_200 "/api/v1/printing/dashboard-config"
assert_200 "/api/v1/printing/extra-field-defs"

assert_200 "/api/v1/printing/backup/export"

echo "---"
echo "$PASS passed, $FAIL failed"

if (( FAIL > 255 )); then
  exit 255
fi
exit "$FAIL"
