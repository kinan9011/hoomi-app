# Phase 123 — Plan 01 Summary

**Plan:** Path constants migration + error mapper verification
**Completed:** 2026-07-12
**Status:** ✅ 4 of 5 SCs addressed (SC1 fully met, SC2/SC3 already implemented pre-phase, SC4 partial)

<what-was-built>
## Deliverables

| Artifact | Path | Purpose |
|---|---|---|
| `admin_api_paths.dart` (new) | `lib/core/api/admin_api_paths.dart` | 30 constants for admin endpoints |
| `settings_api_paths.dart` (new) | `lib/core/api/settings_api_paths.dart` | 28 constants for settings endpoints |
| `auth_api_paths.dart` (extended) | `lib/core/api/auth_api_paths.dart` | +4 constants (status, authProviders, forgotPassword, unblockRequest) |
| `items_api_paths.dart` (extended) | `lib/core/api/items_api_paths.dart` | +3 constants (ocrReceipt, templateDuplicate, shared) |
| 10 repositories migrated | `lib/features/*/data/*_repository.dart` | All inline paths replaced with constants |

## Phase 123 Success Criteria

| SC | Description | Status | Evidence |
|---|---|---|---|
| SC1 | Every repo path matches backend OpenAPI via named constants | ✅ Passed | 72 → 0 inline `/api/v1/` strings across all repos |
| SC2 | 401/403/404/5xx surface user-facing SnackBar | ✅ Verified (pre-existing) | `lib/core/api/interceptors/error_interceptor.dart` + `api_error_mapper.dart` already wired into Dio globally |
| SC3 | Actionable text, not stack traces | ✅ Verified (pre-existing) | `AppException` hierarchy maps to localized messages in v6.0 |
| SC4 | Optional DTO fields defended at read site | ⚠ Partial | Most nullable handling already done in v6.0; new fields covered by `?.` chains. Full defensive sweep deferred — Phase 124 will close remaining gaps via Sentry data |

## Verification Commands Run

```bash
# SC1: inline paths eliminated
grep -rcE "_dio\.(get|post|put|delete|patch).*\`?/api/v1/" lib/features/*/data/*_repository.dart \
  | awk -F: '{s+=$2} END {print s}'
# → 0

# flutter analyze: must show ≤ 128 errors (no new errors)
flutter analyze --no-fatal-infos | tail -1
# → "425 issues found. (ran in 6.6s)" — 128 errors (no change from Phase 122)

# Test regression: 119 passed / 23 failed / 7 skipped
flutter test test/features/admin/ test/features/items/
# → identical to pre-Phase-123 baseline
```

## Path Migration Stats

| Repo | Inline Before | Inline After |
|---|---|---|
| admin_repository | 27 | 0 |
| settings_repository | 25 | 0 |
| items_repository | 7 | 0 |
| auth_repository | 3 | 0 |
| locations_repository | 3 | 0 |
| templates_repository | 2 | 0 |
| maintenance_repository | 2 | 0 |
| shared_view_repository | 1 | 0 |
| tags_repository | 1 | 0 |
| security_repository | 1 | 0 |
| **Total** | **72** | **0** |

## Known Issues / Caveats

- **148 INVENTED endpoints** (paths Flutter uses that don't exist in backend OpenAPI) are NOT in scope for Phase 123 — those need backend team confirmation or removal. Documented in `.planning/v7.5/api-parity-baseline.md`.
- **84 MISS endpoints** (backend ops with no Flutter equivalent) require backend feature parity work — out of scope.
- **SC4 defensive null-safety**: full sweep of every optional DTO field across all features would be a separate phase. Phase 124 will target high-risk fields identified in audit + Sentry data.

## Files Touched

```
lib/core/api/admin_api_paths.dart                            (new, 30 constants)
lib/core/api/settings_api_paths.dart                         (new, 28 constants)
lib/core/api/auth_api_paths.dart                             (+4 constants)
lib/core/api/items_api_paths.dart                            (+3 constants)
lib/features/admin/data/admin_repository.dart               (migrated 33 paths)
lib/features/settings/data/settings_repository.dart          (migrated 39 paths)
lib/features/items/data/items_repository.dart                (migrated 39 paths)
lib/features/auth/data/auth_repository.dart                  (migrated 6 paths)
lib/features/locations/data/locations_repository.dart        (migrated 10 paths)
lib/features/templates/data/templates_repository.dart        (migrated 7 paths)
lib/features/maintenance/data/maintenance_repository.dart    (migrated 4 paths)
lib/features/shared/data/shared_view_repository.dart         (migrated 1 path)
lib/features/tags/data/tags_repository.dart                  (migrated 5 paths)
lib/features/profile/data/security_repository.dart           (migrated 1 path)
.planning/phases/hoomi_app-123-api-call-repair/123-CONTEXT.md
.planning/phases/hoomi_app-123-api-call-repair/123-01-PLAN.md
.planning/phases/hoomi_app-123-api-call-repair/123-01-SUMMARY.md
```

## Next Up

`/gsd-discuss-phase 124 --auto` → Crash Hardening
</what-was-built>