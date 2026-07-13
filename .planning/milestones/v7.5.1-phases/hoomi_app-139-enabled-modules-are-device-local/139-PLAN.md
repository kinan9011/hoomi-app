# Phase 139 Plan: Enabled modules are device-local state

**Goal:** Module enable/disable is purely a device-local UI preference.
Settings page toggles and onboarding wizard picks persist on the device and
never round-trip through the server. Server-side `enabledModules` is no
longer consulted by the app.

## Bug

- Settings `ModulesScreen` toggle routed through
  `modulesControllerProvider.toggle()` → `preferencesControllerProvider.patch()`
  → server PATCH on every debounce. User requirement: app-local toggle only.
- App "forgets" onboarding module picks: wizard saved picks to a local draft,
  draft was PATCHed to server on sign-in, then the next `PreferencesController.load()`
  overwrote local state with whatever the server returned (often stale or empty).

## Approach

Single source of truth: a SharedPreferences-backed `EnabledModulesController`
in `lib/features/_shared/enabled_modules_store.dart`. Every consumer
(`enabledModulesProvider`, the settings page, the wizard) reads/writes it.
`enabledModulesProvider` is now a thin pass-through over the controller so
existing consumers (`module_drawer`, `dashboard_screen`, route guards, etc.)
need no changes.

One-time backfill: on first `load()` after install, if the local store is
empty, copy `enabledModules` from `PreferencesController` once and persist
it. Best-effort — errors are swallowed so a missing controller override
doesn't block the controller from becoming "loaded".

The route guard in `auth_redirect._moduleRedirect` switches from gating on
`preferencesControllerProvider.loaded` to gating on the new
`EnabledModulesController.loaded` flag.

## Tasks

1. **env.dart** — add `Env.keyEnabledModules = 'enabled_modules'`.
2. **`lib/features/_shared/enabled_modules_store.dart` (new)** —
   `EnabledModulesStore` (SharedPreferences `StringList` read/write) +
   `EnabledModulesController extends StateNotifier<Set<String>>` with
   `load()`, `toggle(id)`, `setAll(ids)`, and a `loaded` flag.
3. **`lib/features/_shared/providers.dart`** — `enabledModulesProvider` now
   reads from `enabledModulesControllerProvider` (same `Set<String>` shape).
4. **`lib/features/settings/ui/modules_screen.dart`** — `onToggle` calls
   `ref.read(enabledModulesControllerProvider.notifier).toggle(id)` directly.
5. **`lib/features/onboarding/data/onboarding_draft_store.dart`** — `save()`
   also writes non-core `enabledModules` to `Env.keyEnabledModules` so the
   wizard's picks land in the local module store even if sign-in never
   completes.
6. **`lib/core/routing/auth_redirect.dart`** — `_moduleRedirect` gates on
   `EnabledModulesController.loaded`, not `PreferencesController.loaded`.
7. **`lib/core/routing/app_router.dart`** — update stale `ponytail:` comment
   to reflect the new local-load gating.

## Cleanup

- Delete `lib/features/settings/ui/modules_controller.dart`
  (server-PATCH/debounce controller — no longer needed).
- Delete `test/features/settings/modules_controller_test.dart` (covered by
  the new `enabled_modules_store_test.dart` and `modules_screen_test.dart`).

## Tests

- `test/features/_shared/enabled_modules_store_test.dart` (new) — initial
  state has core modules, `toggle` persists, core ids skipped from disk,
  backfill from server prefs works.
- `test/features/settings/modules_screen_test.dart` — toggle updates
  `enabledModulesProvider` + local store, **never** calls
  `PreferencesRepository.patch`.
- `test/features/settings/modules_filter_test.dart` — update the existing
  test to override `enabledModulesControllerProvider` instead of
  `preferencesControllerProvider`.
- `test/features/dashboard/widget_filter_test.dart` — same override swap.
- `test/features/onboarding/onboarding_draft_store_test.dart` — assert
  `save()` mirrors non-core `enabledModules` to `Env.keyEnabledModules`.

## Out of scope

- Server still receives `enabledModules` in the onboarding-draft PATCH
  (harmless — server may store or ignore it; local store is authoritative).
- The "Pantry" / "Shopping" / etc. drawer entries that already fail in
  `module_drawer_test.dart` on master — pre-existing, unrelated.

## Files touched

```
lib/core/env.dart                                          (key constant)
lib/features/_shared/enabled_modules_store.dart             (new)
lib/features/_shared/providers.dart                         (rewire)
lib/features/settings/ui/modules_screen.dart                (call new notifier)
lib/features/settings/ui/modules_controller.dart            (deleted)
lib/features/onboarding/data/onboarding_draft_store.dart    (mirror enabledModules)
lib/core/routing/auth_redirect.dart                         (gate on local loaded)
lib/core/routing/app_router.dart                            (comment update)
test/features/_shared/enabled_modules_store_test.dart       (new)
test/features/settings/modules_screen_test.dart             (rewritten)
test/features/settings/modules_filter_test.dart             (override swap)
test/features/dashboard/widget_filter_test.dart             (override swap)
test/features/onboarding/onboarding_draft_store_test.dart   (new assertions)
test/features/settings/modules_controller_test.dart         (deleted)
```