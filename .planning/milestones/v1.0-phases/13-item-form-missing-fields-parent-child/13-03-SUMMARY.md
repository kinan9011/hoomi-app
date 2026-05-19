---
phase: 13-item-form-missing-fields-parent-child
plan: "03"
subsystem: ui
tags: [flutter, material3, stateful-widget, dismissible, date-picker, custom-fields, item-form]

requires:
  - phase: 13-item-form-missing-fields-parent-child
    provides: "Plan 01: ItemFormState with archived, soldTo, soldPriceText, soldDate, soldNotes, customFields, insuranceStartDate, insuranceEndDate; updateForm wired; all ARB strings"

provides:
  - "ItemCustomFieldsEditor StatefulWidget: inline add, in-place edit, Dismissible swipe-to-delete with undo snackbar"
  - "ItemFormAdvancedSections rebuilt: Status first, purchase date picker, insurance coverage date pickers, Sold Details section, ItemCustomFieldsEditor replacing stub"
  - "onChanged signature extended with archived, insuranceStartDate/End dates + bool flags, soldTo/Price/Date/Notes, customFields"

affects:
  - "13-item-form-missing-fields-parent-child (plan 04)"
  - "item_form_screen.dart (caller already updated)"

tech-stack:
  added:
    - "intl package (DateFormat.yMMMd()) — already in pubspec, now used in item_form_advanced_sections.dart"
  patterns:
    - "ValueKey('${label}_${value?.millisecondsSinceEpoch}') on readOnly TextFormField forces widget recreation on date change"
    - "_buildDatePickerField private helper: readOnly TextFormField + showDatePicker on tap + clear IconButton"
    - "Dismissible with per-item ValueKey and RTL-aware DismissDirection"
    - "ScaffoldMessenger undo snackbar pattern for non-destructive delete with restore action"

key-files:
  created:
    - lib/features/items/ui/widgets/item_custom_fields_editor.dart
  modified:
    - lib/features/items/ui/widgets/item_form_advanced_sections.dart
    - lib/features/items/ui/item_form_screen.dart

key-decisions:
  - "showDatePicker centralised in _buildDatePickerField helper to avoid repeating async onTap pattern 4 times"
  - "Sold Details section always visible (not gated by item status) — simpler UX; user expands it when needed"
  - "ValueKey on date TextFormField to force rebuild when DateTime changes — avoids controller leak from inline TextEditingController"
  - "item_form_screen.dart caller updated as Rule 3 auto-fix — type mismatch would block compilation"

patterns-established:
  - "_buildDatePickerField: private Widget helper returning readOnly TextFormField with showDatePicker onTap and clear suffix icon"
  - "ItemCustomFieldsEditor: StatefulWidget holding local _fields copy, notifying parent via onChanged(List<ItemCustomField>)"

requirements-completed: [CRUD-01, CRUD-02, CRUD-03]

duration: 3min
completed: 2026-05-14
---

# Phase 13 Plan 03: Advanced Sections — Date Pickers, Sold Details, Custom Fields Editor Summary

**ItemFormAdvancedSections rebuilt with Status/archived toggle first, purchase/insurance/sold date pickers via showDatePicker, Sold Details section, and new ItemCustomFieldsEditor replacing the coming-soon stub**

## Performance

- **Duration:** 3 min
- **Started:** 2026-05-14T21:20:16Z
- **Completed:** 2026-05-14T21:22:39Z
- **Tasks:** 2
- **Files modified:** 2 (+ 1 created)

## Accomplishments

- Created `ItemCustomFieldsEditor` StatefulWidget with inline add-new row (SegmentedButton type selector), in-place edit rows, and Dismissible swipe-to-delete with undo ScaffoldMessenger snackbar
- Rebuilt `ItemFormAdvancedSections`: Status ExpansionTile first, purchase date picker added, insurance gains 2 coverage date pickers, new Sold Details ExpansionTile with 4 fields, custom fields stub replaced by `ItemCustomFieldsEditor`
- Updated `item_form_screen.dart` caller to pass 11 new named params through to `controller.updateForm`

## Task Commits

1. **Task 1: Create ItemCustomFieldsEditor widget** - `2cc35f2` (feat)
2. **Task 2: Rebuild ItemFormAdvancedSections + caller update** - `0dad003` (feat)

**Plan metadata:** committed with docs commit below

## Files Created/Modified

- `lib/features/items/ui/widgets/item_custom_fields_editor.dart` - New StatefulWidget: add/edit/dismiss custom fields with undo snackbar
- `lib/features/items/ui/widgets/item_form_advanced_sections.dart` - Rebuilt: 7-section layout with date pickers and ItemCustomFieldsEditor
- `lib/features/items/ui/item_form_screen.dart` - Updated onChanged lambda to include all new advanced-section params

## Decisions Made

- `_buildDatePickerField` private helper centralises the readOnly TextFormField + showDatePicker pattern used 4 times (purchase, coverage start, coverage end, sold date)
- Sold Details section always visible rather than conditionally shown — user can expand when needed; simpler state management
- `ValueKey('${label}_${value?.millisecondsSinceEpoch}')` on date fields forces widget recreation on value change, avoiding controller leak from inline TextEditingController

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Updated item_form_screen.dart caller onChanged signature**
- **Found during:** Task 2 (ItemFormAdvancedSections rebuild)
- **Issue:** The caller passed old onChanged lambda without 11 new named params; Dart type mismatch would block compilation
- **Fix:** Extended lambda with all new params and routed each to controller.updateForm; added `import '../models/item_models.dart'` for ItemCustomField type
- **Files modified:** lib/features/items/ui/item_form_screen.dart
- **Verification:** flutter analyze 0 issues on item_form_screen.dart
- **Committed in:** 0dad003

---

**Total deviations:** 1 auto-fixed (1 blocking)
**Impact on plan:** Required fix — caller type mismatch would prevent compilation. No scope creep.

## Issues Encountered

None.

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness

- Plan 04 (409 conflict snackbar) can proceed independently
- All widget interfaces from plans 01-03 are complete and analyze cleanly
- `ItemFormAdvancedSections.onChanged` signature matches the interface expected by plan 04

---
*Phase: 13-item-form-missing-fields-parent-child*
*Completed: 2026-05-14*
