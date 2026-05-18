---
phase: 14-item-form-full-attachment-management-and-receipt-ocr
fixed_at: 2026-05-15T11:45:00+02:00
review_path: .planning/phases/14-item-form-full-attachment-management-and-receipt-ocr/14-REVIEW.md
iteration: 1
findings_in_scope: 12
fixed: 8
skipped: 4
status: partial
---

# Phase 14: Code Review Fix Report

**Fixed at:** 2026-05-15T11:45:00+02:00
**Source review:** `.planning/phases/14-item-form-full-attachment-management-and-receipt-ocr/14-REVIEW.md`
**Iteration:** 1

**Summary:**
- Findings in scope: 12 (5 Critical + 7 Warning)
- Fixed: 8 (all 5 Critical + 3 Warning)
- Skipped: 4 (WR-01, WR-02, WR-04, WR-07 — product/design scope or linked to CR-05)

---

## Fixed Issues

### CR-01: Undo snackbar for saved-attachment deletion does nothing

**Files modified:** `lib/features/items/ui/widgets/attachment_saved_row.dart`, `lib/features/items/ui/widgets/item_form_attachment_section.dart`, `lib/features/items/ui/item_form_screen.dart`
**Commit:** `3cedfb0`
**Applied fix:** Added `onUndo` optional `VoidCallback?` parameter to `AttachmentSavedRow`. Wired it in `SnackBarAction.onPressed` instead of the empty body. Added `onUndoDeleteSaved(ItemAttachment)` callback to `ItemFormAttachmentSection`; passed it to every `AttachmentSavedRow` instantiation in both `_buildPhotoCategory` and `_buildNonPhotoCategory`. Wired from `item_form_screen.dart` to `controller.undoDeleteAttachment(args.itemId, attachment)`.

---

### CR-02: `deleteSavedAttachment` updates state after a failed network delete

**Files modified:** `lib/features/items/data/item_form_controller.dart`, `lib/features/items/ui/item_form_screen.dart`
**Commit:** `46c608d`
**Applied fix:** Moved `_deletedAttachmentIndex = index` assignment to after `await _repository.deleteAttachment(...)` so a thrown network error does not poison the undo index. Wrapped `onDeleteSaved` callback in `item_form_screen.dart` with `try/catch` that shows an error snackbar instead of dropping the unhandled Future rejection.

---

### CR-03: `_ImageThumbnail` uses `Image.asset` for local filesystem paths

**Files modified:** `lib/features/items/ui/widgets/attachment_queued_row.dart`
**Commit:** `419cb98`
**Applied fix:** Added `dart:io` and `package:flutter/foundation.dart` imports. Replaced `Image.asset(filePath, ...)` with `Image.file(File(filePath), ...)`. Added `kIsWeb` guard that returns a generic icon on web (where `dart:io` is unavailable). Removed the ineffective synchronous `try/catch` wrapper.

---

### CR-04: OCR undo always restores `purchaseTime` to `null` regardless of pre-OCR state

**Files modified:** `lib/features/items/data/item_form_controller.dart`
**Commit:** `844fc44`
**Applied fix:** Added `ocrChangedPurchaseDate` boolean field to `ItemFormState` (constructor, `initial`, field declaration, `copyWith`). Set it to `true` only in `_ocrReceiptSilent` when the date branch actually fires. Updated `undoOcrFill` to use `state.ocrChangedPurchaseDate` as the guard instead of the ambiguous `preOcrPurchaseDate != state.purchaseTime` comparison that incorrectly cleared the date when OCR never touched it.
**Note:** Requires human verification of the boolean-guard logic correctness.

---

### CR-05: Saved-photo `SizedBox` widgets inside `ReorderableListView.children`

**Files modified:** `lib/features/items/ui/widgets/item_form_attachment_section.dart`
**Commit:** `051e725`
**Applied fix:** Split `_buildPhotoCategory` so only queued drafts go into `reorderableChildren` passed to `ReorderableListView`. Saved photos are now rendered as direct `ExpansionTile.children` entries below the `ReorderableListView`, completely outside the reorderable index space. Added a guard so `ReorderableListView` is omitted when no queued drafts exist.

---

### WR-03: `renameSavedAttachment` throws `StateError` — caller does not catch it

**Files modified:** `lib/features/items/data/item_form_controller.dart`
**Commit:** `09bd9b4`
**Applied fix:** Replaced `firstWhere(..., orElse: () => throw StateError(...))` with a nullable `cast<ItemAttachment?>().firstWhere(..., orElse: () => null)` and an early-return guard `if (att == null) return;`. Prevents an uncaught Future rejection in the UI callback.

---

### WR-05: `_deletedAttachmentIndex` is instance state on the controller, not per-attachment

**Files modified:** `lib/features/items/data/item_form_controller.dart`
**Commit:** `71cefc7`
**Applied fix:** Replaced `int? _deletedAttachmentIndex` with `Map<String, int> _deletedAttachmentIndices` keyed by `attachmentId`. Each delete stores its own original index. `undoDeleteAttachment` looks up the specific ID and removes it after use, so sequential deletes each preserve the correct re-insertion position.

---

### WR-06: `FocusNode()` created inline in `build()` — leaks on every rebuild

**Files modified:** `lib/features/items/ui/widgets/attachment_queued_row.dart`, `lib/features/items/ui/widgets/attachment_saved_row.dart`
**Commit:** `abcdce3`
**Applied fix:** Added `late FocusNode _keyboardListenerFocusNode` to the `State` class in both widgets. Initialised in `initState`, disposed in `dispose`. Replaced inline `FocusNode()` in the `KeyboardListener` with `_keyboardListenerFocusNode`.

---

## Skipped Issues

### WR-01: `_uploadQueuedMedia` triggers OCR on the last receipt attachment of any prior upload

**File:** `lib/features/items/data/item_form_controller.dart:916-921`
**Reason:** The fix requires matching the newly-uploaded attachment by title, count comparison, or returned ID. The current `uploadAttachment` repository contract does not directly return the new attachment ID separately from the full `ItemDetail`. Fixing this correctly requires a repository-level contract change (return the new attachment ID, or return attachment count before/after). Skipped to avoid introducing a larger repository refactor in this fix pass — recommend as a follow-up task.
**Original issue:** OCR fires on the last existing receipt rather than the just-uploaded one when prior receipts exist.

---

### WR-02: `reorderQueuedPhotos` does not guard against `newIndex >= photos.length` after removal

**File:** `lib/features/items/data/item_form_controller.dart:601-613`
**Reason:** The reviewer explicitly noted this is addressed together with CR-05. CR-05 has been fixed (saved photos removed from `ReorderableListView`), so `newIndex` is now bounded by `photoDrafts.length` and the clamp in `reorderQueuedPhotos` is correct. No separate code change needed here; the root cause was CR-05.

---

### WR-04: `ocrFailed` transient signal pattern is unsound under rapid state changes

**File:** `lib/features/items/data/item_form_controller.dart:716-719`, `lib/features/items/ui/item_form_screen.dart:99-113`
**Reason:** The fix requires replacing the boolean flag with a counter or an error queue, which is a design-level change to the OCR failure signalling protocol. This would require updates to the `clearOcrFailed` API and the `ref.listen` consumer. The current pattern is broken only when two concurrent OCR calls fail in the same upload batch (which requires multiple receipt files in a single save). Deferred as a follow-up to avoid scope creep; the single-receipt case is unaffected.

---

### WR-07: Camera and gallery options always shown for non-photo categories

**File:** `lib/features/items/ui/widgets/attachment_source_sheet.dart:170-188`
**Reason:** The reviewer noted this is primarily a product design decision. Whether camera/gallery should be available for `warranty`/`manual` categories depends on intended UX. Skipped to avoid changing product behaviour without explicit product sign-off.

---

_Fixed: 2026-05-15T11:45:00+02:00_
_Fixer: Claude (gsd-code-fixer)_
_Iteration: 1_
