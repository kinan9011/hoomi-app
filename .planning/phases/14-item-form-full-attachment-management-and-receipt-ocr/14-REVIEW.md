---
phase: 14-item-form-full-attachment-management-and-receipt-ocr
reviewed: 2026-05-15T00:00:00Z
depth: standard
files_reviewed: 12
files_reviewed_list:
  - lib/features/items/data/item_form_controller.dart
  - lib/features/items/data/items_repository.dart
  - lib/features/items/models/item_models.dart
  - lib/features/items/ui/item_form_screen.dart
  - lib/features/items/ui/widgets/attachment_category_sheet.dart
  - lib/features/items/ui/widgets/attachment_queued_row.dart
  - lib/features/items/ui/widgets/attachment_saved_row.dart
  - lib/features/items/ui/widgets/attachment_source_sheet.dart
  - lib/features/items/ui/widgets/item_form_attachment_section.dart
  - test/features/items/item_form_controller_test.dart
  - test/features/items/item_form_screen_test.dart
  - test/features/items/item_media_test.dart
findings:
  critical: 5
  warning: 7
  info: 3
  total: 15
status: issues_found
---

# Phase 14: Code Review Report

**Reviewed:** 2026-05-15T00:00:00Z
**Depth:** standard
**Files Reviewed:** 12
**Status:** issues_found

## Summary

Phase 14 adds per-category attachment management (`queuedMediaByCategory`, `savedAttachments`, `uploadingDraftIds`), OCR auto-fill with undo, and five new widget files. The core data flow is sound, but several correctness bugs exist: the undo snackbar for saved-attachment deletion is non-functional (callback is empty), the OCR undo always restores `purchaseTime` to `null` regardless of the pre-OCR state, `_ImageThumbnail` uses `Image.asset` for local file paths (wrong API), and the ReorderableListView receives saved-photo widgets that have no reorder keys accepted by Flutter's reorder mechanism. A race condition in `deleteSavedAttachment` means a UI update applies even when the network delete fails. There are also significant code duplication and missing error propagation issues.

---

## Critical Issues

### CR-01: Undo snackbar for saved-attachment deletion does nothing

**File:** `lib/features/items/ui/widgets/attachment_saved_row.dart:86-89`
**Issue:** The `SnackBarAction` for undo has an empty `onPressed` body — the callback performs no action. The comment says "Undo is handled by the parent widget via callback" but there is no undo callback parameter on `AttachmentSavedRow`. `undoDeleteAttachment` exists on the controller but the widget has no way to call it. Users see an Undo button that silently does nothing.
**Fix:** Add an `onUndo` callback parameter and wire it up:
```dart
// AttachmentSavedRow constructor
final VoidCallback? onUndo;

// In SnackBarAction:
onPressed: () {
  widget.onUndo?.call();
},
```
Then in `item_form_attachment_section.dart`, pass `onUndo` from the parent which calls `controller.undoDeleteAttachment(...)`.

---

### CR-02: `deleteSavedAttachment` updates state after a failed network delete

**File:** `lib/features/items/data/item_form_controller.dart:656-665`
**Issue:** If `_repository.deleteAttachment` throws (network error, 4xx, 5xx), the `await` propagates the exception to the caller but the state mutation at lines 664-665 is **never reached** — that part is actually correct. However, `_deletedAttachmentIndex` is set on line 662 **before** the repository call. If the network call throws, the index is poisoned; any subsequent call to `undoDeleteAttachment` for a different attachment will insert at the wrong position (the index from the failed delete). More critically, the optimistic-delete flow has no try/catch: the outer caller (`item_form_screen.dart`) does not catch the exception from `onDeleteSaved`, so the thrown error is unhandled and the widget tree will encounter an uncaught `Future` error at the `void Function(String)` callback boundary.
**Fix:**
```dart
Future<void> deleteSavedAttachment(String attachmentId) async {
  final itemId = state.itemId ?? state.args.itemId;
  if (itemId == null) return;
  final list = state.savedAttachments;
  final index = list.indexWhere((a) => a.id == attachmentId);
  if (index < 0) return;
  try {
    await _repository.deleteAttachment(itemId, attachmentId);
  } catch (e) {
    // Do not update state or index on failure; surface error if needed
    rethrow;
  }
  _deletedAttachmentIndex = index;
  final updated = List<ItemAttachment>.from(list)..removeAt(index);
  state = state.copyWith(savedAttachments: updated);
}
```
Also, the `onDeleteSaved` callback in `item_form_screen.dart` (line 234) should be wrapped in a try/catch or converted to `() async { try { await ...; } catch (_) { /* show snackbar */ } }`.

---

### CR-03: `_ImageThumbnail` uses `Image.asset` for local filesystem paths

**File:** `lib/features/items/ui/widgets/attachment_queued_row.dart:233-244`
**Issue:** `Image.asset` loads images from the Flutter asset bundle (bundled in the APK/IPA). For a file path such as `/tmp/photo.jpg` coming from the camera/gallery, `Image.asset` will always fail silently to the `errorBuilder`. The correct API for local filesystem paths on mobile is `Image.file(File(filePath))`. On web, `filePath` is empty and bytes should be used instead.
**Fix:**
```dart
// In _ImageThumbnail.build():
import 'dart:io';
import 'package:flutter/foundation.dart';

Widget build(BuildContext context) {
  if (kIsWeb) {
    return const Icon(Icons.insert_drive_file_outlined);
  }
  return Image.file(
    File(filePath),
    fit: BoxFit.cover,
    errorBuilder: (context2, e, s) =>
        const Icon(Icons.insert_drive_file_outlined),
  );
}
```
The surrounding `try/catch` is also ineffective because `Image.file` is synchronous construction — exceptions only surface asynchronously via `errorBuilder`.

---

### CR-04: OCR undo always restores `purchaseTime` to `null` regardless of pre-OCR state

**File:** `lib/features/items/data/item_form_controller.dart:727-739`
**Issue:** In `undoOcrFill()`, the call is:
```dart
purchaseTime: state.preOcrPurchaseDate,
setPurchaseTime: state.preOcrPurchaseDate != state.purchaseTime,
```
`preOcrPurchaseDate` is only set when `state.purchaseTime == null && result.purchaseDate != null` (line 700-702). In that branch, `snapshotDate = state.purchaseTime` which is `null`. So `preOcrPurchaseDate` is `null` in **all** cases where it is set. The undo therefore unconditionally clears `purchaseTime`. This is correct for the narrow case (date was null before OCR), but the field `preOcrPurchaseDate` is stored as a nullable `DateTime?` with no sentinel to distinguish "snapshot was null because it was empty" from "no snapshot was taken". If OCR did not fill the date (because `purchaseTime` was already non-null), `preOcrPurchaseDate` remains `null`, and `undoOcrFill` passes `purchaseTime: null` + `setPurchaseTime: false` — which leaves `purchaseTime` unchanged via the `copyWith` logic. This is accidentally correct, but the `setPurchaseTime` condition `state.preOcrPurchaseDate != state.purchaseTime` is wrong: when the user had a non-null date before OCR and OCR did NOT change it, `preOcrPurchaseDate` is `null` and `purchaseTime` is non-null, so `setPurchaseTime` evaluates to `true`, causing undo to **clear** the purchase date even though OCR never touched it.

**Fix:** Use a tri-state sentinel or a dedicated boolean flag `ocrChangedDate`:
```dart
// In state: add bool ocrChangedPurchaseDate = false
// In _ocrReceiptSilent: set ocrChangedPurchaseDate: true only when date is actually set
// In undoOcrFill:
purchaseTime: state.ocrChangedPurchaseDate ? state.preOcrPurchaseDate : state.purchaseTime,
setPurchaseTime: state.ocrChangedPurchaseDate,
```

---

### CR-05: `ReorderableListView` children include saved-photo `SizedBox` widgets without valid reorder keys

**File:** `lib/features/items/ui/widgets/item_form_attachment_section.dart:189-199, 207-215`
**Issue:** `_buildPhotoCategory` inserts saved photos into the `children` list passed to `ReorderableListView` (lines 189-199). `ReorderableListView` calls `onReorder` for every item in its `children` list, including the saved-photo rows. When a user drags a queued photo below a saved photo, `onReorderQueuedPhotos` is called with `newIndex >= photoDrafts.length`, which `reorderQueuedPhotos` in the controller passes to `photos.insert(newIndex.clamp(0, photos.length), item)`. The clamp protects against out-of-bounds but the semantic result is wrong: re-ordering a queued photo "after" a saved photo places it at the end of the queued list, not after the saved photo in the combined view. More critically, `ReorderableListView` does not distinguish draggable vs. non-draggable children: the drag handle is only added for queued drafts, but the saved-photo `SizedBox` items are still valid drag targets with index positions in the reorder list, making the index arithmetic incorrect.

**Fix:** Separate saved photos from the `ReorderableListView`. Saved photos should be rendered in a plain `Column` **outside** the `ReorderableListView`, or at minimum be wrapped with `IgnorePointer`/`AbsorbPointer` for the drag interaction and documented that their indices are excluded from `onReorder`.

---

## Warnings

### WR-01: `_uploadQueuedMedia` triggers OCR on the **last** receipt attachment of any prior upload, not just the one just uploaded

**File:** `lib/features/items/data/item_form_controller.dart:916-921`
**Issue:** After uploading a receipt draft, the code runs:
```dart
final uploadedAtt = detail.attachments
    .where((a) => a.type == 'receipt')
    .lastOrNull;
```
`detail` is the full `ItemDetail` returned by `uploadAttachment`, which contains **all** existing attachments for the item — including any receipts from previous saves. If the item already had a receipt before this upload, `.lastOrNull` may return the old receipt, and OCR is triggered for the wrong attachment ID. This produces incorrect field auto-fill.
**Fix:** Match on attachment title/name or store and compare the count before/after upload to identify the newly added attachment.

---

### WR-02: `reorderQueuedPhotos` does not guard against `newIndex >= photos.length` after removal

**File:** `lib/features/items/data/item_form_controller.dart:601-613`
**Issue:** Flutter's `ReorderableListView.onReorder` passes `newIndex` **after** the element is conceptually removed (i.e., if dragging from index 0 to 2 in a 3-item list, `newIndex` is 2, valid after removal). The controller comments "item is removed first, then inserted at the target index" and uses `.clamp(0, photos.length)`. After `removeAt(oldIndex)`, `photos.length` is `n-1`. The clamp upper bound is `photos.length` (which equals `n-1`), so `insert(n-1, item)` inserts at the second-to-last position. For the last valid position `insert(n-1, item)` is correct. **However**, as noted in CR-05, the combined `children` list passed to `ReorderableListView` includes saved photos. If there are `k` saved photos, `newIndex` can reach `photoDrafts.length + k`, and after the clamp, the item is always placed at the end of the queued list regardless of where the user dropped it. The clamp masks this silently.
**Fix:** Addressed together with CR-05 (remove saved photos from the `ReorderableListView`).

---

### WR-03: `renameSavedAttachment` throws `StateError` when attachment not found — caller does not catch it

**File:** `lib/features/items/data/item_form_controller.dart:634-651`
**Issue:** `state.savedAttachments.firstWhere(..., orElse: () => throw StateError(...))` throws synchronously inside an `async` method. The resulting Future rejection is not caught by the caller (`item_form_screen.dart` line 225-231, `onRenameSaved` callback). An uncaught Future in a UI callback is dropped silently in release mode and causes test failures in debug mode.
**Fix:** Wrap with try/catch or use `firstWhereOrNull` and return early:
```dart
final att = state.savedAttachments.firstWhereOrNull((a) => a.id == attachmentId);
if (att == null) return;
```

---

### WR-04: `ocrFailed` transient signal pattern is unsound under rapid state changes

**File:** `lib/features/items/data/item_form_controller.dart:716-719`, `lib/features/items/ui/item_form_screen.dart:99-113`
**Issue:** `ocrFailed` is set to `true` and the UI listens for the transition. The UI immediately calls `clearOcrFailed()` when it observes `true`. If two concurrent OCR calls fail (possible when two receipts are uploaded in the same `_uploadQueuedMedia` loop), the second `ocrFailed = true` emission may be consumed by the listener before the first `clearOcrFailed()` runs — or vice versa — causing one failure to be silently dropped. The `ref.listen` callback in `item_form_screen.dart` only checks `next == true`, so toggling `true → false → true` between frames may or may not fire. This is an inherent problem with boolean edge-trigger signalling in Riverpod.
**Fix:** Use a counter or a list of error messages instead of a boolean flag, or ensure only one receipt OCR call can be in flight at a time.

---

### WR-05: `_deletedAttachmentIndex` is instance state on the controller, not per-attachment

**File:** `lib/features/items/data/item_form_controller.dart:443`
**Issue:** The controller tracks `_deletedAttachmentIndex` as a single `int?`. If the user deletes attachment A (sets index to 3), then deletes attachment B before performing undo, calling `undoDeleteAttachment` with A's data will insert at the index saved for B (which may now be out of range or wrong). The undo snackbar is currently broken (CR-01), but once fixed, this will silently insert at the wrong position.
**Fix:** Store the deleted item + its index as a tuple keyed to the attachment ID, or clear `_deletedAttachmentIndex` in `deleteSavedAttachment` before setting a new one, making it strictly single-undo with per-delete correctness.

---

### WR-06: `FocusNode()` created inline in `build()` in two widget files — leaks on every rebuild

**File:** `lib/features/items/ui/widgets/attachment_queued_row.dart:125`, `lib/features/items/ui/widgets/attachment_saved_row.dart:152`
**Issue:** Inside `_isRenaming` branch, a `KeyboardListener` is built with `focusNode: FocusNode()` created inline. Every rebuild while renaming allocates a new `FocusNode` that is never disposed. This is a resource leak.
**Fix:** Move the `KeyboardListener`'s `FocusNode` to the `State` class, initialized in `initState` and disposed in `dispose`:
```dart
late FocusNode _keyboardListenerFocusNode;

@override
void initState() {
  super.initState();
  _keyboardListenerFocusNode = FocusNode();
  // ...
}

@override
void dispose() {
  _keyboardListenerFocusNode.dispose();
  // ...
  super.dispose();
}
```

---

### WR-07: `showAttachmentSourceSheet` — camera and gallery options always shown for non-photo categories

**File:** `lib/features/items/ui/widgets/attachment_source_sheet.dart:170-188`
**Issue:** Camera and gallery pickers are always shown for all categories including `receipt`, `warranty`, and `manual`. For a `manual` or `warranty`, picking from camera produces a JPEG named by timestamp (e.g., `image_picker_0000000001.jpg`) with no meaningful filename. More importantly, `_pickFromCamera` always hardcodes `mimeType: 'image/jpeg'`, even for categories where the user might expect a PDF. The camera option for `receipt` category is acceptable, but for `manual`/`warranty` it is misleading (the API accepts these JPEG files as `type: manual`, which may not be the intended behavior).

This is a product design choice but constitutes a correctness issue: the `type` field in the upload draft is set to the category string (e.g., `'warranty'`), but the actual file is always JPEG when picked from camera. If the backend validates MIME type against the attachment type, these uploads will fail silently (swallowed by the `catch (_)` in `_uploadQueuedMedia`).
**Fix:** Either restrict camera/gallery to `photo` and `receipt` categories only, or document the accepted behavior explicitly.

---

## Info

### IN-01: Duplicate `_categoryDisplayName` implementation across two files

**File:** `lib/features/items/ui/widgets/item_form_attachment_section.dart:106-121` and `lib/features/items/ui/widgets/attachment_source_sheet.dart:195-210`
**Issue:** Identical `switch`-based `_categoryDisplayName` function exists in both files. The category icon map is also duplicated between `attachment_category_sheet.dart` and `item_form_attachment_section.dart`.
**Fix:** Extract to a shared utility file (e.g., `lib/features/items/ui/widgets/attachment_utils.dart`).

---

### IN-02: `queuedMedia` legacy field kept alongside new `queuedMediaByCategory` with unclear ownership

**File:** `lib/features/items/data/item_form_controller.dart:236, 267-268, 563-569, 896-899`
**Issue:** Both `queuedMedia` (legacy) and `queuedMediaByCategory` (new) coexist in `ItemFormState`. `setQueuedMedia` still writes to `queuedMedia`, and `_uploadQueuedMedia` uses a fallback `state.queuedMedia` when `queuedMediaDerived` is empty. This makes it possible for both fields to have data simultaneously, with the per-category map taking priority. The `queuedMediaDerived` derived getter silently prefers the new field. If `addQueuedMedia` and `setQueuedMedia` are called together (both code paths exist in tests), uploads may be duplicated or missed.
**Fix:** Either deprecate and remove `queuedMedia` / `setQueuedMedia`, or add an assertion that prevents both from being non-empty simultaneously.

---

### IN-03: Hardcoded English semantics labels in widget files

**File:** `lib/features/items/ui/widgets/attachment_queued_row.dart:153`, `lib/features/items/ui/widgets/attachment_saved_row.dart:181`
**Issue:** Semantics labels such as `'Rename attachment, ${widget.draft.name}'` and `'Uploading ${widget.draft.name}'` are hardcoded English strings not run through `AppLocalizations`. The app has l10n infrastructure already in place.
**Fix:** Add corresponding keys to the ARB files and use `l10n.attachmentRenameSemantics(widget.draft.name)` etc.

---

_Reviewed: 2026-05-15T00:00:00Z_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
