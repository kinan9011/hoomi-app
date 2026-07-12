#!/bin/bash
# Phase 127 SC5: Live-backend integration smoke script.
# Run against staging before milestone ship.
#
# This script exercises the critical user journey end-to-end against a
# live backend:
#   1. POST /users/login with valid credentials
#   2. GET /users/self
#   3. GET /items?page=1&pageSize=20
#   4. POST /items (create)
#   5. PUT /items/{id} (update)
#   6. DELETE /items/{id}
#   7. GET /search?q=<query>
#   8. POST /users/logout
#
# Prints a pass/fail summary at the end.
#
# Usage:
#   export HOOMI_STAGING_URL=https://staging.hoomi.app
#   export HOOMI_TEST_EMAIL=ci@example.com
#   export HOOMI_TEST_PASSWORD=...
#   ./tool/ci/integration_smoke.sh
#
# Exit codes:
#   0 — all steps passed
#   1 — one or more steps failed
#   2 — required env vars missing

set -euo pipefail

# ── Config ─────────────────────────────────────────────────────────────
: "${HOOMI_STAGING_URL:?Set HOOMI_STAGING_URL (e.g. https://staging.hoomi.app)}"
: "${HOOMI_TEST_EMAIL:?Set HOOMI_TEST_EMAIL}"
: "${HOOMI_TEST_PASSWORD:?Set HOOMI_TEST_PASSWORD}"

BASE="$HOOMI_STAGING_URL/api/v1"
COOKIE_JAR=$(mktemp)
trap "rm -f $COOKIE_JAR" EXIT

PASS=0
FAIL=0
FAILED_STEPS=()

step() {
  local name="$1"
  shift
  if "$@" >/dev/null 2>&1; then
    echo "[PASS] $name"
    PASS=$((PASS+1))
  else
    echo "[FAIL] $name"
    FAIL=$((FAIL+1))
    FAILED_STEPS+=("$name")
  fi
}

# ── 1. Login ───────────────────────────────────────────────────────────
LOGIN_RESP=$(curl -fsS -c "$COOKIE_JAR" -X POST "$BASE/users/login" \
  -H "Content-Type: application/json" \
  -d "{\"email\":\"$HOOMI_TEST_EMAIL\",\"password\":\"$HOOMI_TEST_PASSWORD\"}")
TOKEN=$(echo "$LOGIN_RESP" | python3 -c "import sys,json; print(json.load(sys.stdin).get('accessToken',''))" 2>/dev/null || echo "")
step "login" test -n "$TOKEN"

AUTH=(-H "Authorization: Bearer $TOKEN")

# ── 2. /users/self ─────────────────────────────────────────────────────
step "users/self" curl -fsS "${AUTH[@]}" "$BASE/users/self"

# ── 3. List items ──────────────────────────────────────────────────────
step "items list" curl -fsS "${AUTH[@]}" "$BASE/items?page=1&pageSize=20"

# ── 4. Create item ─────────────────────────────────────────────────────
CREATE_RESP=$(curl -fsS "${AUTH[@]}" -X POST "$BASE/items" \
  -H "Content-Type: application/json" \
  -d '{"name":"smoke-test-item","quantity":1}')
ITEM_ID=$(echo "$CREATE_RESP" | python3 -c "import sys,json; print(json.load(sys.stdin).get('id',''))" 2>/dev/null || echo "")
step "items create" test -n "$ITEM_ID"

# ── 5. Update item ─────────────────────────────────────────────────────
step "items update" curl -fsS "${AUTH[@]}" -X PUT "$BASE/items/$ITEM_ID" \
  -H "Content-Type: application/json" \
  -d '{"name":"smoke-test-item-updated"}'

# ── 6. Search ──────────────────────────────────────────────────────────
step "search" curl -fsS "${AUTH[@]}" "$BASE/search?q=smoke"

# ── 7. Delete item ─────────────────────────────────────────────────────
step "items delete" curl -fsS "${AUTH[@]}" -X DELETE "$BASE/items/$ITEM_ID"

# ── 8. Logout ──────────────────────────────────────────────────────────
step "logout" curl -fsS "${AUTH[@]}" -X POST "$BASE/users/logout"

# ── Summary ───────────────────────────────────────────────────────────
echo ""
echo "=========================================="
echo "  Smoke results: $PASS passed, $FAIL failed"
echo "=========================================="

if [ $FAIL -gt 0 ]; then
  echo "Failed steps:"
  for s in "${FAILED_STEPS[@]}"; do
    echo "  - $s"
  done
  exit 1
fi

exit 0