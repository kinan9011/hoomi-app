---
phase: 12-item-detail-actions-sold-details-attachments
plan: "05"
subsystem: items-ui
tags: [duplicate-dialog, photo-star, riverpod, go-router, l10n, freezed]
dependency_graph:
  requires: [12-03, 12-04]
  provides: [DuplicateItemDialog, PhotoCardWithStar]
  affects: [item_detail_sections.dart, item_detail_controller.dart]
tech_stack:
  added: [ItemDuplicateRequest freezed model]
  patterns: [ConsumerStatefulWidget, Positioned.directional RTL, ProviderScope override in tests]
key_files:
  created:
    - lib/features/items/ui/widgets/duplicate_item_dialog.dart
    - lib/features/items/ui/widgets/photo_card_with_star.dart
    - test/features/items/duplicate_item_dialog_test.dart
  modified:
    - lib/features/items/ui/widgets/item_detail_sections.dart
    - lib/features/items/data/item_detail_controller.dart
    - lib/features/items/data/items_repository.dart
    - lib/features/items/models/item_models.dart
    - lib/l10n/app_en.arb
decisions:
  - Added duplicateItem() and setPrimaryPhoto() to controller/repository (missing from Plans 03-04)
  - Used AppRoutes.itemDetail(id) helper for post-duplicate navigation
  - Photos section added to ItemDetailSections using item.photos getter (pre-existing filtered list)
  - Replaced withOpacity()/surfaceVariant deprecations with withValues()/surfaceContainerHighest
metrics:
  duration: "~20 min"
  completed: "2026-05-14"
  tasks_completed: 2
  files_changed: 11
---

# Phase 12 Plan 05: DuplicateItemDialog and PhotoCardWithStar Summary

DuplicateItemDialog ConsumerStatefulWidget and PhotoCardWithStar RTL-safe star overlay wired into ItemDetailSections Photos section.

## Tasks Completed

| # | Task | Commit |
|---|------|--------|
| 1 | Build DuplicateItemDialog widget | ec651f2 |
| 2 | Build PhotoCardWithStar and wire into ItemDetailSections | d8af970 |

## What Was Built

**DuplicateItemDialog** (`lib/features/items/ui/widgets/duplicate_item_dialog.dart`):
- ConsumerStatefulWidget with 3 CheckboxListTiles (all defaulting to `true`)
- `_isSubmitting` state disables confirm button and shows 16px CircularProgressIndicator
- Keep Original always tappable (TextButton, onPressed: null only when NOT submitting per plan)
- On success: pops dialog + `context.go(AppRoutes.itemDetail(newItem.id))`
- On failure: button re-enables (returns null)

**PhotoCardWithStar** (`lib/features/items/ui/widgets/photo_card_with_star.dart`):
- Icons.star (amber) for primary, Icons.star_border (amber 80% opacity) for non-primary
- `Positioned.directional` for RTL safety
- 44x44 SizedBox touch target wrapping GestureDetector
- 32px black26 circle background
- Semantics + Tooltip for accessibility
- Image.network with _PlaceholderPhoto fallback

**ItemDetailSections** updates:
- Added `onSetPrimary` optional callback to constructor
- Added Photos section (only shown when `item.photos.isNotEmpty`) using PhotoCardWithStar

## Deviations from Plan

### Auto-added Missing Critical Functionality

**1. [Rule 2 - Missing] duplicateItem() and setPrimaryPhoto() not in controller/repository**
- Found during: Task 1 pre-read
- Issue: Plans 03-04 were supposed to add these methods — they were absent
- Fix: Added `ItemDuplicateRequest` freezed model, `duplicateItem()` on repository (POST `/api/v1/items/:id/duplicate`) and controller (returns `ItemDetail?`), `setPrimaryPhoto()` on repository (delegates to `updateAttachment` with `primary: true`) and controller
- Files: item_models.dart, items_repository.dart, item_detail_controller.dart
- Commits: ec651f2

**2. [Rule 2 - Missing] l10n keys for duplicate dialog and photo star**
- Found during: Task 1
- Issue: None of the required l10n keys existed in app_en.arb
- Fix: Added 11 new keys (duplicateItemDialogTitle, duplicateItemDialogBody, duplicateItemCopyMaintenance, duplicateItemCopyAttachments, duplicateItemCopyCustomFields, duplicateItemKeepOriginal, duplicateItemConfirm, setPrimaryPhotoTooltip, primaryPhotoTooltip, primaryPhotoAlreadySet)
- Ran build_runner to regenerate AppLocalizations
- Commits: ec651f2

## Known Stubs

None — all callbacks wired to real controller methods.

## Self-Check: PASSED

- [x] `lib/features/items/ui/widgets/duplicate_item_dialog.dart` exists
- [x] `lib/features/items/ui/widgets/photo_card_with_star.dart` exists
- [x] `test/features/items/duplicate_item_dialog_test.dart` updated (stub removed, real widget imported)
- [x] `flutter analyze` 0 errors on all modified widgets
- [x] `grep "_isSubmitting"` matches in duplicate_item_dialog.dart
- [x] `grep "Positioned.directional"` matches in photo_card_with_star.dart
- [x] `grep "Icons.star_border"` matches in photo_card_with_star.dart
- [x] `grep "PhotoCardWithStar"` matches in item_detail_sections.dart
- [x] Commits ec651f2 and d8af970 exist
