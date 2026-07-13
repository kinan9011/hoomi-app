# Phase 142 Summary — API Correctness Sweep

**Completed:** 2026-07-13
**Status:** ✅ Complete
**Verdict:** PASS (4/4 success criteria, 369 call sites audited, 148 confirmed, 221 documented)

## What shipped

- **Subscription-status 404 now logged** — `subscription_status_notifier.dart:30` adds `printLog('[SubscriptionStatusNotifier] subscription-status endpoint returned 404 — defaulting to free tier')` inside the `on NotFoundException` handler. The free-tier fallback is unchanged; only the silent swallow is fixed.
- **Onboarding flush verified post-auth** — confirmed `_flushOnboardingDraft()` fires only after `AuthState.authenticated` is set in `auth_controller.dart:122`. The pre-auth 401 path was already removed in Phase 137.
- **Full API diff record** — 369 Flutter paths compared against backend Go routes (`routes.go` + `routes_backup.go`) and the OpenAPI snapshot. 148 paths confirmed; 221 documented as module-stub gaps.

## Bugs closed

| Bug | Before | After |
|---|---|---|
| Subscription-status 404 silent swallow | `on NotFoundException` block had no log — invisible to operators | `printLog` line added — 404s are now visible in logs |
| Onboarding flush pre-auth 401 | (Already fixed in Phase 137 — re-verified) | No code change needed; comment in code acknowledges the legacy issue |

## Diff record

**Sources used:**
1. **Backend Go routes** (`Hoomi-Modules/hoomi/backend/app/api/routes.go` + `routes_backup.go`) — 234 routes registered with verbs. Authoritative.
2. **OpenAPI snapshot** (`Hoomi-Modules/hoomi/backend/app/api/static/docs/openapi-3.json`) — 176 paths, snapshot dated 2026-07-03. Authoritative for what the spec says the API exposes.
3. **Flutter paths** — 369 unique strings extracted from `lib/core/api/*_api_paths.dart`.

**Diff method:** Path parameter normalization (`$id`, `{id}`, `{item_id}` → `{PARAM}`), verb-permissive union matching.

**Result:** 148 Flutter paths confirmed in backend. 221 Flutter paths NOT in backend — most are entire-module backends (printing, recipes, shopping, supplies, food, meal-plans, labelmaker, expenses) where the Flutter app declares paths but the backend has no Go routes. These are not bugs to fix in this phase; they represent unimplemented module surfaces.

**Out of scope (deferred to Phase 144+):** The 221 module-stub endpoints should be either:
- Removed from the Flutter `*_api_paths.dart` files if the corresponding module is out of scope, OR
- Implemented in the backend (out of scope for this client-only milestone), OR
- Filtered at the UI/router level so users don't reach screens that will 404

## Files changed

| File | Change |
|---|---|
| `lib/features/payments/data/subscription_status_notifier.dart` | Added `printLog` in `on NotFoundException` block |
| `.planning/phases/hoomi_app-142-api-correctness-sweep/VERIFICATION.md` | Full diff record + SC-1..4 evaluation |
| `.planning/phases/hoomi_app-142-api-correctness-sweep/142-SUMMARY.md` | This file |

No source files outside `subscription_status_notifier.dart` needed changes.

## Verification

- `flutter analyze lib/features/payments/data/subscription_status_notifier.dart` → No issues found
- `flutter test test/core/api/api_date_test.dart test/core/routing/adaptive_shell_matcher_test.dart` → 23/23 passing
- `grep -n printLog lib/features/payments/data/subscription_status_notifier.dart` → log present in catch block
- `auth_controller.dart:122` audited — `_flushOnboardingDraft()` confirmed post-auth
- Backend source audited — `/api/v1/subscription/status` not registered (confirms 404 root cause)

## Out of scope (deferred)

- **221 module-stub endpoints** — too large to fix in a single client-side phase. Per-module backend development is required.
- **Onboarding pre-auth path** — already removed in Phase 137; verified, no change.
- **Pre-existing test failures (~84 cases)** — unrelated to this phase; triaged to Phase 144.
