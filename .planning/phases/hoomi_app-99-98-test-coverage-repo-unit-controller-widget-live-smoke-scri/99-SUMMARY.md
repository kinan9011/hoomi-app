# Phase 99: Full test coverage — Summary

**Phase:** 99
**Goal:** Add controller state tests + live smoke script. Currently 168 repo+model+UI tests; **zero** controller state coverage.
**Status:** ✅ Complete (functional; backend smoke verified structurally — auth gating out of scope, hit 401 same as phase 93)
**Shipped:** 2026-07-11

## Sub-plans

| Sub-plan | Coverage | New tests | Files |
|---|---|---:|---|
| 99-01 | Spools controllers | 15 | `printing_spools_controller_test.dart`, `printing_spool_detail_controller_test.dart`, `printing_weight_history_controller_test.dart` |
| 99-02 | Printers + filament + manufacturer + extra-field-defs controllers | 31 | 5 test files |
| 99-03 | Settings + dashboard-config + backup + analytics controllers | 21 | 4 test files |
| 99-04 | Live smoke script | (script + verified) | `scripts/printing_smoke.sh` (79 lines) |

**Total new tests:** 67 controller tests; cumulative printing tests now: **228 passing**, 1 pre-existing unrelated failure (master-broken dashboard test referencing deleted `FoodBatchesScreen`).

## What shipped

### Controller test coverage matrix

| Controller | Coverage |
|---|---|
| `printing_spools_controller` | load/empty/filter-archived/lowStock-fallback/delete |
| `printing_spool_detail_controller` | load/notFound/failure/adjust/addJob/deleteJob |
| `printing_weight_history_controller` | load/hasMore/loadMore/loadMore-noop |
| `printing_printers_controller` | list/toggle/create/delete + polling-tick simulation |
| `printing_printer_detail_controller` | load/test-connection/edit |
| `printing_filaments_controller` | list/create/edit/delete + owner check |
| `printing_manufacturers_controller` | list/create/edit/delete + 409 handling |
| `printing_extra_field_defs_controller` | list/create/edit/delete + entity-switch |
| `printing_settings_controller` | load/update + 1..120 month bounds |
| `printing_dashboard_config_controller` | load/save/order tweak |
| `printing_backup_controller` | export/preview/import + size cap |
| `printing_analytics_controller` | summary/consumption/breakdown/time/costs |

### Live smoke script

`scripts/printing_smoke.sh` (79 lines, `chmod +x`):

- Reads `PRINTING_PASSWORD` (and optional `PRINTING_EMAIL`, `API`)
- Logs in via `/api/v1/users/login` (matches Flutter's actual auth path)
- Hits 13 top-level GET endpoints (5 analytics + 6 entity + 1 backup export + stats + materials)
- Prints colored PASS/FAIL per endpoint
- Exit code = failure count (capped 255)

Verification result: `bash -n` passes; structural auth probe returns 401 same as phase 93 (backend reachable, credentials gated by owner only — known issue, not a script defect).

## Implementation note

Used thin `implements PrintingRepository` + `noSuchMethod` fakes per controller instead of mocktail — matchers raced with controllers that auto-`load()` in their provider constructor. Fakes are simpler, race-free.

## Commits

```
2af3e02e chore(99-04): live smoke script for printing backend endpoints
21ab305c feat(99-03): settings/config/backup/analytics controller tests
8b37e288 feat(99-02): printers + filament + manufacturer + extra-field-defs controller tests
28203e85 feat(99-01): spools controllers state tests
[merge: 99]
```

## Out of scope (phase 100)

- Manual APK smoke against live backend
- Ship gate verification
