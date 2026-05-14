---
phase: 13-item-form-missing-fields-parent-child
plan: "02"
subsystem: ui
tags: [flutter, riverpod, material3, segmented-button, bottom-sheet, l10n, items-form]

requires:
  - phase: 13-item-form-missing-fields-parent-child
    provides: "Plan 01: ItemFormState extended with parentId, parentName, assetId, syncChildItemsLocations, soldTo, soldPriceText, soldDate, soldNotes; ItemFormArgs extended with parentId/parentName; updateForm/copyWith updated"

provides:
  - "ItemParentPicker ConsumerStatefulWidget (modal sheet with search + item list)"
  - "ItemFormFields rebuilt: assetId TextFormField after name, condition SegmentedButton, parent picker row, locked parent HoomiCard banner, syncChildItemsLocations AnimatedSwitcher toggle"
  - "l10n keys: itemFormAssetIdLabel/Hint, itemConditionNew/Good/Fair/Poor, itemFormParentItem*, itemFormSyncChildLocations*, itemFormSelectParentTitle, itemFormParentSearch*, itemFormLockedParentBanner"

affects:
  - "13-item-form-missing-fields-parent-child (plans 03, 04)"
  - "item_form_screen.dart (caller updated)"

tech-stack:
  added: []
  patterns:
    - "SegmentedButton<String> with emptySelectionAllowed:true for nullable condition field"
    - "DraggableScrollableSheet picker modal (60/40/90) pattern for item search"
    - "AnimatedSwitcher with ValueKey for conditional toggle visibility"
    - "RTL-aware chevron direction via Directionality.of(context)"
    - "Locked parent HoomiCard banner at top of form Column when args.parentId is set"

key-files:
  created:
    - lib/features/items/ui/widgets/item_parent_picker.dart
  modified:
    - lib/features/items/ui/widgets/item_form_fields.dart
    - lib/features/items/ui/item_form_screen.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart

key-decisions:
  - "ItemParentPicker uses DraggableScrollableSheet with initialChildSize 0.6 — matches existing modal pattern"
  - "syncChildItemsLocations toggle shown via AnimatedSwitcher only when editable (non-locked) parentId is set"
  - "clearParent bool in onChanged maps to clearParentId+clearParentName on controller.updateForm"
  - "Condition SegmentedButton has showSelectedIcon:false to save horizontal space on phone"

patterns-established:
  - "ItemFormFields.onChanged named-parameter callback extended with assetId/parentId/parentName/clearParent/syncChildItemsLocations"
  - "Parent locked vs editable distinction: isParentLocked = state.args.parentId != null"

requirements-completed: [CRUD-01, CRUD-02]

duration: 27min
completed: 2026-05-14
---

# Phase 13 Plan 02: Item Form Fields — Condition SegmentedButton, AssetId, Parent Picker Summary

**ItemFormFields rebuilt with condition SegmentedButton, assetId field, HoomiCard locked-parent banner, InkWell parent picker row, and AnimatedSwitcher sync toggle; new ItemParentPicker DraggableScrollableSheet modal with search and item list**

## Performance

- **Duration:** 27 min
- **Started:** 2026-05-14T21:13:39Z
- **Completed:** 2026-05-14T21:40:00Z
- **Tasks:** 2
- **Files modified:** 7 (+ 1 created)

## Accomplishments
- Created `ItemParentPicker` ConsumerStatefulWidget as a DraggableScrollableSheet modal with search TextField, loading/error/empty/list states, and `onSelect(id, name)` callback
- Rebuilt `ItemFormFields` with assetId field, condition SegmentedButton (4 values + emptySelectionAllowed), locked parent banner (HoomiCard), editable parent picker row (RTL-aware), and syncChildItemsLocations AnimatedSwitcher toggle
- Added 17 new l10n keys in both English and Arabic ARB files; regenerated localizations

## Task Commits

1. **Task 1: Create ItemParentPicker modal sheet widget** - `1afbb86` (feat)
2. **Task 2: Rebuild ItemFormFields with assetId, condition SegmentedButton, parent picker, sync toggle** - `032f0fd` (feat)

**Plan metadata:** committed with docs commit below

## Files Created/Modified
- `lib/features/items/ui/widgets/item_parent_picker.dart` - New ConsumerStatefulWidget: DraggableScrollableSheet modal for parent item search and selection
- `lib/features/items/ui/widgets/item_form_fields.dart` - Rebuilt: condition SegmentedButton, assetId field, locked banner, parent picker row, sync toggle
- `lib/features/items/ui/item_form_screen.dart` - Updated ItemFormFields caller onChanged signature to include new params
- `lib/l10n/app_en.arb` + `lib/l10n/app_ar.arb` - 17 new l10n keys each
- `lib/l10n/app_localizations*.dart` - Regenerated

## Decisions Made
- `clearParent: true` in `onChanged` maps to `clearParentId: true` + `clearParentName: true` on `controller.updateForm` — single boolean clears both fields atomically
- `showSelectedIcon: false` on SegmentedButton saves horizontal space on narrow phone screens
- `AnimatedSwitcher` with `ValueKey` ensures proper animation when toggle appears/disappears

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Updated item_form_screen.dart caller signature**
- **Found during:** Task 2 (ItemFormFields rebuild)
- **Issue:** item_form_screen.dart used old onChanged lambda without the 5 new named params; Dart would reject the type mismatch at compile time
- **Fix:** Extended the lambda in item_form_screen.dart to include assetId, parentId, parentName, clearParent, syncChildItemsLocations; routed to controller.updateForm
- **Files modified:** lib/features/items/ui/item_form_screen.dart
- **Verification:** flutter analyze 0 errors on item_form_screen.dart
- **Committed in:** 032f0fd

---

**Total deviations:** 1 auto-fixed (1 blocking)
**Impact on plan:** Required fix — the l10n generation and caller update were both necessary for the widgets to compile and function.

## Issues Encountered
- `copyWith` and `updateForm` in item_form_controller.dart were already updated with new params from plan 01 — no action needed; confirmed by reading the file.
- Pre-existing `use_build_context_synchronously` info warnings in unrelated files (lend_item_sheet, maintenance_form_sheet, lending_tab_view, maintenance_tab_view) — out of scope, not touched.

## User Setup Required
None - no external service configuration required.

## Next Phase Readiness
- ItemParentPicker and ItemFormFields are ready for integration
- Plan 03 (advanced sections: date pickers, sold details, status/archived toggle) can proceed
- Plan 04 (409 conflict snackbar) can proceed independently
- The locked parent flow is ready: when ItemFormArgs.create(parentId: id, parentName: name) is passed, the banner renders and the picker row is hidden

---
*Phase: 13-item-form-missing-fields-parent-child*
*Completed: 2026-05-14*
