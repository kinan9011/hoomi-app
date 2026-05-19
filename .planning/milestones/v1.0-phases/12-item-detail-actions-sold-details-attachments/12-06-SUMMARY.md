---
phase: 12-item-detail-actions-sold-details-attachments
plan: "06"
subsystem: items-ui
tags: [appbar, actions, show-all, popup-menu, l10n, regression-fix]
dependency_graph:
  requires: [12-05]
  provides: [ItemDetailScreen-actions-wired, showAllFieldsProvider, DetailsTabView-showAll]
  affects: [item_detail_screen, details_tab_view, item_detail_sections]
tech_stack:
  added: [showAllFieldsProvider]
  patterns: [StateProvider.autoDispose, PopupMenuButton, eye-toggle]
key_files:
  created: []
  modified:
    - lib/features/items/ui/item_detail_screen.dart
    - lib/features/items/ui/widgets/tabs/details_tab_view.dart
    - lib/features/items/ui/widgets/item_detail_sections.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - showAll eye icon uses accent color when hide-empty is active (showAll=false)
  - _SectionText shows nullFieldPlaceholder when showAll=true and value is empty
  - Create Sub-Item navigates via context.push with parentId query param
  - saveAsTemplate snackbar shows retry action on failure
  - item_detail_sections.dart added to scope (unplanned) to fix 12-04 regression
metrics:
  duration: ~30min
  completed: 2026-05-14
---

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add showAllFieldsProvider and AppBar actions to ItemDetailScreen | a91d705 | item_detail_screen.dart, l10n/* |
| 2 | Thread showAll and onSetPrimary through DetailsTabView | a91d705 | details_tab_view.dart |
| Deviation | Restore 12-04 regression in ItemDetailSections | a91d705 | item_detail_sections.dart |

## What Was Built

- **showAllFieldsProvider** — `StateProvider.autoDispose<bool>` initialized to `true`; resets on every navigation
- **Eye toggle** — AppBar IconButton switches `Icons.visibility` / `Icons.visibility_off`; accent color when hide-empty active; tooltip localised
- **PopupMenuButton** — 3 items: Duplicate Item (→ DuplicateItemDialog), Create Sub-Item (→ `/items/new?parentId=`), Save as Template (→ controller + snackbar)
- **DetailsTabView** — now accepts `showAll: bool` and `onSetPrimary` and passes both to both `ItemDetailSections` instantiations (compact + wide layout)
- **ItemDetailSections regression fixed** — restored `showAll` param, purchase date, insurance start/end dates, sold details section, and categorized non-photo attachments lost in commit 53678cb
- **15 l10n keys added** — 7 DuplicateItemDialog dialog keys (pre-existing gap from plan 12-05) + 8 plan-12-06 action/tooltip keys; both EN and AR

## Deviations from Plan

### Unplanned: Restored ItemDetailSections 12-04 Regression
Commit 53678cb ("feat(12-05): build DuplicateItemDialog and PhotoCardWithStar widgets (recovered)") overwrote the 12-04 changes to `item_detail_sections.dart`, removing `showAll`, the sold section, purchase date, insurance dates, and categorized attachments. Plan 12-06 requires `showAll` to be threaded through, so this file was added to scope and the correct merged version (12-04 features + 12-05 PhotoCardWithStar) was implemented.

### DuplicateItemDialog l10n keys added (pre-12-05 gap)
7 l10n keys referenced by DuplicateItemDialog were never added to the ARB or generated files. Added as part of this plan to bring analyzer errors to 0.

## Self-Check: PASSED

- `showAllFieldsProvider` declared before `class ItemDetailScreen` ✓
- AppBar.actions: [eye IconButton, PopupMenuButton] in that order ✓
- Eye icon uses `colorScheme.primary` when `showAll=false` ✓
- Eye tooltip localised via `hideEmptyFieldsTooltip` / `showAllFieldsTooltip` ✓
- PopupMenuButton has 3 items: Duplicate Item, Create Sub-Item, Save as Template ✓
- Duplicate Item → `DuplicateItemDialog(itemId: itemId)` ✓
- Create Sub-Item → `context.push('/items/new?parentId=$itemId')` ✓
- Save as Template → `controller.saveAsTemplate()` + SnackBar with retry ✓
- DetailsTabView passes `showAll` and `onSetPrimary` to ItemDetailSections (both layouts) ✓
- `ItemDetailSections.onSetPrimary` wired to `controller.setPrimaryPhoto` ✓
- `flutter analyze lib/ --no-pub` → 0 errors ✓
- `flutter test test/features/items/ --no-pub` → all pass (skipped tests correctly pending) ✓
