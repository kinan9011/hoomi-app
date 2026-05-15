---
phase: 14-item-form-full-attachment-management-and-receipt-ocr
plan: "04"
subsystem: items/ui
tags: [flutter, item-form, attachment, ocr, material-banner, snackbar, integration]
dependency_graph:
  requires:
    - "14-02"  # ItemFormState Phase 14 fields, controller methods
    - "14-03"  # ItemFormAttachmentSection and child widgets
  provides:
    - item_form_screen.dart wired with ItemFormAttachmentSection (all 6 callbacks)
    - OCR success MaterialBanner (Undo + Dismiss, 8s auto-dismiss)
    - OCR failure SnackBar (4s, generic message)
    - item_form_media_preview.dart DELETED
  affects:
    - lib/features/items/ui/item_form_screen.dart
    - lib/features/items/data/item_form_controller.dart
    - test/features/items/item_form_screen_test.dart
    - test/features/items/item_media_test.dart
tech_stack:
  added: []
  patterns:
    - ref.listen in ConsumerWidget build() for transient state side-effects
    - Sentinel boolean (ocrFailed) pattern for transient signal consumption
    - ScaffoldMessenger.showMaterialBanner with hideCurrentMaterialBanner guard
    - Future.delayed(8s) auto-dismiss MaterialBanner
key_files:
  created: []
  modified:
    - lib/features/items/ui/item_form_screen.dart
    - lib/features/items/data/item_form_controller.dart
    - test/features/items/item_form_screen_test.dart
    - test/features/items/item_media_test.dart
  deleted:
    - lib/features/items/ui/widgets/item_form_media_preview.dart
decisions:
  - ocrFailed boolean sentinel (set true on OCR error, cleared by clearOcrFailed() after UI consumes) matches the ocrSuccessResult sentinel pattern already in Plan 02
  - deleteSavedAttachment called with one argument (attachmentId only) per Plan 02 deviation — no itemId passed from screen
  - ref.listen placed in ConsumerWidget.build() — valid in Riverpod 2.x; no conversion to ConsumerStatefulWidget required
metrics:
  duration: ~25 minutes
  completed: 2026-05-15
  tasks_completed: 2
  files_modified: 4
  files_deleted: 1
---

# Phase 14 Plan 04: Screen Integration Summary

item_form_screen.dart wired with ItemFormAttachmentSection replacing ItemFormMediaPreview; OCR success MaterialBanner with Undo/Dismiss and OCR failure snackbar listeners added; item_form_media_preview.dart deleted.

## Tasks Completed

| Task | Name | Commit | Key Files |
|------|------|--------|-----------|
| 1 | Replace ItemFormMediaPreview with ItemFormAttachmentSection | fd7f074 | item_form_screen.dart, item_form_media_preview.dart (deleted), item_form_screen_test.dart, item_media_test.dart |
| 2 | OCR MaterialBanner and failure snackbar + final full-suite verification | 93eb922 | item_form_screen.dart, item_form_controller.dart, item_form_screen_test.dart |

## Verification Results

- `flutter analyze --no-fatal-infos lib/features/items/ui/item_form_screen.dart lib/features/items/data/item_form_controller.dart` — No issues found
- `flutter test test/features/items/item_form_screen_test.dart` — 3 pass, 0 fail
- `flutter test` — 199 pass / 45 skip / 10 fail (10 are pre-existing FlutterSecureStorage errors)
- `grep -c "ItemFormAttachmentSection" lib/features/items/ui/item_form_screen.dart` → 1 (> 0) ✓
- `grep -c "ItemFormMediaPreview" lib/features/items/ui/item_form_screen.dart` → 0 ✓
- `ls lib/features/items/ui/widgets/item_form_media_preview.dart` → No such file (deleted) ✓
- `grep -c "showMaterialBanner" lib/features/items/ui/item_form_screen.dart` → 1 (> 0) ✓
- `grep -c "undoOcrFill" lib/features/items/ui/item_form_screen.dart` → 1 (> 0) ✓

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] deleteSavedAttachment signature — screen must call with one argument**
- **Found during:** Task 1
- **Issue:** Plan interface shows `deleteSavedAttachment(args.itemId ?? state.savedItemId ?? '', attachmentId)` but Plan 02 deviation fixed the signature to one argument. Calling with two args would cause a compile error.
- **Fix:** Called `deleteSavedAttachment(attachmentId)` only — itemId is derived from controller state internally.
- **Files modified:** lib/features/items/ui/item_form_screen.dart

**2. [Rule 2 - Missing] ocrFailed boolean signal not in ItemFormState**
- **Found during:** Task 2
- **Issue:** The plan's OCR failure snackbar listener requires a transient state signal (`ocrFailed`) to observe, but `ItemFormState` had no such field. The `_ocrReceiptSilent` catch block only cleared `ocrSuccessResult`.
- **Fix:** Added `ocrFailed` boolean field to `ItemFormState` with `copyWith` support; updated `_ocrReceiptSilent` catch to set `ocrFailed: true`; added `clearOcrFailed()` and `clearOcrResult()` public methods to `ItemFormController`.
- **Files modified:** lib/features/items/data/item_form_controller.dart

**3. [Rule 1 - Bug] item_media_test.dart imported deleted widget**
- **Found during:** Task 1 (pre-delete check via grep)
- **Issue:** `test/features/items/item_media_test.dart` imported `item_form_media_preview.dart` and tested `ItemFormMediaPreview` directly. Deleting the widget without updating this test would break compilation.
- **Fix:** Removed the `ItemFormMediaPreview` import and its associated test case from `item_media_test.dart`; added a comment indicating the widget was deleted in Plan 14-04.
- **Files modified:** test/features/items/item_media_test.dart

**4. [Rule 1 - Bug] item_form_screen_test.dart: old test checked ItemFormMediaPreview behavior**
- **Found during:** Task 1
- **Issue:** Test 'edit mode renders save title and queued media warning' checked for `'Save the item to upload queued media.'` text from the deleted widget; also used `queuedMedia` state field which is irrelevant to the new attachment section.
- **Fix:** Updated test to check for `'Attachments'` header from `ItemFormAttachmentSection` using `findsWidgets`; removed `queuedMedia` state setup (not needed for this test).
- **Files modified:** test/features/items/item_form_screen_test.dart

**5. [Rule 1 - Bug] Unused import warning in item_form_screen_test.dart**
- **Found during:** Task 2 (flutter analyze)
- **Issue:** After removing `ItemMediaUploadDraft` usage from the test, `item_models.dart` import became unused, causing analyzer warning.
- **Fix:** Removed unused `item_models.dart` import.
- **Files modified:** test/features/items/item_form_screen_test.dart

## Known Stubs

None — all callbacks wired to live controller methods. OCR listener wired to live state fields. No hardcoded empty data.

## Threat Flags

| Flag | File | Description |
|------|------|-------------|
| T-14-10 (mitigated) | item_form_screen.dart | MaterialBanner Undo action calls undoOcrFill() which restores pre-OCR string snapshots — no code execution, plain field assignments only |
| T-14-11 (mitigated) | item_form_screen.dart | hideCurrentMaterialBanner() called before showMaterialBanner() — only one OCR banner at a time |
| T-14-12 (accepted) | item_form_screen.dart | OCR failure snackbar shows l10n.ocrFailureSnackbar only — no API error details exposed |

## Human UAT Checkpoint

This plan has `autonomous: false`. After the automated tasks, a human UAT checkpoint is required:

**What to verify:**
1. Open app, navigate to create/edit an item form.
2. Tap "Add attachment" — verify category sheet opens with 5 chips (Photo, Warranty, Manual, Attachment, Receipt).
3. Tap "Photo" — verify source sheet shows Camera + Gallery only (no File option).
4. Tap "Receipt" — verify source sheet shows Camera + Gallery + File.
5. Add a photo from gallery — verify it appears in the Photo ExpansionTile with "Pending" chip.
6. Add a warranty PDF via File — verify it appears in the Warranty ExpansionTile.
7. Save the item — verify progress indicators appear per file during upload; Pending chips disappear after upload.
8. Re-open the item in edit mode — verify saved attachments appear without Pending chip.
9. Swipe a saved attachment left — verify danger background + delete; after dismiss, "Attachment removed." snackbar appears with Undo.
10. Tap filename of any attachment — verify it converts to a text field; edit and submit — verify new name persists.
11. On desktop: verify drag handles visible on photo rows; drag to reorder.
12. Add a receipt image — verify OCR MaterialBanner appears (if backend available); tap Undo — verify fields revert.
13. Check Arabic locale (if feasible): swipe direction should be left-to-right (startToEnd).

## Self-Check: PASSED
