# Phase 99: Full test coverage — Plan

**Goal:** Add controller state tests + live smoke script. Currently 168 repo+model+UI tests; controllers have **zero** state coverage.

## Sub-plan 99-01 — Spools controllers (3 controllers)

Tests for:
- `printing_spools_controller.dart` — fetchSpools, filter by archived, low-stock state
- `printing_spool_detail_controller.dart` — load spool, adjust weight, archive, jobs fetch
- `printing_weight_history_controller.dart` — fetch history with pagination

Approach: mock PrintingRepository, assert state transitions + method calls.

## Sub-plan 99-02 — Printers controllers + filament/manufacturer controllers

Tests for:
- `printing_printers_controller.dart` — list, toggle, polling tick (use fake stream)
- `printing_printer_detail_controller.dart` — load, test connection, edit
- `printing_filaments_controller.dart` — list, create, edit, delete
- `printing_manufacturers_controller.dart` — list, create, edit, delete
- `printing_extra_field_defs_controller.dart` — list by entity, create, edit, delete

## Sub-plan 99-03 — Settings/Config/Backup/Analytics controllers

Tests for:
- `printing_settings_controller.dart` — load, update (threshold, months, retention)
- `printing_dashboard_config_controller.dart` — load, save order
- `printing_backup_controller.dart` — export, import preview, import submit
- `printing_analytics_controller.dart` — load summary, consumption, breakdown, time, costs

## Sub-plan 99-04 — Live smoke script + new screen tests

### Live smoke
Create `scripts/printing_smoke.sh`:

```bash
#!/usr/bin/env bash
# Smoke test for Hoomi 3D Printing module backend API.
# Hits each endpoint with provided credentials and prints PASS/FAIL summary.

set -uo pipefail

API="${API:-https://hoomi-backend.kinan.me}"
EMAIL="${PRINTING_EMAIL:-kinan@kinan.online}"
PASSWORD="${PRINTING_PASSWORD:?set PRINTING_PASSWORD}"
PASS=0; FAIL=0
JWT=$(curl -s -X POST "$API/v1/auth/login" -H "Content-Type: application/json" \
  -d "{\"email\":\"$EMAIL\",\"password\":\"$PASSWORD\"}" | jq -r .token)

assert_200() { # path
  local code
  code=$(curl -s -o /dev/null -w "%{http_code}" -H "Authorization: Bearer $JWT" "$API$1")
  if [[ "$code" == "200" ]]; then echo "  ✓ $1"; PASS=$((PASS+1))
  else echo "  ✗ $1 (got $code)"; FAIL=$((FAIL+1)); fi
}
... (one assertion per endpoint in docs/api/README.md) ...

echo "---"; echo "$PASS passed, $FAIL failed"
exit $FAIL
```

Add `scripts/printing_smoke.sh` to git. Document usage in CONTEXT/README.

### New screen widget smoke tests
For each new screen from phase 98 (manufacturers, extra-field-defs), a single test that the screen renders with empty state.

## Verification

After each sub-plan:
- `flutter test test/features/printing/` — all green (target: 200+ tests)
- `flutter analyze` clean
- Live smoke script runs against backend with provided creds (run it once to verify it's wired correctly)

## Atomic commits

- `feat(99-01): spools controllers state tests`
- `feat(99-02): printers + filament + manufacturer + extra-field-defs controller tests`
- `feat(99-03): settings/config/backup/analytics controller tests`
- `chore(99-04): live smoke script + new screen tests`

## Out of scope (phase 100)
- Manual smoke against live APK on device
- Ship gate verification
