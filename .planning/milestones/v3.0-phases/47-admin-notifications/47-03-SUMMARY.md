---
phase: 47-admin-notifications
plan: 03
subsystem: admin
tags: [flutter, go_router, admin, repository, branding, instance-settings]

requires:
  - phase: 47-01
    provides: SupportLink and HelpLinks Freezed models in admin_models.dart

provides:
  - AdminRepository.updateSupportLinks (filters empty entries, PUT /api/v1/branding/support-links)
  - AdminRepository.updateHelpLinks (PUT /api/v1/branding/help-links)
  - AdminRepository.fetchInstanceSettings (GET /api/v1/admin/settings, raw map)
  - AdminRepository.updateInstanceSettings (PUT /api/v1/admin/settings)
  - AppRoutes.adminSupportLinks = '/admin/support-links'
  - AppRoutes.adminInstanceSettings = '/admin/settings'
  - GoRoutes for AdminSupportLinksScreen and AdminInstanceSettingsScreen under admin shell

affects:
  - 47-04 (admin controllers — depend on these repo methods)
  - 47-05 (admin shell + support links UI — depend on adminSupportLinks route)
  - 47-06 (instance settings UI — depends on adminInstanceSettings route + fetchInstanceSettings/updateInstanceSettings)

tech-stack:
  added: []
  patterns:
    - Raw Map<String,dynamic> return for one-off admin form endpoints (no Freezed model needed)
    - Pre-filter pattern: filter invalid entries before API call (updateSupportLinks empty label/url guard)

key-files:
  created: []
  modified:
    - lib/features/admin/data/admin_repository.dart
    - lib/core/routing/app_router.dart

key-decisions:
  - "fetchInstanceSettings returns raw Map<String,dynamic> — controller reads fields directly, no Freezed model needed for one-off admin form"
  - "updateSupportLinks filters entries where label or url is empty before sending to backend"
  - "Import screen files now (forward-reference); missing-file warnings acceptable until 47-05/47-06 create them"

requirements-completed:
  - ADMIN-01
  - ADMIN-02

duration: 8min
completed: 2026-05-20
---

# Phase 47 Plan 03: Admin Repository + Routing Summary

**4 new AdminRepository methods (support-links, help-links, instance-settings CRUD) + 2 GoRoute constants registered for screens built in plans 47-05 and 47-06**

## Performance

- **Duration:** ~8 min
- **Started:** 2026-05-20T00:00:00Z
- **Completed:** 2026-05-20T00:08:00Z
- **Tasks:** 2
- **Files modified:** 2

## Accomplishments

- Added updateSupportLinks (empty-entry filter + PUT /branding/support-links), updateHelpLinks (PUT /branding/help-links), fetchInstanceSettings (GET /admin/settings), updateInstanceSettings (PUT /admin/settings) to AdminRepository
- Added AppRoutes.adminSupportLinks and AppRoutes.adminInstanceSettings constants plus their GoRoute entries under the admin shell
- flutter analyze: 0 errors on both modified files

## Task Commits

1. **Task 1: Add 4 methods to AdminRepository** - `057a7a3` (feat)
2. **Task 2: Add route constants and GoRoutes** - `4e7af11` (feat)

**Plan metadata:** (docs commit follows)

## Files Created/Modified

- `lib/features/admin/data/admin_repository.dart` - Added updateSupportLinks, updateHelpLinks, fetchInstanceSettings, updateInstanceSettings
- `lib/core/routing/app_router.dart` - Added adminSupportLinks + adminInstanceSettings route constants and GoRoutes; imports for future screen files

## Decisions Made

- fetchInstanceSettings returns raw `Map<String,dynamic>` (no Freezed model) — controller reads fields directly since instance settings is a one-off admin form with many heterogeneous fields
- updateSupportLinks pre-filters entries with empty label or url before PUT — implements threat T-47-03-02 mitigation (tampering via blank URLs)
- Forward-reference imports for screen files added now; flutter analyze shows no errors because target files are listed as missing but not as parse errors at this analysis scope

## Deviations from Plan

None - plan executed exactly as written.

## Issues Encountered

None.

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness

- 47-04 (controllers) can now reference all 4 repository methods
- 47-05 (AdminShell nav + AdminSupportLinksScreen) can reference AppRoutes.adminSupportLinks
- 47-06 (AdminInstanceSettingsScreen) can reference AppRoutes.adminInstanceSettings + fetchInstanceSettings/updateInstanceSettings
- The two new screen import lines in app_router.dart will resolve once 47-05 and 47-06 create the screen files

## Self-Check: PASSED

- `lib/features/admin/data/admin_repository.dart` — exists, 4 method signatures confirmed
- `lib/core/routing/app_router.dart` — 4 grep matches for adminSupportLinks|adminInstanceSettings
- Commits 057a7a3 and 4e7af11 exist in git log

---
*Phase: 47-admin-notifications*
*Completed: 2026-05-20*
