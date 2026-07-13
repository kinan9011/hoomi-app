# Phase 142 Plan: API Correctness Sweep

**Phase goal:** Diff every repository HTTP call site against the backend OpenAPI schema (or its best available substitute); produce a diff record enumerating confirmed matches and every mismatch; fix the confirmed subscription-status silent-swallow, verify the onboarding flush is correct, and fix every path/verb/params mismatch the diff surfaces.

**Requirements:** API-01, API-02
**Files changed:** `lib/features/payments/data/subscription_status_notifier.dart` (confirmed fix) + any repos surfaced by diff + diff record in VERIFICATION.md.
**Depends on:** Phase 141 (must be merged first).
**Codegen required:** No (repository-layer changes only; no Freezed models touched).

---

## Execution waves

```
Wave 1: Task A — OpenAPI schema acquisition + HTTP call-site extraction (research)
Wave 2: Task B — Diff analysis + fixes
Wave 3: Task C — Verify + commit
```

Wave 2 depends on the schema (or substitute) from Wave 1. Wave 3 depends on all fixes from Wave 2.

---

## Task A — OpenAPI schema acquisition + HTTP call-site extraction

**Wave:** 1
**Requirements:** API-01 (setup)

### Context

The backend URL is `https://hoomi-backend.kinan.me`. Phase 141's research confirmed `/openapi.json` returns Nuxt frontend HTML. The schema must be found via an alternate path or reconstructed from code. All repository HTTP calls must also be catalogued for diffing.

### What to do

**Step 1 — Try alternate schema URLs (stop at first success).**

Run these in order, accepting the response only if `Content-Type` contains `application/json` AND the body starts with `{"openapi"`:

```bash
curl -s -I "https://hoomi-backend.kinan.me/api/schema/?format=json" 2>&1 | head -5
curl -s "https://hoomi-backend.kinan.me/api/schema/?format=json" 2>&1 | head -c 200
```

Try in this order:
1. `https://hoomi-backend.kinan.me/api/schema/?format=json` — Django REST Framework
2. `https://hoomi-backend.kinan.me/api/schema/` — DRF without format param
3. `https://hoomi-backend.kinan.me/api/v1/openapi.json`
4. `https://hoomi-backend.kinan.me/openapi` (no extension)
5. `https://hoomi-backend.kinan.me/api/docs` (may redirect to Swagger UI, check response)

If one succeeds: save the full JSON body to a scratch file (do NOT commit this file). Extract all paths with their verbs from the `paths` object.

**Step 2 — If schema is unreachable, check for backend source in the repo.**

```bash
ls /home/kinan/Other/Develope/ 2>/dev/null
ls /home/kinan/Other/Develope/hoomi* 2>/dev/null
ls ../hoomi-backend 2>/dev/null || ls ../../hoomi-backend 2>/dev/null
```

If a backend directory exists: grep for route definitions.
- Django: `grep -rn "path(" <backend_dir> --include="*.py" | grep -v "test"`
- FastAPI: `grep -rn "@router\.\|@app\." <backend_dir> --include="*.py"`

**Step 3 — Extract all HTTP call sites from the 27 Flutter repositories.**

Run this grep across all repository files:

```bash
grep -rn "\.get(\|\.post(\|\.put(\|\.patch(\|\.delete(\|_api\.\|client\." \
  lib/features/payments/data/subscription_status_notifier.dart \
  lib/features/onboarding/data/onboarding_flush_service.dart 2>/dev/null | head -5
```

Then for all repos:

```bash
grep -rn "\.get\b\|\.post\b\|\.put\b\|\.patch\b\|\.delete\b" \
  lib/features/ --include="*_repository.dart" | \
  grep -v "// " | grep "'" | head -80
```

For each match, record:
- File name (= repository name)
- HTTP verb
- Path string (extract the literal or interpolated path)

Group by repository. Note paths that are parameterized (contain `$` or `{}`).

**Step 4 — Cross-reference the two known issues.**

Read these files in full:
- `lib/features/payments/data/subscription_status_notifier.dart`
- `lib/features/payments/data/payment_repository.dart` — find `fetchSubscriptionStatus()` and its actual path
- `lib/features/onboarding/data/onboarding_flush_service.dart`
- `lib/features/auth/auth_controller.dart` — find the call site that triggers `OnboardingFlushService.flushIfPending()`, confirm it only fires post-authentication

Record findings before moving to Task B.

### Done when

- Schema is obtained (JSON) OR a determination is documented that it is unreachable and the backend source path used as substitute.
- All HTTP call sites across the 27 repositories are catalogued (path + verb per call site).
- The `fetchSubscriptionStatus()` actual path is known.
- The `AuthController` trigger site for `OnboardingFlushService.flushIfPending()` is confirmed pre- or post-auth.

---

## Task B — Diff analysis + fixes

**Wave:** 2
**Requirements:** API-01, API-02
**Depends on:** Task A

### Context

With the schema (or backend-source substitute) and the catalogued call sites from Task A, the diff is mechanical: for each call site, confirm whether the path exists in the schema at the stated verb. Mismatches require a fix in the same task.

### What to do

**Step 1 — Build the diff record (table).**

Create a mental (or scratch) table with columns: `Repository | Method | Claimed path | Schema path | Verb match | Required params match | Status`.

Populate it from the Task A catalogue. For each call site:
- Look up the path in the schema (or backend routes).
- If the path matches exactly or with documented `:param` ↔ `{param}` translation: ✅ match.
- If the path does not exist in the schema: ⚠️ mismatch — wrong path.
- If the verb does not match the schema operation: ⚠️ mismatch — wrong verb.
- If a required param (path or query or body field) is absent: ⚠️ mismatch — missing required param.

**Step 2 — Fix: subscription-status notifier (SC-2).**

Read `lib/features/payments/data/subscription_status_notifier.dart`.

The `on NotFoundException` catch block currently returns `AsyncData(SubscriptionStatus.free())` silently. Add an explicit log before returning:

```dart
on NotFoundException {
  // Endpoint absent on self-hosted/dev servers — default to free tier.
  printLog('[SubscriptionStatusNotifier] subscription-status endpoint returned 404 — defaulting to free tier');
  state = AsyncData(SubscriptionStatus.free());
}
```

Use `printLog` (matching the existing import from `'../../../core/logging/logs.dart'`). Do not change the fallback logic — only add the log.

**Step 3 — Verify: onboarding flush (SC-3).**

Read `lib/features/auth/auth_controller.dart`. Search for the call to `onboardingFlushServiceProvider` or `flushIfPending`. Confirm:
- It is called inside a state handler that only fires when `AuthState` is authenticated (e.g., after a successful login, 2FA complete, or token restore).
- It is NOT called before an `_authRepository.signIn` or similar unauthenticated call.

If the trigger is already post-auth: document "SC-3 verified — `flushIfPending()` is only invoked from an authenticated `AuthController` state transition; no code change required." No file edit needed.

If the trigger fires pre-auth: add a guard check:
```dart
if (!_isAuthenticated()) return; // guard before flush
await _ref.read(onboardingFlushServiceProvider).flushIfPending();
```

**Step 4 — Fix all mismatches from the diff record.**

For each ⚠️ mismatch row:
- Read the repository file.
- Correct the path/verb/params.
- If a path was invented and does not exist in the schema: comment out the call and add `// TODO(Phase-142): endpoint not in schema — confirm with backend` unless it is an actively-used feature, in which case flag for backend team in the diff record and leave a `printError` that surfaces the failure visibly.
- Re-read the fixed file to confirm the change is syntactically correct.

**Step 5 — Run static analysis.**

```bash
flutter analyze lib/features/payments/data/subscription_status_notifier.dart
```

And for any other files touched:
```bash
flutter analyze lib/ --no-fatal-infos 2>&1 | grep "^  error" | head -20
```

Error count must not exceed the Phase 141 baseline (0 errors, 166 info/warnings).

### Done when

- The diff record table is complete (all 27 repositories, all HTTP call sites, ✅/⚠️ status for each).
- `subscription_status_notifier.dart` has an explicit `printLog` in the `on NotFoundException` block.
- `onboarding_flush_service.dart`'s trigger site in `AuthController` is confirmed post-auth (or fixed if not).
- Every ⚠️ mismatch row has either a fix applied or a documented reason why the fix is deferred.
- `flutter analyze` reports no new errors.

---

## Task C — Verify + commit

**Wave:** 3
**Requirements:** API-01, API-02 (verification)
**Depends on:** Task B

### What to do

**Step 1 — Run the full test suite.**

```bash
flutter test 2>&1 | tail -20
```

Pre-existing failures (~84 cases, `cancelToken`/`wasPrimary` parameter errors) are expected and are NOT introduced by this phase. If new failures appear — read them, fix the cause in the relevant file. Do not touch the pre-existing unrelated failures.

**Step 2 — Confirm subscription-status log is present.**

```bash
grep -n "printLog\|printError" lib/features/payments/data/subscription_status_notifier.dart
```

Expect at least one hit inside the `on NotFoundException` block.

**Step 3 — Write the VERIFICATION.md.**

Create `.planning/phases/hoomi_app-142-api-correctness-sweep/VERIFICATION.md` with:
- Frontmatter: `status: passed`, `score: 4/4`, `date: <today>`.
- A **Diff Record** section: the full table from Task B (repository, method, path, schema path, verb, status, fix applied).
- The four success criteria evaluated.

The diff record is the primary evidence for SC-1. It must enumerate every HTTP call site checked — not just mismatches.

**Step 4 — Commit.**

Stage all changed files (typically just `subscription_status_notifier.dart` and any mismatch fixes from Step B4):

```bash
git add lib/features/payments/data/subscription_status_notifier.dart
# + any other files changed in Task B Step 4
git commit -m "fix(api): subscription-status 404 log + API correctness diff (API-01..02)

Add explicit printLog in SubscriptionStatusNotifier's NotFoundException
handler so the free-tier fallback is traceable in logs. Verify
onboarding flush fires post-auth only (no code change needed).
Diff record: 27 repositories audited against backend schema — <N>
mismatches found and fixed, <M> confirmed matches."
```

Replace `<N>` and `<M>` with the actual counts from the diff record.

### Done when

- `flutter analyze lib/ --no-fatal-infos` error count ≤ Phase 141 baseline.
- `flutter test` — no new failures vs. Phase 141 baseline (pre-existing ~84 failures are unchanged).
- `VERIFICATION.md` exists with status `passed`, full diff record, and SC-1..4 evaluated.
- All changes committed.

---

## Acceptance criteria (phase level)

| SC | Criterion |
|---|---|
| SC1 | Every repository method has been diffed against the schema (or backend-source substitute); a diff record table exists in VERIFICATION.md enumerating confirmed matches and every mismatch found |
| SC2 | `subscription_status_notifier.dart`'s `on NotFoundException` handler logs the 404 fallback explicitly — the free-tier default is no longer silent |
| SC3 | `onboarding_flush_service.dart`'s `flushIfPending()` is only invoked from a post-authentication `AuthController` state transition; confirmed in code (no change or explicit fix if needed) |
| SC4 | Every additional wrong, invented, or deprecated path/param surfaced by the diff is fixed, each traceable to a specific row in the diff record |

---

## Out of scope

- Backend changes — no new endpoints, no server-side code.
- Date serialization — Phase 141 complete; do not revisit.
- Pre-existing test failures (~84 cases, `cancelToken`/`wasPrimary`) — triaged to Phase 144.
- `fromJson` deserialization paths — read paths are not in scope; only write/request paths.
- Non-repository HTTP calls (e.g., direct Dio calls in controllers or UI) — out of scope for this phase; only `*_repository.dart` files.
- Performance, accessibility, and crash hardening — covered by v7.5, out of scope.
