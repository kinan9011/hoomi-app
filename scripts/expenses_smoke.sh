#!/usr/bin/env bash
# Smoke test for Hoomi Expenses module backend API.
# Hits each top-level GET endpoint with provided credentials and prints
# PASS/FAIL summary. Set EXPENSES_PASSWORD (and optionally EXPENSES_EMAIL +
# API) via env vars. Exit code = number of failed assertions, capped at 255.

set -uo pipefail

API="${API:-https://hoomi-backend.kinan.me}"
EMAIL="${EXPENSES_EMAIL:-kinan@kinan.online}"
PASSWORD="${EXPENSES_PASSWORD:?set EXPENSES_PASSWORD to the test account password}"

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
  curl -fsS --max-time 10 -X POST "$API/api/v1/users/login" \
    -H "Content-Type: application/json" \
    -d "$(jq -n --arg e "$EMAIL" --arg p "$PASSWORD" '{email:$e,password:$p}')" \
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
  code=$(curl -s --max-time 10 -o /dev/null -w "%{http_code}" \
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

echo "Hoomi Expenses — live smoke against $API"

# Phase-101-shipped endpoints (always assert).
assert_200 "/api/v1/expenses/accounts"
assert_200 "/api/v1/expenses/categories"
assert_200 "/api/v1/expenses/budgets"

# Resolve first account id for parameterized assertions. Validate id shape
# (alphanumeric + dash/underscore only) before interpolating into the URL to
# block routing/traversal surprises from mis-set env vars.
FIRST_ACCOUNT_ID=$(curl -fsS --max-time 10 \
  -H "Authorization: Bearer $JWT" \
  "$API/api/v1/expenses/accounts" | jq -r '.[0].id // empty')
if [[ -n "$FIRST_ACCOUNT_ID" && "$FIRST_ACCOUNT_ID" != "null" ]] \
   && [[ "$FIRST_ACCOUNT_ID" =~ ^[A-Za-z0-9_-]+$ ]]; then
  assert_200 "/api/v1/expenses/accounts/$FIRST_ACCOUNT_ID/balance"
else
  printf "  - /api/v1/expenses/accounts/{id}/balance (no valid account id)\n"
fi

# Gated by phases 102-111 — best-effort, expect 200 when milestone complete.
assert_200 "/api/v1/expenses/transactions?limit=5"
assert_200 "/api/v1/expenses/transactions/calendar"
assert_200 "/api/v1/expenses/transactions/map"
assert_200 "/api/v1/expenses/tags"
assert_200 "/api/v1/expenses/tag-groups"
assert_200 "/api/v1/expenses/templates"
assert_200 "/api/v1/expenses/exchange-rates"
assert_200 "/api/v1/expenses/statistics/categories"
assert_200 "/api/v1/expenses/statistics/monthly"
assert_200 "/api/v1/expenses/statistics/asset-trends"
assert_200 "/api/v1/expenses/statistics/amounts"
assert_200 "/api/v1/expenses/statistics/sankey"
assert_200 "/api/v1/expenses/statistics/heatmap"
assert_200 "/api/v1/expenses/analysis-configs"
assert_200 "/api/v1/expenses/settings/format"
assert_200 "/api/v1/expenses/mcp"

echo "---"
echo "$PASS passed, $FAIL failed"

if (( FAIL > 255 )); then
  exit 255
fi
exit "$FAIL"