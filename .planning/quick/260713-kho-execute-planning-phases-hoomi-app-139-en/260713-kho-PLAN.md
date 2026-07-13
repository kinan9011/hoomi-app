---
phase: 139
plan: 01
type: execute
wave: 1
depends_on: []
files_modified:
  - lib/core/env.dart
  - lib/features/_shared/enabled_modules_store.dart
  - lib/features/_shared/providers.dart
  - lib/features/onboarding/data/onboarding_draft_store.dart
  - lib/features/settings/ui/modules_screen.dart
  - lib/features/settings/ui/modules_controller.dart (deleted)
  - lib/core/routing/auth_redirect.dart
  - lib/core/routing/app_router.dart
  - test/features/_shared/enabled_modules_store_test.dart
  - test/features/settings/modules_screen_test.dart
  - test/features/settings/modules_filter_test.dart
  - test/features/dashboard/widget_filter_test.dart
  - test/features/onboarding/onboarding_draft_store_test.dart
  - test/features/settings/modules_controller_test.dart (deleted)
autonomous: true
requirements: []
user_setup: []

must_haves:
  truths:
    - Settings `ModulesScreen` toggle writes to local SharedPreferences and never calls `PreferencesRepository.patch`
    - Onboarding `OnboardingDraftStore.save()` mirrors non-core `enabledModules` to `Env.keyEnabledModules`
    - `auth_redirect._moduleRedirect` waits on `EnabledModulesController.loaded`, not `PreferencesController.loaded`
    - All five Phase 139 test suites pass; `flutter analyze` reports zero NEW errors/warnings vs master HEAD
  artifacts:
    - path: lib/features/_shared/enabled_modules_store.dart
      provides: "Device-local SharedPreferences store + StateNotifier for enabled modules"
    - path: test/features/_shared/enabled_modules_store_test.dart
      provides: "Store/controller tests (initial core, toggle persistence, core-skip, backfill)"
    - path: test/features/settings/modules_screen_test.dart
      provides: "Settings toggle never hits PreferencesRepository.patch"
    - path: test/features/settings/modules_filter_test.dart
      provides: "Override uses enabledModulesControllerProvider"
    - path: test/features/dashboard/widget_filter_test.dart
      provides: "Override uses enabledModulesControllerProvider"
    - path: test/features/onboarding/onboarding_draft_store_test.dart
      provides: "Mirror to keyEnabledModules assertions"
  key_links:
    - from: lib/features/_shared/providers.dart
      to: enabledModulesControllerProvider
      via: "ref.watch pass-through"
      pattern: "ref\\.watch\\(enabledModulesControllerProvider\\)"
    - from: lib/features/settings/ui/modules_screen.dart
      to: enabledModulesControllerProvider.notifier
      via: "toggle() call"
      pattern: "ref\\.read\\(enabledModulesControllerProvider\\.notifier\\)\\.toggle"
    - from: lib/core/routing/auth_redirect.dart
      to: EnabledModulesController.loaded
      via: "gating flag in _moduleRedirect"
      pattern: "notifier\\.loaded"
    - from: lib/features/onboarding/data/onboarding_draft_store.dart
      to: Env.keyEnabledModules
      via: "setStringList mirror on save"
      pattern: "sp\\.setStringList\\(Env\\.keyEnabledModules"
---

<objective>
Finish, verify, and commit Phase 139: enabled modules become device-local state instead of server-round-tripped preferences.

The bulk of the change is already on disk in the working tree — `ModulesScreen` no longer debounces a server PATCH, a new `EnabledModulesStore` + `EnabledModulesController` own the local SharedPreferences key, and `OnboardingDraftStore.save()` mirrors non-core module picks into that key. This plan verifies what's on disk, isolates the Phase 139 slice from sibling phases (135/136/137/138 changes that share `env.dart`), runs the verification gates, and commits only Phase 139 artifacts.

Purpose: ship the canonical 139-PLAN.md without rolling the unrelated in-flight v7.5.1-phase work (Phases 135–138 onboarding local-first flush) into the same commit, and without reverting anything the user already has staged.

Output: one `feat(139): enabled modules are device-local` commit containing exactly the Phase 139 file set, with `flutter analyze` clean against `master` HEAD and the five named test files green.
</objective>

<execution_context>
@/home/kinan/.config/opencode/get-shit-done/workflows/execute-plan.md
@/home/kinan/.config/opencode/get-shit-done/templates/summary.md
</execution_context>

<context>
@.planning/phases/hoomi_app-139-enabled-modules-are-device-local/139-PLAN.md   — canonical scope; treat as locked
@.planning/STATE.md                                                            — milestone v7.5.1 status (unrelated to this commit)
@.planning/quick/260713-kho-execute-planning-phases-hoomi-app-139-en/260713-kho-PLAN.md — THIS plan
</context>

<interfaces>

From canonical 139-PLAN.md (already implemented in working tree):

```dart
// lib/core/env.dart
static const String keyEnabledModules = 'enabled_modules';

// lib/features/_shared/enabled_modules_store.dart
class EnabledModulesStore {
  Future<Set<String>> read();     // SharedPreferences.getStringList(keyEnabledModules) → Set
  Future<void> write(Set<String> ids); // sorted list, SharedPreferences
}
final enabledModulesStoreProvider = Provider<EnabledModulesStore>(...);

class EnabledModulesController extends StateNotifier<Set<String>> {
  bool loaded = false;
  Future<void> load();            // reads store + sets loaded=true
  Future<void> backfillFromServerPrefs(Iterable<String> fromServer); // one-shot, optional
  Future<void> toggle(String id);
  Future<void> setAll(Iterable<String> ids);
}
final enabledModulesControllerProvider =
    StateNotifierProvider<EnabledModulesController, Set<String>>(...); // kicks load() on build
```

From canonical plan, scope-confirmation rules:
- `enabledModulesProvider` must remain `Provider<Set<String>>` with the SAME shape (consumers: `module_drawer`, `dashboard_screen`, route guards). Provider rewires to pass through the controller.
- Route guard `_moduleRedirect` must gate on `notifier.loaded`, not `preferencesControllerProvider.notifier.loaded`.
- `onboarding_draft_store.save()` must mirror non-core `enabledModules` to `Env.keyEnabledModules` even before the user signs in.

Out-of-scope (per 139-PLAN.md): server still receives `enabledModules` in onboarding-draft PATCH (harmless); pre-existing `module_drawer_test` failures on master are not this phase's problem.
</interfaces>

<tasks>

<task type="auto">
  <name>Task 1: Verify Phase 139 implementation and isolate env.dart from sibling-phase changes</name>
  <files>lib/core/env.dart</files>
  <action>
Read every Phase 139 file in the working tree (`git diff HEAD --` plus the untracked ones listed in `<interfaces>`). Confirm each line of the canonical 139-PLAN.md scope is present and correct:

1. `Env.keyEnabledModules = 'enabled_modules'` exists in `lib/core/env.dart` (with the explanatory comment).
2. `lib/features/_shared/enabled_modules_store.dart` exposes `EnabledModulesStore` + `EnabledModulesController` with `load()`, `toggle()`, `setAll(Iterable<String>)`, `loaded` flag, `backfillFromServerPrefs`, and that core modules are never persisted.
3. `lib/features/_shared/providers.dart` rewires `enabledModulesProvider` to `ref.watch(enabledModulesControllerProvider)`.
4. `lib/features/settings/ui/modules_screen.dart` calls `ref.read(enabledModulesControllerProvider.notifier).toggle(module.id)`.
5. `lib/features/onboarding/data/onboarding_draft_store.dart.save()` writes non-core `enabledModules` to `Env.keyEnabledModules` on every save.
6. `lib/core/routing/auth_redirect.dart._moduleRedirect` gates on `ref.read(enabledModulesControllerProvider.notifier).loaded`.
7. `lib/core/routing/app_router.dart` `ponytail:` comment references the local SharedPreferences load instead of `preferencesControllerProvider`.
8. `lib/features/settings/ui/modules_controller.dart` and `test/features/settings/modules_controller_test.dart` are deleted (status `D`).
9. The four Phase 139 test files override `enabledModulesControllerProvider` (not `preferencesControllerProvider`) and assert the right behaviour.

Then stage ONLY the Phase 139 slice of `lib/core/env.dart` — without touching the working tree, which must remain byte-for-byte unchanged (the file is currently a mix of Phase 135 (`onboardingIntroSlides`, `enableOnboarding*Step`, `onboardingFunctionalStepOrder`), Phase 136/137 (`keyOnboardingDraft`), and Phase 139 (`keyEnabledModules` + comment), plus an unrelated `defaultBaseUrl` URL swap). Use low-level git plumbing so the staging area holds the file as it should look ONCE Phase 139 is committed (i.e. `HEAD` content + the `keyEnabledModules` addition only), while the working tree keeps all sibling-phase dirty work intact:

```bash
# Build the staged content: HEAD's env.dart with the Phase 139 constant + comment inserted
# after the existing `keyOnboardingComplete` line. DO NOT touch the working tree.
git show HEAD:lib/core/env.dart > /tmp/env_139_staged.dart
# Insert the Phase 139 constant + comment after `keyOnboardingComplete = 'onboarding_complete';`
# using Edit tool against /tmp/env_139_staged.dart (working-tree file is untouched).
# Then register the blob in git's object database and add it to the index.

BLOB=$(git hash-object -w /tmp/env_139_staged.dart)
git update-index --add --cacheinfo 100644,"$BLOB",lib/core/env.dart
rm -f /tmp/env_139_staged.dart
```

After this:
- `git diff HEAD -- lib/core/env.dart` is UNCHANGED (still shows Phase 135-138 + URL diff + keyEnabledModules living in the working tree, exactly as before).
- `git diff --cached -- lib/core/env.dart` shows ONLY the inserted `keyEnabledModules` constant + comment — i.e. the precise Phase 139 slice that will be committed.

The working tree file `lib/core/env.dart` is NEVER written to, never `git checkout`'d, never `git stash`'d. If `git diff --cached -- lib/core/env.dart` shows anything else (Phase 135-138 lines, the URL swap, etc.), fix the staged content — but DO NOT touch the working tree.

All OTHER Phase 139 files already in the working tree are clean — accept them as-is. Do not rewrite tests or controllers unless they are broken.

Forbidden operations across all tasks: `git stash`, `git stash pop`, `git reset --hard`, `git checkout .`, `git checkout HEAD -- lib/core/env.dart`, `Edit` / `Write` against `lib/core/env.dart` directly. All Phase 139 staging for `env.dart` flows through `git hash-object` + `git update-index --cacheinfo` only.
</action>

<verify>
<automated>git diff --cached -- lib/core/env.dart | grep -vE '^\+\+\+|^---|^@@|^index|^diff ' | grep -cE 'keyEnabledModules|ponytail: enabled modules' | grep -v '^0$' && echo stage_diff_present ; git diff --cached -- lib/core/env.dart | grep -vE '^\+\+\+|^---|^@@|^index|^diff ' | grep -vE '^\+.*keyEnabledModules|^\+.*ponytail: enabled modules|^\+.*Persisted here|^ |^-|^\+\+\+|^---|^@@|^index|^diff ' | grep -q . && echo STAGE_NOT_PHASE_139_PURE && exit 1 ; git diff --cached --stat -- lib/core/env.dart</automated>
<automated>git diff HEAD -- lib/core/env.dart > /tmp/env_before.diff && wc -l /tmp/env_before.diff ; md5sum /tmp/env_before.diff</automated>
<automated>ls -1 lib/features/_shared/enabled_modules_store.dart lib/features/onboarding/data/onboarding_draft_store.dart test/features/_shared/enabled_modules_store_test.dart test/features/onboarding/onboarding_draft_store_test.dart 2>/dev/null | wc -l ; test $(ls -1 lib/features/_shared/enabled_modules_store.dart lib/features/onboarding/data/onboarding_draft_store.dart test/features/_shared/enabled_modules_store_test.dart test/features/onboarding/onboarding_draft_store_test.dart 2>/dev/null | wc -l) -eq 4 && echo phase139_files_present</automated>
</verify>
<done>
Every line item 1-9 above passes. `git diff --cached -- lib/core/env.dart` shows ONLY the inserted `keyEnabledModules` constant and its comment (no Phase 135-138 lines, no URL swap). `git diff HEAD -- lib/core/env.dart` is byte-for-byte unchanged from before Task 1 ran (capture the md5 for the post-commit comparison in Task 3). All four Phase 139 new files exist on disk. `lib/features/settings/ui/modules_controller.dart` and `test/features/settings/modules_controller_test.dart` are deleted (status `D`).
</done>
</task>

<task type="auto">
  <name>Task 2: Run flutter analyze and the five Phase 139 test suites</name>
  <files>test/features/_shared/enabled_modules_store_test.dart, test/features/settings/modules_screen_test.dart, test/features/settings/modules_filter_test.dart, test/features/dashboard/widget_filter_test.dart, test/features/onboarding/onboarding_draft_store_test.dart</files>
  <action>
Run verification gates in this order. First gate: `flutter analyze --no-pub lib/core/env.dart lib/features/_shared/enabled_modules_store.dart lib/features/_shared/providers.dart lib/features/onboarding/data/onboarding_draft_store.dart lib/features/settings/ui/modules_screen.dart lib/core/routing/auth_redirect.dart lib/core/routing/app_router.dart`. The expected outcome is zero NEW issues introduced by Phase 139 — analyzer can show pre-existing warnings on neighbouring files, those are not this phase's concern. If any `error` or `warning` line is attributable to a Phase 139 file, fix the file (do NOT suppress with `// ignore:` unless the warning is also present on `master` HEAD — to baseline-check, run `git show HEAD:lib/core/env.dart > /tmp/head_env.dart && diff <(flutter analyze /tmp/head_env.dart 2>&1) <(flutter analyze lib/core/env.dart 2>&1)` for env.dart specifically; for other Phase 139 files, use `git show HEAD:<path>` to inspect HEAD content without stashing the working tree). NEVER use `git stash` — the dirty working tree is the whole point.

Second gate: run only the five Phase 139 test files (this is fast and isolates failures from pre-existing broken modules like the drawer test):

```bash
flutter test --no-pub \
  test/features/_shared/enabled_modules_store_test.dart \
  test/features/settings/modules_screen_test.dart \
  test/features/settings/modules_filter_test.dart \
  test/features/dashboard/widget_filter_test.dart \
  test/features/onboarding/onboarding_draft_store_test.dart
```

All five suites must pass. If a Phase 139 test fails, debug with the local code in `lib/features/` — DO NOT touch Phase 135-138 source. If `modules_controller_test.dart` deletion broke anything (it was deleted in master already? verify with `git ls-files --error-unmatch test/features/settings/modules_controller_test.dart`), undo the deletion and stop — that means someone external reverted it; report the conflict and DO NOT commit.

Third gate: confirm `pubspec.yaml` and `lib/generated/assets.dart` have no Phase 139-specific changes. `pubspec.yaml` only touches Phase 139 if `shared_preferences` was newly added — but it already exists from prior phases, so no diff is expected. If `pubspec.yaml` shows diffs unrelated to Phase 139, do NOT stage it. Same for `lib/generated/assets.dart` and `lib/generated/...`.
</action>
<verify>
<automated>flutter test --no-pub test/features/_shared/enabled_modules_store_test.dart test/features/settings/modules_screen_test.dart test/features/settings/modules_filter_test.dart test/features/dashboard/widget_filter_test.dart test/features/onboarding/onboarding_draft_store_test.dart 2>&1 | tail -25</automated>
</verify>
<done>
`flutter analyze` on the seven Phase 139 `lib/` files reports no new errors/warnings versus `master` HEAD; the five Phase 139 test suites all pass green; no test infrastructure files were modified.
</done>
</task>

<task type="auto">
  <name>Task 3: Stage and commit only Phase 139 files; preserve all other uncommitted work</name>
  <files>.planning/phases/hoomi_app-139-enabled-modules-are-device-local/139-PLAN.md (note in commit body only, not staged)</files>
  <action>
Use `git status --short` to enumerate current working tree state. Build the commit with EXACTLY these paths:

Staged-add (untracked → tracked):
- `lib/features/_shared/enabled_modules_store.dart`
- `lib/features/onboarding/data/onboarding_draft_store.dart`         (Phase 139 owns this file; the file also serves Phase 137, but adding it as a new file under Phase 139 is correct because Phase 139 introduced the mirroring edit that made it land)
- `test/features/_shared/enabled_modules_store_test.dart`
- `test/features/onboarding/onboarding_draft_store_test.dart`

Staged-modify (already tracked, modified):
- `lib/features/_shared/providers.dart`
- `lib/features/settings/ui/modules_screen.dart`
- `lib/core/routing/auth_redirect.dart`
- `lib/core/routing/app_router.dart`
- `test/features/dashboard/widget_filter_test.dart`
- `test/features/settings/modules_filter_test.dart`
- `test/features/settings/modules_screen_test.dart`

Pre-staged in Task 1 via `git update-index --cacheinfo` (do NOT re-stage this path here):
- `lib/core/env.dart` — index already holds the Phase-139-pure slice (HEAD content + `keyEnabledModules`); working-tree file is still the dirty multi-phase mix and must stay that way. NEVER run `git add lib/core/env.dart` after Task 1 — that would replace the index blob with the dirty working-tree content and stage all the Phase 135-138 lines too.

Staged-delete (already tracked, status `D`):
- `lib/features/settings/ui/modules_controller.dart`
- `test/features/settings/modules_controller_test.dart`

Run the staging commands (one shell pipeline, deterministic order):

```bash
git add \
  lib/features/_shared/enabled_modules_store.dart \
  lib/features/onboarding/data/onboarding_draft_store.dart \
  test/features/_shared/enabled_modules_store_test.dart \
  test/features/onboarding/onboarding_draft_store_test.dart \
  lib/features/_shared/providers.dart \
  lib/features/settings/ui/modules_screen.dart \
  lib/core/routing/auth_redirect.dart \
  lib/core/routing/app_router.dart \
  test/features/dashboard/widget_filter_test.dart \
  test/features/settings/modules_filter_test.dart \
  test/features/settings/modules_screen_test.dart
# lib/features/settings/ui/modules_controller.dart and
# test/features/settings/modules_controller_test.dart are already status `D`,
# so the deletion rides into the commit automatically.
# Do NOT touch lib/core/env.dart — index is already correct from Task 1.

git status --short   # sanity: Phase 139 paths listed above appear under
                     #        the `A` / `M` / `D` columns; lib/core/env.dart
                     #        stays as `M` (working-tree dirty), no `A`/`M`
                     #        column change for it.
```

Commit message:

```
feat(139): enabled modules are device-local

Module enable/disable moves from a server-PATCHed PreferencesController
field to a SharedPreferences-backed EnabledModulesController. The
settings page toggles and onboarding wizard picks now persist on the
device only; the server no longer owns enabledModules.

* lib/core/env.dart: add Env.keyEnabledModules constant
* lib/features/_shared/enabled_modules_store.dart: new store +
  StateNotifier (core modules skipped from disk)
* lib/features/_shared/providers.dart: enabledModulesProvider passes
  through enabledModulesControllerProvider
* lib/features/settings/ui/modules_screen.dart: onToggle calls the
  controller notifier directly (no debounce, no PATCH)
* lib/features/onboarding/data/onboarding_draft_store.dart: save()
  mirrors non-core enabledModules to Env.keyEnabledModules so wizard
  picks land even when sign-in never completes
* lib/core/routing/auth_redirect.dart: _moduleRedirect gates on the
  new controller's loaded flag
* lib/core/routing/app_router.dart: refresh-listener comment reflects
  the local-load gating
* tests: enabled_modules_store, modules_screen, modules_filter,
  widget_filter, onboarding_draft_store (override swap)
* delete server-PATCH modules_controller and its test

Out of scope (unchanged): server still receives enabledModules in
onboarding-draft PATCH (harmless); pre-existing module_drawer_test
failures on master.
```

After commit, run `git status --short` and confirm:
- ALL the Phase 139 paths above are gone from working tree (in HEAD now) — EXCEPT `lib/core/env.dart`, which must STILL appear as `M` (working-tree dirty, with all of its pre-existing Phase 135-138 + URL swap + `keyEnabledModules` deltas). Compare `git diff HEAD -- lib/core/env.dart` against the md5 captured in Task 1's verify step: same md5 → working tree was preserved. The committed env.dart (HEAD) now contains `keyEnabledModules`, so `git diff HEAD -- lib/core/env.dart` should show Phase 135-138 + URL swap ONLY (one fewer diff line than before Task 1, the `keyEnabledModules` insertion is now in HEAD).
- Every other path that was uncommitted BEFORE this task (e.g. `.planning/ROADMAP.md`, `lib/app.dart`, `lib/features/onboarding/ui/wizard/welcome_step.dart` deletion, `lib/features/settings/ui/settings_screen.dart`, `test/features/preferences/preferences_repository_test.dart`, etc.) is STILL in the working tree.
- New untracked files (`lib/features/onboarding/data/onboarding_config.dart`, `lib/features/onboarding/data/onboarding_flush_service.dart`, `lib/features/onboarding/ui/wizard/intro_step.dart`, `test/features/onboarding/onboarding_config_test.dart`, `test/features/onboarding/onboarding_flush_service_test.dart`, `test/features/onboarding/onboarding_local_first_flush_test.dart`, and the v7.5.1 phase planning dirs) are STILL untracked.

If anything is wrong, fix with `git reset HEAD -- <file>` to unstage (e.g. `git reset HEAD -- lib/core/env.dart` to drop our cacheinfo blob), or `git checkout -- <file>` to restore. NEVER use `git stash`, `git reset --hard`, or `git checkout .`.
</action>
<verify>
<automated>git status --short ; echo '---LOG---' ; git log -1 --oneline ; echo '---ENV_DIFF_PRESERVED---' ; git diff HEAD -- lib/core/env.dart | grep -vE '^\+\+\+|^---|^@@|^index|^diff ' | grep -cE 'ponytail: enabled modules|keyEnabledModules' ; echo '(should be 0 — keyEnabledModules is now in HEAD so no diff line for it)'</automated>
</verify>
<done>
One new commit on the current branch with message starting `feat(139):` containing exactly the 14 paths listed above. `git status --short` still shows all Phase 135-138 / unrelated uncommitted work (drawer/flush/config/intro step tests etc.) untouched. `lib/core/env.dart` STILL appears as `M` in `git status --short` (working-tree preserved byte-for-byte) and `git diff HEAD -- lib/core/env.dart` no longer mentions `keyEnabledModules` because that line is now in HEAD; only the original Phase 135-138 + URL swap diffs remain as unstaged changes.
</done>
</task>

</tasks>

<threat_model>
## Trust Boundaries

| Boundary | Description |
|----------|-------------|
| Settings UI → Local SharedPreferences | Replaces the prior Settings UI → server (PATCH /preferences) write path. Untrusted toggle events land here now. |
| Onboarding wizard → Local SharedPreferences | Wizard picks land in the local module store before sign-in completes. |

## STRIDE Threat Register

| Threat ID | Category | Component | Disposition | Mitigation Plan |
|-----------|----------|-----------|-------------|-----------------|
| T-139-01 | T (Tampering) | `ModulesScreen.onToggle` → `EnabledModulesController.toggle` | mitigate | Core-module ids are forced into the in-memory set on construction; `_optional()` filter strips them from disk so a corrupted store cannot accidentally disable a core module. |
| T-139-02 | R (Repudiation) | `OnboardingDraftStore.save` swallows errors | accept | A failed draft save must NOT block onboarding completion (per PLAN §Cleanup); failure logged via `printLog` for forensic review. |
| T-139-03 | I (Information Disclosure) | Local `enabled_modules` key | accept | Module ids are non-sensitive UI preferences; same exposure as any SharedPreferences entry; existing OS-level app sandbox is the trust boundary. |
| T-139-04 | D (Denial of Service) | `load()` fails (SharedPreferences missing) | mitigate | `EnabledModulesStore.read/write` wrap exceptions and return safe defaults (`<String>{}`/`void`); `notifier.loaded` is set on the same path the controller takes, so the route guard can never deadlock on a missing store. |
| T-139-05 | E (Elevation of Privilege) | Backfill from server prefs (`backfillFromServerPrefs`) | accept | Best-effort, one-time; only ADDS optional ids (never removes). Caller controls invocation. No privilege boundary crossed. |
</threat_model>

<verification>
- `flutter analyze` clean for the seven Phase 139 `lib/` files (no new errors vs `master` HEAD).
- `flutter test` passes for: `enabled_modules_store_test`, `modules_screen_test`, `modules_filter_test`, `widget_filter_test`, `onboarding_draft_store_test`.
- Single `feat(139):` commit containing the 14 paths listed in Task 3 (4 new, 7 modified via `git add`, 2 deletions riding on `D` status, plus `lib/core/env.dart` pre-staged via `git hash-object` + `git update-index --cacheinfo` in Task 1).
- After commit, `lib/core/env.dart` working tree is byte-identical to its pre-Task-1 state (the entire dirty file is still unstaged, including `keyEnabledModules` which lives in both the working tree and the new HEAD commit; the only diff against HEAD is the Phase 135-138 + URL swap portion).
- `git status --short` after commit shows Phase 135-138 / unrelated in-flight work still uncommitted.
</verification>

<success_criteria>
Canonical `139-PLAN.md` is fully executed: `ModulesScreen` never calls server preferences, `OnboardingDraftStore` mirrors non-core modules to a device-local SharedPreferences key, the route guard waits on the new controller's load, and the existing consumers (`enabledModulesProvider`, drawer, dashboard, route guards) work unchanged. One atomic commit on the current branch. No unrelated in-flight work was erased, and `lib/core/env.dart` working tree is preserved byte-for-byte via `git hash-object` + `git update-index --cacheinfo` rather than via a destructive `git checkout`/`git stash`/`Edit` step.
</success_criteria>

<output>
After completion, create `.planning/quick/260713-kho-execute-planning-phases-hoomi-app-139-en/260713-kho-SUMMARY.md` recording: commit SHA, files touched, test output tail, the `git hash-object` blob SHA used for the staged `env.dart`, pre/post-commit md5 of `git diff HEAD -- lib/core/env.dart` (proving working-tree preservation), and confirmation that unrelated in-flight work (Phases 135-138 + the audit/roadmap/state housekeeping changes) was preserved.
</output>
