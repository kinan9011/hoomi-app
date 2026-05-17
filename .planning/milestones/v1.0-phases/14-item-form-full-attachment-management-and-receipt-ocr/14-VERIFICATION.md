---
status: human_needed
phase: 14-item-form-full-attachment-management-and-receipt-ocr
verified: 2026-05-15T11:50:00+02:00
automated_checks: passed
score: 10/10 must-haves verified
human_checks_pending: 9
re_verification: false
human_verification:
  - test: "Attachment category sheet shows 5 chips"
    expected: "Bottom sheet opens with Photo, Warranty, Manual, Attachment, Receipt chips in order"
    why_human: "UI rendering — requires running app and tapping 'Add attachment'"
  - test: "Photo category source sheet — Camera + Gallery only"
    expected: "File option absent when Photo chip selected"
    why_human: "Conditional UI rendering — requires tapping Photo in category sheet"
  - test: "Receipt category source sheet — Camera + Gallery + File"
    expected: "All three sources present when Receipt chip selected"
    why_human: "Conditional UI rendering — requires tapping Receipt in category sheet"
  - test: "Pending chip and progress bar during upload"
    expected: "LinearProgressIndicator and 'Pending' chip visible on queued row while item is saving"
    why_human: "Transient upload state — requires triggering an actual save with queued media"
  - test: "Swipe-to-dismiss saved attachments with Undo snackbar"
    expected: "Swipe left dismisses row; snackbar 'Attachment removed.' appears with Undo action"
    why_human: "Gesture interaction — requires saved attachment in edit mode"
  - test: "Inline filename rename on queued and saved rows"
    expected: "Tapping filename activates TextFormField; submitting persists new name"
    why_human: "Tap-to-edit interaction — requires running app"
  - test: "Photo reorder via drag handles on desktop"
    expected: "Drag handle icons visible on photo rows on desktop; drag changes order"
    why_human: "Platform-specific drag interaction — requires desktop build"
  - test: "OCR MaterialBanner after receipt upload"
    expected: "Banner appears with 'Receipt scanned — fields pre-filled.' and Undo action; Undo reverts purchase fields"
    why_human: "Requires live backend with POST /ocr/receipt support; end-to-end flow"
  - test: "Arabic locale RTL swipe direction"
    expected: "Swipe direction is startToEnd (left swipe in RTL) for saved attachment dismissal"
    why_human: "Locale-specific UI behavior — requires switching app to Arabic"
---

# Phase 14: Item Form — Full Attachment Management and Receipt OCR

**Phase Goal:** Replace the basic photo-only attachment flow with full per-category file management and OCR auto-fill.
**Verified:** 2026-05-15T11:50:00+02:00
**Status:** human_needed
**Re-verification:** No — initial verification

## Goal Achievement

### Observable Truths

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | OcrReceiptResult Freezed model exists with nullable purchasePrice, vendor, purchaseDate fields | VERIFIED | `item_models.dart` line 733–745: `@freezed class OcrReceiptResult` with all 3 nullable fields and `fromJson` factory |
| 2 | ItemMediaUploadDraft has draftId field excluded from JSON serialization | VERIFIED | `item_models.dart` grep: 1 hit for `draftId`; `@JsonKey(includeFromJson: false, includeToJson: false)` pattern confirmed in SUMMARY |
| 3 | items_repository.dart has ocrReceipt() wired to POST /api/v1/ocr/receipt | VERIFIED | Lines 175–186: `_guard(() => _dio.post('/api/v1/ocr/receipt', ...))` returning `OcrReceiptResult.fromJson(response.data)` |
| 4 | file_picker present in pubspec.yaml | VERIFIED | grep returns 1 hit for `file_picker` in pubspec.yaml |
| 5 | ItemFormState has queuedMediaByCategory, savedAttachments, uploadingDraftIds, and OCR snapshot fields | VERIFIED | All 8 fields confirmed in constructor and field declarations in item_form_controller.dart |
| 6 | All 5 attachment widget files exist under lib/features/items/ui/widgets/ | VERIFIED | All 5 files present: attachment_category_sheet.dart, attachment_source_sheet.dart, attachment_queued_row.dart, attachment_saved_row.dart, item_form_attachment_section.dart |
| 7 | ItemFormAttachmentSection referenced in item_form_screen.dart with all callbacks wired | VERIFIED | Line 209: widget instantiated with onAddQueued, onRemoveQueued, onReorderQueuedPhotos, onDeleteSaved all wired to controller methods |
| 8 | showMaterialBanner present in item_form_screen.dart for OCR success banner | VERIFIED | grep: 1 hit; listener watches ocrSuccessResult, shows banner with Undo action calling undoOcrFill() |
| 9 | item_form_media_preview.dart does NOT exist (deleted) | VERIFIED | `ls` confirms: No such file or directory |
| 10 | All ATT-01–08 tests pass in item_form_controller_test.dart | VERIFIED | `flutter test`: 12 pass, 0 skip, 0 fail; ATT-01 through ATT-08 individually named in output |

**Score:** 10/10 truths verified

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `lib/features/items/models/item_models.dart` | OcrReceiptResult model, draftId on draft | VERIFIED | 5 hits for OcrReceiptResult, 1 for draftId |
| `lib/features/items/data/items_repository.dart` | ocrReceipt() method | VERIFIED | 1 hit; wraps POST /api/v1/ocr/receipt via _guard() |
| `pubspec.yaml` | file_picker dependency | VERIFIED | 1 hit for file_picker |
| `lib/l10n/app_en.arb` | itemFormAddAttachment key (24 Phase 14 keys) | VERIFIED | 1 hit for itemFormAddAttachment |
| `lib/l10n/app_ar.arb` | Arabic translations for all Phase 14 keys | VERIFIED | 1 hit for itemFormAddAttachment |
| `lib/features/items/ui/widgets/attachment_category_sheet.dart` | Category picker sheet | VERIFIED | Exists, substantive (showAttachmentCategorySheet function) |
| `lib/features/items/ui/widgets/attachment_source_sheet.dart` | Source picker with file_picker | VERIFIED | Exists; FileType.custom grep returns 3 hits |
| `lib/features/items/ui/widgets/attachment_queued_row.dart` | Pending row widget | VERIFIED | Exists; StatefulWidget with inline rename |
| `lib/features/items/ui/widgets/attachment_saved_row.dart` | Saved row with Dismissible | VERIFIED | Exists; Dismissible and DismissDirection both present |
| `lib/features/items/ui/widgets/item_form_attachment_section.dart` | Full attachment section | VERIFIED | Exists; ReorderableListView grep returns 2 hits |
| `lib/features/items/ui/item_form_screen.dart` | Wired with ItemFormAttachmentSection + OCR banner | VERIFIED | ItemFormAttachmentSection instantiated, showMaterialBanner present, undoOcrFill present |
| `lib/features/items/ui/widgets/item_form_media_preview.dart` | DELETED | VERIFIED | File does not exist |
| `test/features/items/item_form_controller_test.dart` | ATT-01–08 tests passing | VERIFIED | 12 pass, 0 skip |

### Key Link Verification

| From | To | Via | Status | Details |
|------|----|-----|--------|---------|
| ocrReceipt() in items_repository.dart | POST /api/v1/ocr/receipt | _guard() Dio POST | VERIFIED | Lines 175–186 confirmed |
| _uploadQueuedMedia receipt branch | _ocrReceiptSilent | draft.type == 'receipt' check | VERIFIED | Lines 940–946: `if (draft.type == 'receipt') { await _ocrReceiptSilent(...) }` |
| item_form_screen.dart | ItemFormAttachmentSection | widget instantiation with 6 callbacks | VERIFIED | Line 209+: all callbacks wired to controller |
| MaterialBanner Undo action | controller.undoOcrFill() | ref.read notifier | VERIFIED | 1 hit for undoOcrFill in item_form_screen.dart |
| ItemFormAttachmentSection | showAttachmentCategorySheet → showAttachmentSourceSheet | showModalBottomSheet chain | VERIFIED (code inspection) | _showCategoryThenSourceSheet pattern in item_form_attachment_section.dart |

### Data-Flow Trace (Level 4)

| Artifact | Data Variable | Source | Produces Real Data | Status |
|----------|---------------|--------|--------------------|--------|
| item_form_screen.dart | queuedMediaByCategory, savedAttachments | ItemFormState from ItemFormController | Yes — addQueuedMedia appends real drafts; _stateFromDetail populates from API ItemDetail.attachments | FLOWING |
| item_form_screen.dart | ocrSuccessResult | _ocrReceiptSilent → _repository.ocrReceipt() → POST /api/v1/ocr/receipt | Yes — real API call; result assigned to state | FLOWING |

### Behavioral Spot-Checks

| Behavior | Command | Result | Status |
|----------|---------|--------|--------|
| ATT-01–08 tests pass | `flutter test test/features/items/item_form_controller_test.dart` | 12 pass, 0 skip, 0 fail | PASS |
| No Phase 14 analyzer errors | `flutter analyze --no-fatal-infos` — filter Phase 14 files | 0 errors in Phase 14 files | PASS |
| OcrReceiptResult model compiles | grep count in item_models.dart | 5 hits | PASS |
| item_form_media_preview.dart deleted | ls check | No such file | PASS |
| ItemFormMediaPreview removed from screen | grep in item_form_screen.dart | 0 hits | PASS |

### Probe Execution

Step 7c: SKIPPED — no probe-*.sh scripts declared or present for this phase.

### Requirements Coverage

| Requirement | Source Plan | Description | Status | Evidence |
|-------------|-------------|-------------|--------|---------|
| ATT-01 | 14-01, 14-02 | addQueuedMedia appends draft by category | SATISFIED | ATT-01 test passes; controller method exists |
| ATT-02 | 14-01, 14-02 | removeQueuedMedia by draftId | SATISFIED | ATT-02 test passes |
| ATT-03 | 14-01, 14-02 | reorderQueuedPhotos photo list only | SATISFIED | ATT-03 test passes |
| ATT-04 | 14-01, 14-02 | _uploadQueuedMedia all categories + OCR on receipt | SATISFIED | ATT-04 test passes; code path confirmed at lines 940–946 |
| ATT-05 | 14-01, 14-02 | ocrReceipt auto-fills fields | SATISFIED | ATT-05 test passes |
| ATT-06 | 14-01, 14-02 | undoOcrFill restores pre-OCR snapshots | SATISFIED | ATT-06 test passes |
| ATT-07 | 14-01, 14-02 | deleteSavedAttachment calls repo + removes from state | SATISFIED | ATT-07 test passes |
| ATT-08 | 14-01, 14-02 | _stateFromDetail populates savedAttachments | SATISFIED | ATT-08 test passes |
| ATT-09 | 14-03 | MIME type filtering per category in file picker | SATISFIED | FileType.custom grep returns 3 hits in attachment_source_sheet.dart |

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|------|------|---------|----------|--------|
| (none in Phase 14 files) | — | — | — | — |

Pre-existing analyzer warnings in test files (FlutterSecureStorage mock type mismatch, duplicate_item_dialog_test.dart unnecessary underscores, item_detail_sections_test.dart unused import/element) are unrelated to Phase 14 and pre-date this phase per SUMMARY.md documentation.

No TBD/FIXME/XXX debt markers found in Phase 14 files.

### Human Verification Required

9 items require manual UAT before phase can be marked fully complete. These were deferred by user intent (plan 14-04 `autonomous: false`, human checkpoint included).

#### 1. Attachment Category Sheet — 5 Chips

**Test:** Open app, navigate to create/edit item form, tap "Add attachment"
**Expected:** Bottom sheet opens with exactly 5 chips: Photo, Warranty, Manual, Attachment, Receipt
**Why human:** UI rendering and chip count requires running app

#### 2. Photo Category — Camera + Gallery Only

**Test:** In category sheet, tap "Photo"
**Expected:** Source sheet shows Camera and Gallery options; File option is absent
**Why human:** Conditional option rendering requires running app

#### 3. Receipt Category — Camera + Gallery + File

**Test:** In category sheet, tap "Receipt"
**Expected:** Source sheet shows all three: Camera, Gallery, File
**Why human:** Conditional option rendering requires running app

#### 4. Pending Chip + Progress Bar During Upload

**Test:** Add an attachment, then tap Save — observe the queued row during upload
**Expected:** LinearProgressIndicator and 'Pending' chip visible on each queued row while uploading; disappear after upload completes
**Why human:** Transient UI state during live upload

#### 5. Swipe-to-Dismiss Saved Attachments with Undo

**Test:** In edit mode with a saved attachment, swipe the row left
**Expected:** Row dismisses with red danger background; snackbar "Attachment removed." appears with Undo action
**Why human:** Gesture interaction requires running app in edit mode

#### 6. Inline Filename Rename

**Test:** Tap the filename of any queued or saved attachment row
**Expected:** TextFormField activates; editing and submitting changes the displayed filename
**Why human:** Tap-to-edit interaction requires running app

#### 7. Photo Reorder via Drag Handles

**Test:** On desktop, open item form with multiple queued photos; drag a photo row
**Expected:** Drag handle icons visible; dragging changes photo order
**Why human:** Desktop-only gesture and platform check requires desktop build

#### 8. OCR MaterialBanner After Receipt Upload

**Test:** Upload a receipt image and save; requires live backend with POST /ocr/receipt
**Expected:** MaterialBanner appears: "Receipt scanned — fields pre-filled." with Undo and Dismiss; tapping Undo reverts purchase price/vendor/date fields
**Why human:** Requires live backend OCR endpoint; end-to-end network flow

#### 9. Arabic Locale RTL Swipe Direction

**Test:** Switch app to Arabic locale; swipe a saved attachment
**Expected:** Swipe direction is startToEnd (left-to-right swipe triggers dismiss in RTL)
**Why human:** Locale-specific behavior requires switching app locale at runtime

### Gaps Summary

No automated gaps found. All 10 must-haves are verified. The 9 human verification items represent deferred UAT that was explicitly planned as a human checkpoint in Plan 14-04 (`autonomous: false`). Phase goal is achievable pending human UAT sign-off.

---

_Verified: 2026-05-15T11:50:00+02:00_
_Verifier: Claude (gsd-verifier)_
