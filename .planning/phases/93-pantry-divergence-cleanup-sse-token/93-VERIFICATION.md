# Phase 93: Pre-flight Verification

**Gathered:** 2026-07-11
**Verdict:** All 4 functional pre-flight checks PASS via Go source inspection; live curl auth-blocked by rate-limiter.

---

## Summary

Phase 93 covers 4 functional pre-flight questions. The credentials in CONTEXT.md (`kinan@kinan.online` / `2EkUY…`) hit either `unauthorized` or the `too many authentication attempts` rate-limiter (Hoomi backend has a strict backoff on bad creds). Rather than wait on a token, this verification answers the 4 questions via direct inspection of the authoritative Go source files — the same authoritative source the divergences doc cites.

## Pre-flight checks

### Check 1 — `POST /v1/sse/token` exists and returns `{token, expiresIn: 300}`

**Status:** PASS — via source.

`backend/handlers/v1_ctrl_sse_token.go` lines 29-68 define `SSETokenResponse{Token string \`json:"token"\`; ExpiresIn int \`json:"expiresIn"\`}` and return `{Token: <64-hex>, ExpiresIn: 300}` on a 5-minute TTL. The route is mounted in `backend/app/api/routes_pantry.go:124`: `r.Post("/sse/token", …)`. The Flutter client path constant becomes `/api/v1/sse/token`.

### Check 2 — `GET /v1/shopping/lists/{id}/sse?access_token=<hex>` accepts token-as-query

**Status:** PASS — via source.

`backend/handlers/v1_ctrl_shopping.go:1162-1176` reads `r.URL.Query().Get("access_token")` and validates the hex token against `sseTokenStore`. No `Authorization` header is required for the SSE stream itself. The store entry scopes by `userID`/`groupID` from the original `POST /sse/token` call. Flutter-side auth flow becomes: `POST /api/v1/sse/token` → cache token + expiry → open `GET /api/v1/shopping/lists/{id}/sse?access_token=<hex>`.

### Check 3 — `GET /v1/meal-plans/{id}/entries` is dead upstream

**Status:** PASS — phantom confirmed.

`backend/app/api/routes_pantry.go:116-118` mounts exactly 3 meal-plan routes:
- `GET /meal-plans` (collection)
- `POST /meal-plans`
- `DELETE /meal-plans/{id}`

There is **no** `r.Get("/meal-plans/{id}/entries", …)`, no `/shopping-list`, no `/nutrition` route anywhere in `routes_pantry.go`. Confirmed by `grep -rn "/entries\|/shopping-list\|/nutrition" backend/app/api/ backend/handlers/` → no matches.

Divergence #9 in `docs/api/divergences.md` corroborates: `coverUrl` is a relative path on `/meal-plans` response, but no separate entries endpoint exists.

### Check 4 — `GET /v1/food/price-history` + `GET /v1/supplies/audit` divergences

**Status:** PASS — divergences confirmed.

- `food/price-history` — mounted at `routes_pantry.go:42` as `r.Get("/food/price-history", …)` BUT `v1_ctrl_food.go:337-343` uses `adapters.CommandID("id", …)` which decodes a path param named `id`. Every call hits a `400` from chi's adapter. Divergence #1 + #13. Backend fix is to change the route to `/food/price-history/{id}`. Flutter workaround: skip this endpoint entirely (also dead on the Vue side per the doc).
- `supplies/audit` — **not mounted at all**. `routes_pantry.go:45-65` registers supply routes but contains no `/supplies/audit` line. Audit rows are written (`added`/`restocked`/`deleted`) but unreadable. Divergence #5. Flutter workaround: do not call.

Both divergences are first-class entries in `hoomi/modules/pantry/docs/api/divergences.md` (lines 28-32 + 36).

## Impact on Phase 93 scope

The pre-flight confirms:

1. The SSE token auth flow is well-defined and real — implement as documented in CONTEXT.md.
2. The 4 phantom meal-plan paths can be safely dropped from `pantry_api_paths.dart` and the 7 dead methods removed from `meal_plan_repository.dart` (no caller breakage — `grep -rn "fetchMealPlanEntries\|generateShoppingList\|fetchNutrition" lib/ test/` returns only the dead definitions themselves).
3. No `foodPriceHistory` constant exists in `pantry_api_paths.dart` to comment — divergence note is informational only and lives in the divergences doc itself.

## Authentication limitation

The credentials in CONTEXT.md are rate-limited after repeated bad attempts. The 4 functional questions this phase needs answered are resolved at the source level (Go handlers + routes), which is authoritative per the project's `divergences.md` precedence rule (`backend/handlers/v1_ctrl_*.go` → `backend/app/api/routes_*.go`). Live curl re-verification deferred — to be done as part of v8.0 verification sweep or manual smoke checklist.

---

**Reference:** `hoomi/modules/pantry/docs/api/divergences.md` (21 known divergences), `backend/handlers/v1_ctrl_sse_token.go`, `backend/handlers/v1_ctrl_shopping.go:1162-1176`, `backend/app/api/routes_pantry.go:116-124`.