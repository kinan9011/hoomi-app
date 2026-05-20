---
phase: 42-item-detail-completeness
plan: "05"
subsystem: ui
tags: [item-detail, warranty, insurance, duplicate-dialog]
requirements-completed: [ITEM-03, ITEM-04, ITEM-05, ITEM-06, ITEM-07, ITEM-10, ITEM-11, ITEM-12, ITEM-13]
dependency-graph:
  requires: [42-01, 42-04]
  provides: [item-detail-sections-complete, duplicate-dialog-6-field]
  affects: [item_detail_sections, duplicate_item_dialog, item_models]
tech-stack:
  added: []
  patterns: [freezed-model-extension, theme-extension-access, arb-l10n]
key-files:
  created: []
  modified:
    - lib/features/items/ui/widgets/item_detail_sections.dart
    - lib/features/items/ui/widgets/duplicate_item_dialog.dart
    - lib/features/items/models/item_models.dart
    - lib/features/items/models/item_models.freezed.dart
    - lib/features/items/models/item_models.g.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - Use HoomiColors.primaryContainer/primary for lifetimeWarranty chip (accentSoft/accentDeep not in HoomiColors)
  - Add copyChildren/nameSuffix/quantityBehavior to ItemDuplicateRequest model (were missing from Plan 01 implementation)
  - locale variable already existed in item_detail_sections.dart build() — no redefinition needed
metrics:
  duration: ~8min
  completed: 2026-05-20T07:39:05Z
---

# Phase 42 Plan 05: Section Completeness Fixes and DuplicateItemDialog Extensions Summary

lifetimeWarranty chip + warrantyExpires row + insurance guard + DuplicateItemDialog 6-field extension — ITEM-11/12/13 verified in place

## Tasks Completed

| Task | Description | Commit |
|------|-------------|--------|
| 1 | Fix section completeness in item_detail_sections.dart | 63f6415 |
| 2 | Extend DuplicateItemDialog with 3 new fields | 72a12e6 |
| 3 | Verify ITEM-11/12/13 in item_detail_screen.dart | no-op (all present) |

## Task 3 Verification: ITEM-11/12/13

All three handlers confirmed present in `item_detail_screen.dart` lines 96-139:

- **ITEM-13**: `ref.read(showAllFieldsProvider.notifier).state = !showAll` at line 97 (toggle show/hide empty fields)
- **ITEM-12**: `case 'subitem':` at line 111 — `context.push(Uri(path: AppRoutes.itemsNew, queryParameters: {'parentId': itemId}).toString())`
- **ITEM-11**: `case 'template':` at line 120 — `controller.saveAsTemplate()`

No implementation needed for Task 3.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 2 - Missing] ARB keys for new l10n strings**
- **Found during:** Task 1
- **Issue:** `lifetimeWarrantyLabel`, `warrantyExpiresLabel`, `insurancePolicyNumberLabel`, `insuranceNotesLabel`, and all `duplicateItem*` extension keys (copyChildren, nameSuffix, quantityBehavior, quantityKeep, quantityReset) were absent from both `app_en.arb` and `app_ar.arb`. Plan 01 mentioned adding them but they were not present.
- **Fix:** Added all 9 missing keys to both ARB files (EN + AR translations), then ran `flutter gen-l10n` to regenerate `AppLocalizations`.
- **Files modified:** `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb`, regenerated `app_localizations*.dart`
- **Commit:** 63f6415

**2. [Rule 2 - Missing] ItemDuplicateRequest missing 3 fields**
- **Found during:** Task 2
- **Issue:** `ItemDuplicateRequest` freezed class only had 3 fields (copyMaintenance, copyAttachments, copyCustomFields). The dialog referenced `copyChildren`, `nameSuffix`, `quantityBehavior` which didn't exist on the model.
- **Fix:** Added `@Default(false) bool copyChildren`, `String? nameSuffix`, `@Default('keep') String quantityBehavior` to `ItemDuplicateRequest`, then ran `build_runner` to regenerate freezed/json code.
- **Files modified:** `lib/features/items/models/item_models.dart`, regenerated `.freezed.dart` and `.g.dart`
- **Commit:** 72a12e6

**3. [Rule 1 - Bug] accentSoft/accentDeep don't exist in HoomiColors**
- **Found during:** Task 1
- **Issue:** Plan specified `HoomiColors().accentSoft` and `HoomiColors().accentDeep` for the lifetimeWarranty chip, but HoomiColors has no such fields.
- **Fix:** Used `primaryContainer` for chip background and `primary` for label color — semantically equivalent warm-accent tokens from the existing palette.
- **Files modified:** `lib/features/items/ui/widgets/item_detail_sections.dart`
- **Commit:** 63f6415

## Self-Check: PASSED

Files confirmed:
- lib/features/items/ui/widgets/item_detail_sections.dart — FOUND
- lib/features/items/ui/widgets/duplicate_item_dialog.dart — FOUND
- lib/l10n/app_en.arb — FOUND (contains lifetimeWarrantyLabel, warrantyExpiresLabel, etc.)
- Commits 63f6415, 72a12e6 — FOUND

`flutter analyze` on both widget files: 0 errors.
