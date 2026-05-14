---
phase: 13-item-form-missing-fields-parent-child
plan: "04"
subsystem: ui
tags: [flutter, riverpod, snackbar, dio, 409-conflict, item-form, state-management]

requires:
  - phase: 13-item-form-missing-fields-parent-child
    provides: "Plan 01: ItemFormState with all fields + updateForm; Plan 02: ItemFormFields.onChanged extended; Plan 03: ItemFormAdvancedSections.onChanged extended + item_form_screen.dart caller already updated"

provides:
  - "ItemFormState.conflictItemId: String? field set on 409 DioException response"
  - "ItemFormController.save: catches DioException 409, extracts itemId/id from response body, emits conflictItemId state"
  - "ItemFormScreen: 409 snackbar with View Item SnackBarAction navigating to conflicting item"
  - "ItemFormScreen: generic save failure snackbar with Retry action"
  - "Removed inline error Card from form body (replaced by snackbar approach)"

affects:
  - "future item form 409 conflict testing"

tech-stack:
  added:
    - "package:dio/dio.dart imported in item_form_controller.dart for DioException access"
  patterns:
    - "conflictItemId: presence of non-null value distinguishes 409 from generic failure without a new enum value"
    - "clearConflictItemId: true in updateForm and save() preamble — conflict cleared on any field change or new save attempt"
    - "Post-save: read postState after await controller.save(); check conflictItemId before savedItemId"

key-files:
  created: []
  modified:
    - lib/features/items/data/item_form_controller.dart
    - lib/features/items/ui/item_form_screen.dart

key-decisions:
  - "conflictItemId != null distinguishes 409 from generic failure — no new ItemFormStatus enum value needed"
  - "Inline error Card removed from form body; all save errors now surface as snackbars for consistent UX"
  - "View Item SnackBarAction uses context.go(AppRoutes.itemDetail(conflictItemId!)) — standard GoRouter navigation"

patterns-established:
  - "Post-save snackbar pattern: read postState after await; check conflictItemId first (409), then status failure (generic), then proceed with navigation"

requirements-completed: [CRUD-01, CRUD-02, CRUD-03, CRUD-04]

duration: 2min
completed: 2026-05-14
---

# Phase 13 Plan 04: 409 Conflict State and Snackbar Wiring Summary

**ItemFormController emits conflictItemId on 409 DioException; ItemFormScreen shows 409 snackbar with View Item navigation and generic Retry snackbar; inline error Card replaced by snackbar approach**

## Performance

- **Duration:** 2 min
- **Started:** 2026-05-14T21:24:58Z
- **Completed:** 2026-05-14T21:27:00Z
- **Tasks:** 2
- **Files modified:** 2

## Accomplishments

- Added `String? conflictItemId` to `ItemFormState` (field, constructor, `initial`, `copyWith` with `clearConflictItemId` flag); controller clears it on every `updateForm` call and at start of each `save()`
- In `ItemFormController.save()`: imported `package:dio/dio.dart`; catch block detects `DioException` with `statusCode == 409`, extracts conflicting item ID from `response.data['itemId']` or `response.data['id']`, emits state with `conflictItemId` set
- In `ItemFormScreen`: replaced inline save-error Card with post-save snackbar logic — 409 shows "An item with this asset ID already exists." with "View Item" action; generic failure shows "Hoomi could not save this item." with "Retry" action

## Task Commits

1. **Task 1: Add conflictItemId to ItemFormState and 409 handling in save()** - `125e912` (feat)
2. **Task 2: Wire 409 snackbar + generic retry snackbar in ItemFormScreen** - `c4683db` (feat)

**Plan metadata:** committed with docs commit

## Files Created/Modified

- `lib/features/items/data/item_form_controller.dart` - Added Dio import, conflictItemId field+copyWith, 409 catch in save(), clearConflictItemId in updateForm
- `lib/features/items/ui/item_form_screen.dart` - Post-save snackbar logic (409 + generic); removed inline error Card

## Decisions Made

- Used presence of `conflictItemId != null` to distinguish 409 from generic failure — avoids adding a new `ItemFormStatus` enum value; the existing `failure` status is reused
- Inline error Card removed from the form body scroll area; snackbars are the consistent error surface
- `clearConflictItemId: true` is applied both in `updateForm` (any field change dismisses conflict) and in `save()` preamble (fresh attempt resets conflict)

## Deviations from Plan

None - plan executed exactly as written. Prior plans (02 and 03) had already updated the `item_form_screen.dart` onChanged closures via Rule 3 auto-fixes, so no onChanged wiring was needed here.

## Issues Encountered

None.

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness

- Phase 13 complete: all form fields wired, 409 conflict handled, snackbars in place
- Human smoke test (Task 3 checkpoint) pending user verification
- flutter analyze on lib/features/items/ shows 0 errors (38 pre-existing info-level warnings in unrelated files)

---
*Phase: 13-item-form-missing-fields-parent-child*
*Completed: 2026-05-14*
