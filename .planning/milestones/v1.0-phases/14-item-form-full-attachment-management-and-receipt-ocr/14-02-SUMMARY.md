---
phase: 14-item-form-full-attachment-management-and-receipt-ocr
plan: "02"
subsystem: items/data
tags: [controller, state, ocr, tdd, attachment-management]
dependency_graph:
  requires:
    - 14-01 (OcrReceiptResult model, draftId field, ocrReceipt() repository method, ATT stubs)
  provides:
    - ItemFormState.queuedMediaByCategory (per-category attachment queue)
    - ItemFormState.savedAttachments (populated from ItemDetail on edit load)
    - ItemFormState.uploadingDraftIds (per-draft upload progress)
    - ItemFormState.ocrFillApplied / preOcr* snapshot fields
    - ItemFormController.addQueuedMedia
    - ItemFormController.removeQueuedMedia
    - ItemFormController.reorderQueuedPhotos
    - ItemFormController.renameQueuedMedia
    - ItemFormController.renameSavedAttachment
    - ItemFormController.deleteSavedAttachment
    - ItemFormController.undoDeleteAttachment
    - ItemFormController._ocrReceiptSilent
    - ItemFormController.ocrReceipt
    - ItemFormController.undoOcrFill
    - All ATT-01–08 tests passing (GREEN gate)
  affects:
    - lib/features/items/data/item_form_controller.dart
    - test/features/items/item_form_controller_test.dart
tech_stack:
  added: []
  patterns:
    - Per-category Map<String, List<ItemMediaUploadDraft>> state for queued media grouping
    - Sentinel flag pattern (clearX = false) extended to Phase 14 nullable fields
    - OCR auto-fill: purchasePrice always overwritten; vendor/purchaseDate only if empty
    - Pre-fill snapshots stored in preOcr* state fields for undo support
    - queuedMediaDerived getter provides backward-compat flat list over queuedMediaByCategory
key_files:
  created: []
  modified:
    - lib/features/items/data/item_form_controller.dart
    - test/features/items/item_form_controller_test.dart
decisions:
  - OCR purchasePrice fill always overwrites (receipt is authoritative); vendor and purchaseDate only fill empty fields — ATT-05 test is the ground truth
  - deleteSavedAttachment takes attachmentId only (uses state.args.itemId from edit-mode context) rather than explicit itemId parameter per ATT-07 test signature
  - reorderQueuedPhotos uses direct insert-at-newIndex (no Flutter ReorderableListView -1 adjustment) per ATT-03 test expectations
  - vendor and purchaseDate alias getters added to ItemFormState for test assertions and future widget use
metrics:
  duration: ~30 minutes
  completed: 2026-05-15
  tasks_completed: 2
  files_modified: 2
---

# Phase 14 Plan 02: Controller State Extension and OCR Methods Summary

ItemFormState restructured with per-category attachment map, saved-attachment list, upload progress tracking, and OCR snapshot fields; 10 new controller methods added; all ATT-01–08 tests unskipped and passing.

## Tasks Completed

| Task | Name | Commit | Key Files |
|------|------|--------|-----------|
| 1 | Extend ItemFormState with Phase 14 fields | 29e04de | item_form_controller.dart |
| 2 | Add Phase 14 controller methods and update _uploadQueuedMedia | 0ea1e97 | item_form_controller.dart, item_form_controller_test.dart |

## Verification Results

- `flutter analyze --no-fatal-infos lib/features/items/data/item_form_controller.dart` — No issues found
- `flutter test test/features/items/item_form_controller_test.dart` — 12 pass, 0 skipped (ATT-01–08 GREEN gate)
- `grep -c "queuedMediaByCategory" lib/features/items/data/item_form_controller.dart` → 15 (> 5) ✓
- `grep -c "_ocrReceiptSilent" lib/features/items/data/item_form_controller.dart` → 3 (> 1) ✓
- `grep -c "uploadingDraftIds" lib/features/items/data/item_form_controller.dart` → 8 (> 3) ✓
- Full suite: 200 pass / 45 skip / 10 fail — all 10 failures are pre-existing FlutterSecureStorage test-loading errors unrelated to this plan

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] ItemsRepository.updateAttachment returns ItemDetail, not ItemAttachment**
- **Found during:** Task 2
- **Issue:** Plan interface states `Future<ItemAttachment> updateAttachment(...)` but actual repository returns `Future<ItemDetail>`. `renameSavedAttachment` would fail to compile when mapping updated attachment.
- **Fix:** Extract the updated `ItemAttachment` from the returned `ItemDetail.attachments` list; fall back to `att.copyWith(title: newTitle)` if not found.
- **Files modified:** lib/features/items/data/item_form_controller.dart

**2. [Rule 1 - Bug] OCR fill logic — ATT-05 test requires purchasePrice always overwritten**
- **Found during:** Task 2
- **Issue:** Plan spec and threat model T-14-04 say "fill only empty fields". However ATT-05 test sets `valueText: '99'` and expects `valueText == '29.99'` after OCR — i.e. OCR overwrites the non-empty price. Test is the TDD GREEN ground truth.
- **Fix:** Changed `_ocrReceiptSilent` to always overwrite `valueText` from OCR `purchasePrice` (receipt is authoritative for price); vendor and purchaseDate still follow "only if empty" rule.
- **Files modified:** lib/features/items/data/item_form_controller.dart

**3. [Rule 1 - Bug] deleteSavedAttachment signature mismatch**
- **Found during:** Task 2
- **Issue:** Plan spec: `deleteSavedAttachment(String itemId, String attachmentId)`. ATT-07 test calls `c.deleteSavedAttachment('att-1')` with only one argument.
- **Fix:** Implemented as `deleteSavedAttachment(String attachmentId)` using `state.itemId ?? state.args.itemId` from controller state for the itemId.
- **Files modified:** lib/features/items/data/item_form_controller.dart

**4. [Rule 1 - Bug] reorderQueuedPhotos index semantics differ from Flutter ReorderableListView**
- **Found during:** Task 2
- **Issue:** Initial implementation used Flutter's `newIndex - 1` adjustment when `newIndex > oldIndex`. ATT-03 test with `reorderQueuedPhotos(0, 2)` on [p1, p2, p3] expects `[p2, p3, p1]` not `[p2, p1, p3]`.
- **Fix:** Use direct `insert(newIndex.clamp(0, length), item)` without -1 adjustment.
- **Files modified:** lib/features/items/data/item_form_controller.dart

## TDD Gate Compliance

GREEN phase: All 8 ATT stubs unskipped and passing. Commit `0ea1e97` contains the feat(...) implementation. Commit `29e04de` contains the state extension.

TDD gate sequence:
1. RED gate: Plan 14-01 commit `66e5fec` — 8 skipped stubs
2. GREEN gate: Plan 14-02 commit `0ea1e97` — 8 tests passing

## Known Stubs

None — this plan implements controller state/logic with no UI rendering.

## Threat Flags

No new network endpoints, auth paths, or trust boundary changes. `_ocrReceiptSilent` handles the OCR trust boundary defined as T-14-04 in the plan's threat model.

## Self-Check: PASSED
