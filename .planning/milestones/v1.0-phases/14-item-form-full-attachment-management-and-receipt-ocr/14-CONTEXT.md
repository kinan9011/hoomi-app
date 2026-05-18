# Phase 14: Item Form — Full Attachment Management and Receipt OCR - Context

**Gathered:** 2026-05-15
**Status:** Ready for planning

<domain>
## Phase Boundary

Replace the basic photo-only attachment section in the item create/edit form with full per-category file management (photo, warranty, manual, attachment, receipt) and OCR auto-fill for receipts. Covers: category picker UI, multi-source file selection (gallery + camera + file picker for PDFs), attachment list grouped by category with inline rename and delete, receipt OCR auto-fill, and desktop drag-and-drop photo reorder. Does NOT touch the item detail screen attachment tab (Phase 12 territory).

</domain>

<decisions>
## Implementation Decisions

### Attachment Section Layout
- Upload trigger: "Add attachment" button → bottom sheet with category chips (photo / warranty / manual / attachment / receipt) → then source picker for the selected category
- Queued uploads displayed grouped per category (expandable/collapsible sections)
- Edit mode: existing saved attachments shown below queued items, read-only with delete button
- Drag-and-drop reorder scoped to photos only (preserves the `primary` concept)

### File Source Selection
- Add `file_picker` package — enables PDF/doc support for warranty, manual, and receipt categories
- Camera capture available for all categories via `image_picker` camera mode
- Receipt category: gallery + camera + file picker (PDF receipts)
- MIME type filtering per category: photo → images only; warranty/manual → any file; receipt → images + PDF; attachment → any file

### Receipt OCR UX
- OCR triggered automatically after receipt upload completes (no extra tap needed)
- Result displayed via SnackBar/banner: "Receipt scanned — fields pre-filled" with undo option
- On OCR API failure: silent toast "Couldn't read receipt — fill fields manually"
- Fields auto-filled only if currently empty: `purchasePrice`, `vendor`, `purchaseDate`

### Edit-Mode Attachment Actions
- Rename (edit title): inline tap-to-edit title field in the attachment row within the form
- Delete: swipe-to-dismiss or trailing delete icon (same pattern as Phase 13 custom fields)
- Visual distinction: queued = "Pending" chip badge; saved = normal appearance
- Upload progress: linear progress indicator per file during save operation

### Claude's Discretion
- Exact widget naming and file structure for the new attachment section widget
- Whether to use `ReorderableListView` or custom drag handle for photo reorder
- Internal state structure for per-category grouping in `item_form_controller.dart`
- Whether OCR is a separate controller method or inline within `_uploadQueuedMedia`

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `ItemAttachment` model — `type` string field already supports photo/attachment/warranty/manual/receipt
- `ItemMediaUploadDraft` — has `type`, `filePath`, `bytes`, `mimeType` fields; `type` defaults to 'attachment'
- `uploadAttachment()` in `items_repository.dart` — already sends `type` in multipart form data
- `image_picker: ^1.1.2` — already in pubspec; supports gallery + camera
- `ItemAttachmentSheet` / `ItemAttachmentRow` — existing display widgets usable as reference for new form widgets
- `item_form_controller.dart` — has `queuedMedia`/`failedMedia` lists and `_uploadQueuedMedia()` method
- Phase 13 swipe-to-dismiss pattern from `ItemCustomFieldsEditor` — reuse for attachment delete

### Established Patterns
- Freezed models for all data classes (`@freezed`)
- Riverpod `StateNotifier` for form controllers
- `HoomiCard` + `HoomiSpacing` for consistent form section layout
- `ExpansionTile` used elsewhere for collapsible sections
- `items_repository.dart` uses `_guard()` wrapper for all API calls

### Integration Points
- `item_form_controller.dart`: extend state with per-category grouping; add `setQueuedMedia` variants; add `ocrReceipt()` method; update `_uploadQueuedMedia()` to emit per-file progress
- `items_repository.dart`: add `ocrReceipt(String itemId, String attachmentId)` → `POST /ocr/receipt`; returns `OcrReceiptResult`
- `item_form_screen.dart`: replace `ItemFormMediaPreview` with new `ItemFormAttachmentSection` widget
- New model: `OcrReceiptResult` with `purchasePrice`, `vendor`, `purchaseDate` nullable fields
- `pubspec.yaml`: add `file_picker` package

</code_context>

<specifics>
## Specific Ideas

No specific UI reference beyond the ROADMAP description — open to standard Material 3 approaches consistent with the existing form sections.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>
