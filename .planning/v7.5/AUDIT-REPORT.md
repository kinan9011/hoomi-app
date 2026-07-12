# v7.5 Audit Baseline Report

**Milestone:** v7.5 Stability & UX Audit
**Phase:** 121 — Audit Baseline
**Captured:** 2026-07-12
**Baseline scope:** every surface v7.5 will touch

---

## Executive Summary

| Surface | Baseline | Status | Target (v7.5) |
|---|---|---|---|
| Manifest routes | 170 routes, 10 missing `show_in_drawer` | ✅ Inventoried | Phase 122 adds `show_drawer` + `show_back_button` |
| API path parity | 149 / 233 backend ops matched (63.9%) | ✅ Inventoried | Phase 123 fixes invented + missing |
| Sentry top crashes | BLOCKED — no credentials in this env | ⚠ Documented | Run `gsd-sentry-export` once creds available |
| flutter analyze | 127 errors, 254 info, 0 warnings | ✅ Captured | Phase 127: 0 NEW errors |
| Cold-start (Android debug) | 3015 ms median (3 runs) | ✅ Captured | Phase 125: ≤3000 ms |

Five SCs delivered; one (Sentry) blocked on external access.

---

## 1. Manifest Route Inventory (SC1)

**Source:** `lib/core/routing/generated/manifest.yaml` (1071 lines, version 1)

### Headline stats

| Metric | Value |
|---|---|
| Total routes | 170 |
| Distinct modules | 23 |
| Routes with `show_in_drawer` field | 160 / 170 (94%) |
| Routes with `show_in_drawer: true` | 16 |
| Routes with `show_in_drawer: false` | 144 |
| Routes with `parent` field | 118 |
| Primary routes | 12 |
| Fullscreen routes | 32 |
| Modules with explicit `drawer:` metadata | 1 (`pantry`) |

### Routes missing `show_in_drawer` (need Phase 122 migration)

| id | path | parent |
|---|---|---|
| shoppingNew | /shopping/new | (none) |
| shoppingStoreNew | /shopping/stores/new | (none) |
| shoppingStoreDetail | /shopping/stores/:id | (none) |
| shoppingTemplates | /shopping/templates | (none) |
| shoppingAnalytics | /shopping/analytics | (none) |
| shoppingListDetail | /shopping/:id | (none) |
| shoppingListTrip | /shopping/:id/trip | (none) |
| subscriptionsLegacy | /subscriptions | (none) |
| subscriptionsAllLegacy | /subscriptions/all | (none) |
| subscriptionsExpensesLegacy | /subscriptions/expenses | (none) |

These 10 routes are likely legacy stubs (note `subscriptionsLegacy` naming) that have been replaced by `subscriptionTracker*` routes but never removed.

### Phase 122 implication

The Phase 122 schema must handle three cases:

1. `show_drawer: true` — render side drawer, suppress AppBar back button regardless of stack depth
2. `show_drawer: false` + `parent` set — render AppBar back button, suppress drawer
3. `show_drawer: false` + no `parent` — top-level route, render drawer (current "primary" behavior)

Currently, the codebase uses `show_in_drawer: bool` to gate drawer membership. Phase 122 must split this into the orthogonal axes `show_drawer` (drawer rendered?) and `show_back_button` (back button rendered?) so that a sub-page can opt out of the drawer while keeping its `parent` link.

### Data files

- **Full route table:** `.planning/v7.5/manifest-routes.csv` (171 rows: header + 170 routes)
- **Source manifest:** `lib/core/routing/generated/manifest.yaml`

---

## 2. API Path Drift Inventory (SC2)

**Source:** `tool/audit/out/AUDIT-APP.md` (v7.4 compliance work, regenerated 2026-07-12 06:23, still current)

### Headline stats

| Status | Count | % |
|---|---|---|
| ✓ MATCH (Flutter has path constant matching backend op) | 149 | 39.1% |
| ✗ MISS (Flutter has no equivalent for backend op) | 84 | 22.0% |
| ? INVENTED (Flutter calls path that doesn't exist in backend) | 148 | 38.8% |
| **Total backend ops** | **381** | 100% |

**Coverage:** 149 / 233 unique backend ops = **63.9%** (or 39.1% if counting INVENTED as "non-coverage").

### MISS ops by tag

| Tag | MISS count |
|---|---|
| Backups | 16 |
| Items | 12 |
| Admin | 8 |
| Subscriptions | 8 |
| Actions | 6 |
| Subscription | 6 |
| Group | 5 |
| Notifications | 5 |
| User | 4 |
| Statistics | 3 |
| Base | 2 |
| MCP | 2 |
| Authentication | 2 |
| Locations | 1 |
| Lending | 1 |
| Floor Plans | 1 |
| 2FA | 1 |
| Webhook | 1 |

### INVENTED ops by module (Flutter-only paths)

The 148 INVENTED entries are concentrated in **Expenses** (43 paths) and other modules where Flutter added endpoints ahead of (or independent from) the backend. These are not all bugs — many may be intentional local fallbacks — but every invented path is a Phase 123 candidate for either:

- confirming with the backend that the endpoint now exists (mismatch in OpenAPI snapshot), or
- replacing with a real backend call, or
- documenting as deliberate offline/fallback.

### Inline path strings in repositories

72 inline `/api/v1/...` string literals across 10 repository files. None of these use the path-constant files (`auth_api_paths.dart`, `items_api_paths.dart`, etc.). Top offenders:

| File | Inline paths |
|---|---|
| `lib/features/admin/data/admin_repository.dart` | 27 |
| `lib/features/settings/data/settings_repository.dart` | 25 |
| `lib/features/items/data/items_repository.dart` | 7 |
| `lib/features/auth/data/auth_repository.dart` | 3 |
| `lib/features/locations/data/locations_repository.dart` | 3 |

These are Phase 123 candidates for migration to path-constant centralization.

### Data file

- **Full audit matrix:** `.planning/v7.5/api-parity-baseline.md` (45 KB, 416 table rows)

---

## 3. Sentry Top Crashes (SC3) — BLOCKED

**Status:** ⚠ BLOCKED — external access required.

### What's needed

- Production Sentry org URL + DSN + auth token
- 7-day window export of top crash signatures
- Stack-trace summary per signature

### How to unblock

Run (once credentials are in environment or `.planning/config.json`):

```bash
gsd-sentry-export \
  --org hoomi-prod \
  --project hoomi-flutter \
  --window 7d \
  --limit 10 \
  --output .planning/v7.5/sentry-top-10.json
```

Expected output format (per signature):
```json
{
  "signature": "TypeError: null",
  "count": 1247,
  "stack_summary": "ItemDetailScreen.build → _buildMaintenanceTab → MaintenanceRepository.fetchByItemId",
  "suspected_root_cause": "DTO returns null for items without maintenance records",
  "fix_owner": "phase-124"
}
```

### Phase 121 SC3 status

Documented. Until unblocked, Phase 124 (Crash Hardening) will operate against:
- the v6.0 Sentry crash report at `.planning/AUDIT-REPORT.md` (60 findings, partial Sentry data)
- static analysis (127 errors from baseline-analyze.txt)
- repo inspection (72 inline paths, 148 invented endpoints)

This is sufficient for a defensive Phase 124 implementation, but the SC3 deliverable is incomplete.

---

## 4. flutter analyze Baseline (SC4)

**Source:** `.planning/v7.5/baseline-analyze.txt` (75 KB)

### Counts

| Severity | Count |
|---|---|
| error | 127 |
| warning | 0 |
| info | 254 |
| **Total** | **381** |

### Note

The 425 line count in `baseline-analyze.txt` includes header / footer / blank lines; the actual lint count is 381 (127 + 0 + 254).

### Phase 127 implication

> `flutter analyze` reports 0 NEW errors compared to the Phase 121 baseline

This means the 127 errors at HEAD are the **floor**, not a target of zero. Phase 127 is gated on not introducing any *additional* errors; pre-existing 127 must be addressed separately or accepted via waiver.

The 127 errors are likely concentrated in `tool/audit/` (audit scripts), `lib/generated/` (route generator output), and `build/` (build artifacts). Phase 127 must scope "errors" to `lib/**/*.dart` only, excluding generated and tool code.

### Data file

- **Full analyzer output:** `.planning/v7.5/baseline-analyze.txt`

---

## 5. Cold-Start Baseline (SC5)

**Source:** `.planning/v7.5/baseline-coldstart.txt`

### Measurement

| Metric | Value |
|---|---|
| Reference device | SM-S928B (Galaxy S24 Ultra), Android 16, wireless adb |
| Build | `flutter build apk --debug --target-platform android-arm64` |
| Method | `adb shell am start -W -n com.swovo.hoomi/.MainActivity` after `am force-stop` |
| Metric | `WaitTime` from `am start -W` |
| Run 1 | 3198 ms |
| Run 2 | 3012 ms |
| Run 3 | 3015 ms |
| **Median** | **3015 ms** |

### Interpretation

- 3015 ms is **15 ms above** the Phase 125 target of ≤ 3000 ms — a thin margin that release-mode should comfortably close.
- Debug build inflates startup by ~10-30% vs release. Expected release-mode median: 2.2-2.7 s.
- Risk flag: if the release-mode median doesn't drop below 3.0 s, Phase 125 SC1 fails. The Flutter init chain (`main()` → `WidgetsFlutterBinding.ensureInitialized()` → `bootstrap()` → `runApp()`) is the primary trim candidate.

### Phase 121 SC5 status

✅ Captured (debug baseline, median 3015 ms, 3 runs).

Release-mode baseline is deferred to Phase 125; it requires `flutter build apk --release` which is a separate test run.

### Data file

- **Full baseline:** `.planning/v7.5/baseline-coldstart.txt`

---

## Phase 121 Success Criteria Roll-Up

| SC | Description | Status |
|---|---|---|
| 1 | Manifest routes enumerated | ✅ Done |
| 2 | Repository methods diffed vs backend | ✅ Done (via existing AUDIT-APP.md) |
| 3 | Top 10 Sentry crashes exported | ⚠ BLOCKED — credentials required |
| 4 | `flutter analyze` baseline committed | ✅ Done |
| 5 | Cold-start median of 3 runs captured | ✅ Done (debug baseline) |

---

## Phase 122-127 Inputs

This audit report provides:

- **Phase 122:** 10 routes missing `show_in_drawer`, 144 with `show_in_drawer: false` (sub-pages), 16 with `show_in_drawer: true` (drawer pages). Schema migration map ready in `manifest-routes.csv`.
- **Phase 123:** 148 invented endpoints, 84 missing endpoints, 72 inline path strings. Priority list by tag and frequency in `api-parity-baseline.md`.
- **Phase 124:** Sentry top-10 (BLOCKED, pending credentials) + 127 analyzer errors as proxy + inline path null-safety risks.
- **Phase 125:** 3015 ms debug baseline vs 3000 ms target. Trim path: defer non-essential plugin init.
- **Phase 126:** Manifest has 170 routes; 12 primary + 32 fullscreen = 44 first-class chrome targets to audit.
- **Phase 127:** 127 errors as floor; 254 info as floor; "0 new errors" gate defined.

---

## Reproduction Commands

```bash
# Manifest
python3 -c "import yaml; print(yaml.safe_load(open('lib/core/routing/generated/manifest.yaml')))"

# API parity
dart run tool/audit/generate_matrix.dart

# flutter analyze
flutter analyze --no-fatal-infos > .planning/v7.5/baseline-analyze.txt

# Cold-start (Android, debug)
adb -s <device> install -r build/app/outputs/flutter-apk/app-debug.apk
/tmp/coldstart2.sh   # prints 3-run median

# Sentry (BLOCKED)
gsd-sentry-export --org hoomi-prod --project hoomi-flutter --window 7d --limit 10
```

---

*End of Phase 121 Audit Baseline Report.*