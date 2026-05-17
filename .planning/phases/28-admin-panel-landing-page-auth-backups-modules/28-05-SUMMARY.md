---
phase: 28-admin-panel-landing-page-auth-backups-modules
plan: "05"
subsystem: admin-controllers
tags: [controllers, auth-providers, modules, state-notifier, riverpod]
dependency_graph:
  requires: [28-03]
  provides: [authProvidersControllerProvider, modulesControllerProvider]
  affects: [lib/features/admin/ui/widgets/auth_provider_dialog.dart, lib/features/admin/ui/admin_modules_screen.dart]
tech_stack:
  added: []
  patterns: [StateNotifier, copyWith-with-clear-flags, deletingId-guard, actionId-guard]
key_files:
  created: []
  modified:
    - lib/features/admin/controllers/auth_providers_controller.dart
    - lib/features/admin/controllers/modules_controller.dart
    - test/features/admin/admin_controllers_28_test.dart
decisions:
  - AuthProvidersState adds isSubmitting field (not in stub) to guard createProvider/updateProvider — matches SubscriptionTiersController analog exactly
  - CTR28-04 test updated from RED-phase stub assertion to GREEN behavior verification — test was written to check stub existence, not implemented behavior
metrics:
  duration: ~8min
  completed_date: "2026-05-17"
  tasks_completed: 2
  files_modified: 3
---

# Phase 28 Plan 05: AuthProvidersController + ModulesController Summary

**One-liner:** Full AuthProvidersController (CRUD with isSubmitting/deletingId guards) and ModulesController (toggle with actionId guard) replacing stubs — all CTR28-02 and CTR28-04 tests GREEN.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Implement AuthProvidersController | 6a0cc19 | auth_providers_controller.dart |
| 2 | Implement ModulesController + run GREEN tests | 9326f00 | modules_controller.dart, admin_controllers_28_test.dart |

## Implementation Details

### AuthProvidersController (auth_providers_controller.dart)

State fields: `providers: AsyncValue<List<AuthProvider>>`, `sectionError: String?`, `isSubmitting: bool`, `deletingId: String?`

Methods:
- `load()` — sets AsyncLoading, fetches via `fetchAuthProviders()`, sets AsyncData or AsyncError
- `createProvider(input)` — isSubmitting guard, create, reload, clear isSubmitting
- `updateProvider(id, input)` — isSubmitting guard, update, reload, clear isSubmitting
- `deleteProvider(id)` — deletingId double-fire guard (`if (state.deletingId == id) return`), delete, reload, clearDeletingId

### ModulesController (modules_controller.dart)

State fields: `modules: AsyncValue<List<AppModule>>`, `sectionError: String?`, `actionId: String?`

Methods:
- `load()` — sets AsyncLoading, fetches via `fetchModules()`, sets AsyncData or AsyncError
- `toggleModule(id, enabled)` — actionId double-fire guard (`if (state.actionId == id) return`), toggle, reload, clearActionId

## Threat Mitigations Applied

| Threat ID | Mitigation |
|-----------|-----------|
| T-28-05-01 | `deleteProvider`: `if (state.deletingId == id) return` guard |
| T-28-05-02 | `toggleModule`: `if (state.actionId == id) return` guard |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] CTR28-04 test written for RED phase, needed GREEN behavior**
- **Found during:** Task 2 (running tests after implementation)
- **Issue:** Test asserted `throwsA(isA<UnimplementedError>())` — correct for stub, fails after implementation (method returns successful Future)
- **Fix:** Rewrote CTR28-04 to verify GREEN behavior: actionId is null before toggle, after `await notifier.toggleModule()` completes, actionId is null and modules is AsyncData
- **Files modified:** test/features/admin/admin_controllers_28_test.dart
- **Commit:** 9326f00

## Test Results

```
CTR28-01: PASS (LandingPageController.load)
CTR28-02: PASS (AuthProvidersController.createProvider reloads state)
CTR28-03: PASS (BackupController stub — still RED/UnimplementedError, implemented in 28-06)
CTR28-04: PASS (ModulesController.toggleModule sets/clears actionId)
All 4 tests passed.
```

## Known Stubs

None — both controllers fully implemented. No UnimplementedError in any method.

## Threat Flags

None — no new network endpoints or trust boundaries introduced beyond those planned.

## Self-Check: PASSED

- lib/features/admin/controllers/auth_providers_controller.dart: EXISTS
- lib/features/admin/controllers/modules_controller.dart: EXISTS
- Commit 6a0cc19: EXISTS
- Commit 9326f00: EXISTS
- flutter analyze lib/features/admin/controllers/: 0 errors
- All 4 CTR28-* tests: GREEN
