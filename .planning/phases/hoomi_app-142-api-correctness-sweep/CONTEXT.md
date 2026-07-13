# Phase 142 — API Correctness Sweep: Implementation Context

**Self-discuss mode.** Four gray areas, four decisions. No humans consulted.

---

## What is known to be broken (confirmed from code)

### Bug A — Subscription status 404 is silently swallowed without a log

`subscription_status_notifier.dart` already catches `NotFoundException` and falls back to `SubscriptionStatus.free()`. However, the catch block is silent — no log, no diagnostic. The requirement (SC-2) says the fallback must be "explicitly logged". The generic `catch` block logs `[SubscriptionStatusNotifier] load failed` for all other errors, but the `NotFoundException` branch produces no observable output in the logs.

**Fix:** Add `printLog('[SubscriptionStatusNotifier] 404 — endpoint absent on this server, defaulting to free tier')` (or `printError` if the severity warrants it) inside the `on NotFoundException` handler before returning the free-tier fallback.

### Bug B — OpenAPI schema URL returns Nuxt frontend HTML

Phase 141's research confirmed that `https://hoomi-backend.kinan.me/openapi.json` returns the Nuxt frontend HTML page, not a JSON schema. The executor must try alternate paths before falling back to source-code inspection.

### Bug C — Repository paths haven't been systematically audited yet

27 repository files exist. No prior phase has diffed their paths, HTTP verbs, and required params against the backend schema. The diff record is the primary deliverable of this phase.

### What is NOT broken (pre-verified)

- `onboarding_flush_service.dart`'s PATCH flow: this service delegates to `PreferencesController.patch()`, which is only triggered by `AuthController` on authenticated transitions (fresh login, 2FA verify, restored session). The "pre-auth 401 path" that Phase 142's scope references was the old approach removed in Phase 137. Verify this is still true by reading the current `AuthController` trigger site and confirming the service is not called before auth state is confirmed. If it is, fix it; if not, document as "pre-existing fix — verified in Phase 142 diff record" and close SC-3.

---

## Gray Area 1 — OpenAPI schema is unreachable at the documented URL

**Question:** `/openapi.json` and `/api/openapi.json` return HTML (Nuxt frontend). How can the executor obtain the schema needed for the diff?

**Analysis:**

Try these alternate paths in order (HTTP GET, no auth required for schema endpoints in most frameworks):
1. `https://hoomi-backend.kinan.me/api/docs` — common FastAPI/Django REST Framework schema URL
2. `https://hoomi-backend.kinan.me/api/schema/` — another common path
3. `https://hoomi-backend.kinan.me/api/v1/openapi.json` — versioned
4. `https://hoomi-backend.kinan.me/docs/openapi.json` — Swagger UI companion
5. `https://hoomi-backend.kinan.me/openapi` (no `.json`)

For each: send a `curl -s -H "Accept: application/json"` and check the `Content-Type` response header and first 200 bytes. A JSON schema response starts with `{` and contains `"openapi":`.

If all paths fail: extract the endpoint inventory from the source code instead. Every Django/FastAPI backend route can be reconstructed from the repository files — the Hoomi backend repository is in the same monorepo or adjacent. Check `../hoomi-backend` or related directories for `urls.py`, `routers.py`, or `views.py` files that enumerate routes.

If the backend source is also unavailable: document the fallback approach used and note in the diff record that schema validation was performed via source-code cross-reference only (no live schema). This is acceptable under the requirement — the diff record must exist and enumerate confirmed matches and mismatches; the method of schema retrieval is an implementation detail.

**Decision: try all alternate URLs; if all fail, cross-reference against backend source if available; document the approach used in the diff record. Never block on schema unavailability — a code-cross-reference diff record still satisfies API-01.**

---

## Gray Area 2 — Scope of "diff record" format

**Question:** What constitutes the required diff record (SC-1: "a diff record exists enumerating confirmed matches and every mismatch found")?

**Analysis:**

The diff record is not a separate file — it is documented inline in the VERIFICATION.md or as a section in the commit message body. It must be a table or structured list that, for each repository, shows:
- Repository name
- Method (or group of methods)
- Claimed path + HTTP verb in code
- Schema/source path + HTTP verb
- Match status (✅ / ⚠️ mismatch / ❌ broken)
- Fix applied (if any)

**Decision: the diff record is written as a table in the VERIFICATION.md under a "Diff Record" section. It covers all 27 repositories. Mismatches and their fixes are linked by row.**

---

## Gray Area 3 — How exhaustive should the per-repository audit be?

**Question:** Should every method in every repository be listed (potentially hundreds of entries), or can the diff record cover at the "per-repository" level with mismatches called out?

**Analysis:**

Fully listing every method would produce a 500+ row table. The requirement says "every repository method" — this likely means every endpoint call, not every method on the class (repositories have helper methods too). In practice: grep each repository for `dio.get`, `dio.post`, `dio.put`, `dio.patch`, `dio.delete` calls (or the Hoomi API client equivalents), extract path and verb, compare to schema.

**Decision: audit every HTTP call site (paths constructed via `_api.*` or `dio.*` method calls) across all 27 repositories. Group by repository in the diff record table. Helpers that are not HTTP calls are out of scope.**

---

## Gray Area 4 — What to do with minor mismatches (extra query params, optional fields)

**Question:** If a repository sends an extra optional query param that the schema doesn't list, or omits an optional request body field — is this a mismatch requiring a fix?

**Analysis:**

Strict schema conformance would require fixing these. However, extra optional query params are typically ignored by backends; missing optional fields are fine. The real breakages are: wrong path (404), wrong verb (405), missing required params (422/400), deprecated paths (404 or redirect).

**Decision: fix required — wrong path, wrong verb, missing required params. Flag but do not fix in this phase — extra optional params, missing optional fields, deprecated-but-working aliases. Log all findings in the diff record regardless.**

---

## What NOT to change

- Backend code — no new endpoints, no backend changes.
- `fromJson` deserialization — Phase 141 verified this; do not revisit.
- Date serialization — Phase 141 complete; do not revisit.
- UI/presentation layer — this phase is repository-layer only.
- Pre-existing test failures (~84 cases, `cancelToken` / `wasPrimary` parameter errors) — triaged to Phase 144, do not fix here.
- Error handling patterns beyond the two specifically named in scope.

---

## File change scope (expected)

| File | Expected change |
|---|---|
| `lib/features/payments/data/subscription_status_notifier.dart` | Add `printLog` call in `on NotFoundException` handler |
| `lib/features/onboarding/data/onboarding_flush_service.dart` | Verify already correct; likely no change |
| Up to 27 repository `.dart` files | Fix any wrong paths/verbs/params surfaced by diff; most will be ✅ matches |

Scope is bounded: if the diff surfaces no mismatches beyond the two pre-identified issues, this phase touches exactly 1 file (`subscription_status_notifier.dart`) plus the diff record documentation.
