---
quick-task: 260713-kho
phase: 139
plan: 01
status: complete
commit: fbe95e3b
branch: master
base: 022cd608
source-commit: fbe95e3bca2eeca26a9315c72a242a0cb4099651
files_touched: 14
tests_run: 5 suites, 20 cases
analyze: clean (1 pre-existing info on master HEAD)
---

# Quick Task 260713-kho — Phase 139 Commit Summary

One-liner: ship Phase 139 (device-local enabled modules) as a single `feat(139):` commit on `master`, isolated from sibling in-flight phases 135-138 by routing `lib/core/env.dart` through `git hash-object` + `git update-index --cacheinfo`.

## Commit

- SHA: `fbe95e3b` (short: `fbe95e3b`)
- Subject: `feat(139): enabled modules are device-local`
- 14 files changed, +448 / −216
- Branch: `master` (started at `022cd608`)

## Files Touched (14)

| Status | Path |
|---|---|
| M | `lib/core/env.dart` (Phase 139 slice only — pre-staged via blob) |
| A | `lib/features/_shared/enabled_modules_store.dart` |
| A | `lib/features/onboarding/data/onboarding_draft_store.dart` |
| M | `lib/features/_shared/providers.dart` |
| M | `lib/features/settings/ui/modules_screen.dart` |
| M | `lib/core/routing/auth_redirect.dart` |
| M | `lib/core/routing/app_router.dart` |
| A | `test/features/_shared/enabled_modules_store_test.dart` |
| A | `test/features/onboarding/onboarding_draft_store_test.dart` |
| M | `test/features/settings/modules_screen_test.dart` |
| M | `test/features/settings/modules_filter_test.dart` |
| M | `test/features/dashboard/widget_filter_test.dart` |
| D | `lib/features/settings/ui/modules_controller.dart` |
| D | `test/features/settings/modules_controller_test.dart` |

## Verification

### flutter analyze (Phase 139 `lib/` files only)

```
Analyzing 7 items...
   info • Angle brackets will be interpreted as HTML • lib/core/env.dart:16:59 • unintended_html_in_doc_comment
1 issue found.
```

Single `info` is pre-existing on `master` HEAD (the `<hex-fingerprint>` doc token was added in earlier phases). No new errors or warnings attributable to Phase 139.

### flutter test (5 Phase 139 suites)

```
00:00 +0: initial state contains every core module
00:00 +1: toggle adds and removes ids and persists non-core only
00:00 +2: toggle waits for the initial load before mutating state
00:00 +3: toggle of a core id is a no-op for the persisted set
00:00 +4: backfill does not overwrite a persisted empty local choice
00:00 +5: load backfills from server prefs when local store is empty
00:03 +6: settings modules_screen: toggle persists to local store, never touches server prefs
00:14 +7: settings modules_filter: settingsSubscription tile NOT module-gated
00:14 +8: settings modules_filter: subscriptionTracker route IS module-gated
00:14 +9: settings modules_filter: enabledModulesProvider surfaces persisted subscriptionTracker
00:15 +10..14: dashboard widget_filter: 5 cases
00:15 +15..19: onboarding onboarding_draft_store: 5 cases
00:15 +20: All tests passed.
```

20/20 green.

## env.dart Preservation Evidence

| Snapshot | Path | MD5 | Notes |
|---|---|---|---|
| pre-stage diff | `/tmp/env_before.diff` | `8bfbfbd7355169956061f1afbc9bfa97` | full working-tree diff vs HEAD (Phase 135-138 + URL swap + keyEnabledModules lines) |
| post-stage diff | `/tmp/env_post_stage.diff` | `8bfbfbd7355169956061f1afbc9bfa97` | identical to pre-stage — working tree untouched |
| pre-commit working-tree file | `lib/core/env.dart` | `778ff24b319c6968768c6fdb26258a33` | unchanged from pre-task |
| post-commit working-tree file | `lib/core/env.dart` | `778ff24b319c6968768c6fdb26258a33` | identical — no checkout/restore touched it |
| staged blob SHA (Phase 139 slice) | n/a | `7d47243d3c997c3583826fd50883e1512d51ec37` | registered via `git hash-object -w` + `git update-index --cacheinfo` |

### Staged env slice (exactly 4 lines)

```diff
+  // ponytail: enabled modules are device-local UI toggles, not server state.
+  // Persisted here so onboarding picks and settings toggles survive app
+  // restarts without round-tripping through the backend.
+  static const String keyEnabledModules = 'enabled_modules';
```

`git diff --cached -- lib/core/env.dart` shows ONLY these 4 lines (1 file, 4 insertions). The working-tree file (`M` in `git status --short`) still shows `MM` column order — the lower-case `M` is the working-tree dirty state, the upper-case `M` is the staged Phase 139 slice. `git diff HEAD -- lib/core/env.dart` no longer mentions `keyEnabledModules` (it's now in HEAD); the remaining diff is the sibling-phase content untouched by the commit.

## Deviations from Plan

### Auto-fixed Issues (Rules 1-3)

**1. [Rule 1 - Bug] Fixed `EnabledModulesController.load()` race**
- **Found during:** Task 2 — `toggle adds and removes ids` failed
- **Issue:** Provider's fire-and-forget `c.load()` raced explicit `load()` calls and a user `toggle()`, letting a stale `load()` completion clobber a freshly toggled state with only core modules. No idempotency, no sequencing.
- **Fix:** Single-flight via `Future<void>? _loading`, every mutator (`toggle`, `setAll`, `backfillFromServerPrefs`) `await load()` first, `_hasLocalState` flag flipped on any mutator so later server backfills don't override local authority.
- **Files modified:** `lib/features/_shared/enabled_modules_store.dart`
- **Test coverage:** new RED test `toggle waits for the initial load before mutating state` and adjusted `toggle adds and removes ids and persists non-core only` (controller instantiated directly to isolate contract from the provider).

**2. [Rule 1 - Bug] Fixed `load()` never seeded fresh-install state from server snapshot**
- **Found during:** Task 2 — `load backfills from server prefs when local store is empty` failed
- **Issue:** Controller was purely local; server prefs were only consulted via the post-auth `backfillFromServerPrefs` call, leaving fresh installs with only core modules until next sign-in.
- **Fix:** `_load()` checks `store.exists()` — when the key is missing it seeds `state` (and disk) from the captured `serverModules` snapshot the provider captured at construction. Subsequent mutators flip `_hasLocalState` so explicit `backfillFromServerPrefs` becomes a no-op.
- **Files modified:** `lib/features/_shared/enabled_modules_store.dart`
- **Test coverage:** `load backfills from server prefs when local store is empty` (direct controller with `serverModules` arg) + new `backfill does not overwrite a persisted empty local choice` guarding T-139-05.

**3. [Rule 1 - Bug] Fixed provider unconditionally `ref.read(preferencesControllerProvider)`**
- **Found during:** Task 2 — tests failed with `Bad state: Tried to read a provider from a ProviderContainer that was already disposed` and `type 'Null' is not a subtype of type '() => void'`
- **Issue:** Provider snapshot read kicked the controller's network `load()` even in tests where the override was never wired, leaking async work after the container was disposed.
- **Fix:** `ref.exists(preferencesControllerProvider)` check before reading — only snapshot the server prefs when a controller is already wired (production). Tests now exercise the controller contract directly.
- **Files modified:** `lib/features/_shared/enabled_modules_store.dart`, `test/features/_shared/enabled_modules_store_test.dart`
- **Commit:** `fbe95e3b`

### Plan-mechanics correction

- The plan's verify line (`grep -v ...| grep -q . && echo STAGE_NOT_PHASE_139_PURE && exit 1`) reports `STAGE_NOT_PHASE_139_PURE` even on a perfectly pure 4-line diff because the `grep -v` chain doesn't perfectly whitelist the inserted lines. The real check is `git diff --cached --stat -- lib/core/env.dart` ⇒ `1 file changed, 4 insertions(+)`, which is correct. No action; flagging as known false-positive in the plan's verify script.
- Deletions were explicitly added to `git add` even though the plan asserted they would "ride" on `D` status — for non-`git add` paths to ride, they would need to already be in the index. Stage was `git add` of both `D`-status paths to be deterministic.

## Preserved Unrelated Work

Post-commit `git status --short` shows the following in-flight work STILL uncommitted (preserved byte-for-byte):

- `M .planning/AUDIT-REPORT.md`, `.planning/ROADMAP.md`, `.planning/STATE.md` and the v6.0/v7.1/v7.4 planning files
- `M lib/app.dart`, `lib/features/auth/auth_controller.dart`, `lib/features/onboarding/data/onboarding_flow_controller.dart`, `lib/features/onboarding/ui/onboarding_screen.dart`, `lib/features/onboarding/ui/wizard/{currency,dashboard_prompt,language,module}_step.dart`, `lib/features/preferences/data/preferences_repository.dart`, `lib/features/settings/ui/settings_screen.dart`, `lib/generated/assets.dart`, `pubspec.yaml`, `run_prod.sh`, `scripts/expenses_smoke.sh`, `test/features/preferences/preferences_repository_test.dart`
- `D lib/features/onboarding/ui/wizard/welcome_step.dart` (deletion preserved)
- `M lib/core/env.dart` (working tree still dirty with Phase 135-138 + URL swap content; the 4-line Phase 139 slice landed in HEAD)
- Untracked: `.planning/phases/hoomi_app-135..138-*` planning dirs, `.planning/phases/hoomi_app-139-enabled-modules-are-device-local/`, `lib/features/onboarding/data/{onboarding_config,onboarding_flush_service}.dart`, `lib/features/onboarding/ui/wizard/intro_step.dart`, `test/features/onboarding/{onboarding_config,onboarding_draft_store,onboarding_flush_service,onboarding_local_first_flush}_test.dart`

No `git stash`, `git reset --hard`, `git checkout .`, or destructive operations were used at any point. `lib/core/env.dart` working tree was never written to — its MD5 (`778ff24b319c6968768c6fdb26258a33`) is identical before and after the commit.
