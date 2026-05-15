# Phase 14: Item Form — Full Attachment Management and Receipt OCR - Research

**Researched:** 2026-05-15
**Domain:** Flutter file picking, multipart upload, OCR integration, ReorderableListView, per-category attachment state management
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

**Attachment Section Layout**
- Upload trigger: "Add attachment" button → bottom sheet with category chips (photo / warranty / manual / attachment / receipt) → then source picker for the selected category
- Queued uploads displayed grouped per category (expandable/collapsible sections)
- Edit mode: existing saved attachments shown below queued items, read-only with delete button
- Drag-and-drop reorder scoped to photos only (preserves the `primary` concept)

**File Source Selection**
- Add `file_picker` package — enables PDF/doc support for warranty, manual, and receipt categories
- Camera capture available for all categories via `image_picker` camera mode
- Receipt category: gallery + camera + file picker (PDF receipts)
- MIME type filtering per category: photo → images only; warranty/manual → any file; receipt → images + PDF; attachment → any file

**Receipt OCR UX**
- OCR triggered automatically after receipt upload completes (no extra tap needed)
- Result displayed via SnackBar/banner: "Receipt scanned — fields pre-filled" with undo option
- On OCR API failure: silent toast "Couldn't read receipt — fill fields manually"
- Fields auto-filled only if currently empty: `purchasePrice`, `vendor`, `purchaseDate`

**Edit-Mode Attachment Actions**
- Rename (edit title): inline tap-to-edit title field in the attachment row within the form
- Delete: swipe-to-dismiss or trailing delete icon (same pattern as Phase 13 custom fields)
- Visual distinction: queued = "Pending" chip badge; saved = normal appearance
- Upload progress: linear progress indicator per file during save operation

### Claude's Discretion
- Exact widget naming and file structure for the new attachment section widget
- Whether to use `ReorderableListView` or custom drag handle for photo reorder
- Internal state structure for per-category grouping in `item_form_controller.dart`
- Whether OCR is a separate controller method or inline within `_uploadQueuedMedia`

### Deferred Ideas (OUT OF SCOPE)
None — discussion stayed within phase scope.
</user_constraints>

---

## Summary

Phase 14 replaces `ItemFormMediaPreview` (a single-gallery-photo widget) with a full multi-category attachment management section. The existing codebase already has the data layer primitives (`ItemAttachment`, `ItemMediaUploadDraft`, `uploadAttachment`, `updateAttachment`, `deleteAttachment`) and a working Phase 12 `ItemAttachmentSheet` for reference. The controller state already holds a flat `queuedMedia` list — this phase restructures it into `Map<String, List<ItemMediaUploadDraft>>` keyed by category string.

The three novel pieces are: (1) `file_picker` integration for PDF/doc picking alongside the existing `image_picker`, (2) receipt OCR auto-fill triggered post-upload via a new `POST /ocr/receipt` endpoint, and (3) `ReorderableListView` scoped to photos only for desktop drag reorder. All other patterns (swipe-to-dismiss, `ExpansionTile`, inline edit, snackbar feedback, `MaterialBanner`) exist in the codebase already.

The critical implementation risk is `ItemMediaUploadDraft` lacking a stable identity field — two drafts with the same filename cannot be distinguished in a list, which breaks swipe-dismiss undo and rename targeting. The planner must budget a field addition (`draftId`) to `ItemMediaUploadDraft` and a corresponding `build_runner` regeneration step.

**Primary recommendation:** Plan Wave 0 as model + data layer (add `draftId` to `ItemMediaUploadDraft`, add `OcrReceiptResult`, add `ocrReceipt` to repository), Wave 1 as controller state restructure, Wave 2 as new attachment section widgets, Wave 3 as OCR wiring and `item_form_screen.dart` swap.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Category picker UI | Frontend (Widget) | — | Pure UI sheet, no backend call |
| Source picker UI | Frontend (Widget) | — | Delegates to `image_picker`/`file_picker` platform APIs |
| Per-category queued state | Frontend (Controller) | — | `ItemFormController` owns form draft state |
| Queued upload on save | Frontend (Controller) → API | — | `_uploadQueuedMedia` drives `POST /v1/items/{id}/attachments` |
| Saved attachment delete | Frontend (Controller) → API | — | Controller calls `DELETE /v1/items/{id}/attachments/{aid}` |
| Saved attachment rename | Frontend (Controller) → API | — | Controller calls `PUT /v1/items/{id}/attachments/{aid}` |
| Photo reorder (queued) | Frontend (Controller) | — | Local list reorder, no API until save |
| Photo reorder (saved) | Frontend (Controller) → API | — | `PUT /v1/items/{id}/attachments/{aid}` per moved item |
| OCR trigger + auto-fill | Frontend (Controller) → API | — | `POST /ocr/receipt` after receipt upload; controller merges result into form state |
| Upload progress per file | Frontend (Widget) | Controller | Controller emits per-draft progress; widget renders `LinearProgressIndicator` |
| File picking (images) | Platform (`image_picker`) | — | Already present `^1.1.2` |
| File picking (PDF/doc) | Platform (`file_picker`) | — | New dependency `^8.0.3` |

---

## Standard Stack

### Core
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| `image_picker` | `^1.1.2` [VERIFIED: pubspec.yaml] | Camera + gallery image selection | Already in project; covers photo/warranty/manual/receipt camera and gallery sources |
| `file_picker` | `^8.0.3` [VERIFIED: pub.dev via WebSearch] | Native file explorer for PDF/doc | Only package needed for non-image file types on all platforms; actively maintained |
| `flutter_riverpod` | `^2.6.1` [VERIFIED: pubspec.yaml] | State management (`StateNotifier`) | Project standard |
| `freezed_annotation` + `freezed` | `^2.4.4` / `^2.5.7` [VERIFIED: pubspec.yaml] | Immutable model generation | Project standard for all data models |
| `dio` | `^5.7.0` [VERIFIED: pubspec.yaml] | HTTP + multipart upload | Project standard; `uploadAttachment` already uses `FormData` |

### Supporting
| Library | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| `build_runner` | `^2.4.13` [VERIFIED: pubspec.yaml] | Code generation for Freezed | Required after adding `draftId` field to `ItemMediaUploadDraft` and adding `OcrReceiptResult` |

### Alternatives Considered
| Instead of | Could Use | Tradeoff |
|------------|-----------|----------|
| `file_picker` | `open_file` | `open_file` opens files for viewing, not picking — wrong use case |
| `ReorderableListView` | `flutter_reorderable_list` (pub.dev) | Built-in `ReorderableListView` is sufficient; no extra dependency needed |
| `MaterialBanner` via `ScaffoldMessenger` | Inline `HoomiCard` banner | `ScaffoldMessenger` approach matches established snackbar pattern; preferred per UI-SPEC |

**Installation:**
```bash
flutter pub add file_picker
```

**Version verification:** `file_picker ^8.0.3` confirmed current as of 2025-11-18 via pub.dev search. [VERIFIED: WebSearch → pub.dev]

---

## Architecture Patterns

### System Architecture Diagram

```
User taps "Add attachment"
        │
        ▼
AttachmentCategorySheet (showModalBottomSheet)
  [Photo | Warranty | Manual | Attachment | Receipt]
        │ category selected
        ▼
AttachmentSourceSheet (showModalBottomSheet)
  [Camera | Gallery | File?]
        │ source selected
        ├─ image_picker (camera / gallery)
        └─ file_picker (file)
        │ XFile / PlatformFile returned
        ▼
ItemFormController.addQueuedMedia(category, draft)
  ├── state.queuedMediaByCategory[category].add(draft)
  └── if category == 'receipt' && state.itemId != null → ocrReceipt() [edit mode only]
        │
        ▼
ItemFormAttachmentSection (widget)
  ├── EmptyStateView (if no items in any category)
  └── Per-category ExpansionTile
        ├── AttachmentQueuedRow (for each draft)
        │     ├── Thumbnail / file icon
        │     ├── Inline rename (TextFormField on tap)
        │     ├── "Pending" Chip
        │     ├── LinearProgressIndicator (during upload)
        │     └── Delete IconButton
        └── AttachmentSavedRow (for each saved ItemAttachment)
              ├── Thumbnail / file icon
              ├── Inline rename (TextFormField on tap)
              ├── Dismissible (swipe → DELETE API)
              └── Drag handle (Photo category only, ReorderableListView)

On form Save:
  ItemFormController.save()
    └── _uploadQueuedMedia(itemId)
          ├── for each queued draft: POST /v1/items/{id}/attachments
          │     └── emit per-draft progress state
          └── for each receipt draft uploaded: ocrReceipt(itemId, attachmentId)
                ├── success → auto-fill purchasePrice/vendor/purchaseDate if empty
                │            → ScaffoldMessenger.showMaterialBanner(OCR result)
                └── failure → ScaffoldMessenger.showSnackBar(failure toast)
```

### Recommended Project Structure
```
lib/features/items/
├── data/
│   └── item_form_controller.dart   # extend: queuedMediaByCategory, ocrReceipt(), per-draft progress
├── models/
│   └── item_models.dart            # add: draftId to ItemMediaUploadDraft, OcrReceiptResult
├── ui/
│   └── widgets/
│       ├── item_form_media_preview.dart        # DELETE — replaced
│       ├── item_form_attachment_section.dart   # NEW: top-level section widget
│       ├── attachment_category_sheet.dart      # NEW: 5-chip category picker sheet
│       ├── attachment_source_sheet.dart        # NEW: source picker sheet
│       ├── attachment_queued_row.dart          # NEW: draft row with progress + rename
│       └── attachment_saved_row.dart           # NEW: saved row with Dismissible + rename
```

### Pattern 1: file_picker Usage (with MIME type filtering)
**What:** Pick files filtered by type using `FileType.custom` with extension list or `FileType.image`
**When to use:** Warranty/manual/receipt/attachment source = "File"

```dart
// Source: pub.dev/documentation/file_picker/latest
Future<PlatformFile?> _pickFile(String category) async {
  FileType type;
  List<String>? extensions;

  switch (category) {
    case 'photo':
      type = FileType.image;
    case 'receipt':
      type = FileType.custom;
      extensions = ['jpg', 'jpeg', 'png', 'pdf'];
    case 'warranty':
    case 'manual':
    case 'attachment':
    default:
      type = FileType.any;
  }

  final result = await FilePicker.platform.pickFiles(
    type: type,
    allowedExtensions: type == FileType.custom ? extensions : null,
    withData: false,       // use filePath, not bytes (consistent with image_picker)
    withReadStream: false,
  );
  return result?.files.firstOrNull;
}
```

**Key constraint:** `allowedExtensions` requires `type: FileType.custom`. Passing extensions with any other type throws `ArgumentError`. [VERIFIED: Context7 file_picker docs]

### Pattern 2: Adding `draftId` to `ItemMediaUploadDraft`
**What:** Stable per-draft identity for rename targeting, Dismissible keys, and undo snapshots
**When to use:** Required — current model has no id field; two drafts with identical filenames cannot be distinguished

```dart
// In item_models.dart — add draftId field
@freezed
class ItemMediaUploadDraft with _$ItemMediaUploadDraft {
  const factory ItemMediaUploadDraft({
    required String name,
    required String filePath,
    @Default('attachment') String type,
    @Default(false) bool primary,
    String? mimeType,
    String? draftId,   // ADD: unique per-draft; set at construction, not serialized to API
    @JsonKey(includeFromJson: false, includeToJson: false) List<int>? bytes,
  }) = _ItemMediaUploadDraft;
  ...
}
```

**Generation of draftId:** Use `DateTime.now().microsecondsSinceEpoch.toString()` or a simple counter — no `uuid` package needed. Assign in `addQueuedMedia()` controller method.

### Pattern 3: Per-Category State in Controller
**What:** Replace flat `queuedMedia: List<ItemMediaUploadDraft>` with categorized map
**When to use:** Required for category grouping

```dart
// In ItemFormState — new fields
final Map<String, List<ItemMediaUploadDraft>> queuedMediaByCategory;
// OCR undo snapshots (private in controller, not in state)
// Pre-fill snapshots stored directly on controller, not in immutable state

// In ItemFormState.initial — initialization
queuedMediaByCategory = const <String, List<ItemMediaUploadDraft>>{},
```

**Backward compatibility:** The existing `queuedMedia` getter used by `_uploadQueuedMedia` can be derived:
```dart
List<ItemMediaUploadDraft> get queuedMedia =>
    queuedMediaByCategory.values.expand((list) => list).toList();
```
This lets `_uploadQueuedMedia` and existing tests continue to work unchanged.

### Pattern 4: Per-Draft Upload Progress State
**What:** Track which drafts are currently uploading so widgets show `LinearProgressIndicator`
**When to use:** During `_uploadQueuedMedia`

```dart
// In ItemFormState — new field
final Set<String> uploadingDraftIds;   // draftId values currently in flight

// In _uploadQueuedMedia — emit progress state
for (final draft in allDrafts) {
  state = state.copyWith(uploadingDraftIds: {...state.uploadingDraftIds, draft.draftId!});
  try {
    final result = await _repository.uploadAttachment(itemId, draft);
    // OCR if receipt
    if (draft.type == 'receipt') {
      final receiptAttachment = result.attachments.lastWhere(
        (a) => a.type == 'receipt', orElse: () => result.attachments.last);
      await _ocrReceiptSilent(itemId, receiptAttachment.id);
    }
  } catch (_) {
    failed.add(draft);
  } finally {
    state = state.copyWith(
      uploadingDraftIds: state.uploadingDraftIds.difference({draft.draftId}),
    );
  }
}
```

### Pattern 5: ReorderableListView for Photo Category
**What:** Built-in Flutter widget for drag-to-reorder lists
**When to use:** Photo ExpansionTile only

```dart
// Source: Flutter SDK docs (stable)
ReorderableListView(
  buildDefaultDragHandles: false,  // we provide our own drag handles
  onReorder: (oldIndex, newIndex) {
    controller.reorderQueuedPhotos(oldIndex, newIndex);
  },
  children: [
    for (final draft in photoDrafts)
      AttachmentQueuedRow(
        key: ValueKey(draft.draftId),
        draft: draft,
        isDragHandle: context.isExpanded, // desktop shows handle; mobile uses long-press
        reorderableKey: draft.draftId!,
      ),
  ],
)
```

**Mobile long-press:** Use `ReorderableDragStartListener` wrapping the drag handle icon — on mobile, this activates on long-press automatically when `buildDefaultDragHandles: false`. [ASSUMED — Flutter ReorderableListView behavior; verify during implementation]

### Pattern 6: OCR Repository Method
**What:** New method in `ItemsRepository`
**When to use:** After receipt attachment upload completes

```dart
Future<OcrReceiptResult> ocrReceipt(
  String itemId,
  String attachmentId,
) async {
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      '/api/v1/ocr/receipt',
      data: {'itemId': itemId, 'attachmentId': attachmentId},
    ),
  );
  return OcrReceiptResult.fromJson(response.data ?? const {});
}
```

**Note:** The UI-SPEC shows endpoint as `POST /ocr/receipt` without `/api/v1/` prefix but all other endpoints use `/api/v1/`. [ASSUMED: endpoint is `/api/v1/ocr/receipt` — confirm with backend team or by inspecting the server before implementation]

### Anti-Patterns to Avoid
- **Keying Dismissible with filename alone:** Two attachments can share the same name; use `draftId` for queued rows and `attachment.id` for saved rows.
- **Calling file_picker with `allowedExtensions` and `FileType.any`:** Throws `ArgumentError`. Use `FileType.custom` when extensions are specified.
- **Calling OCR before item ID exists in create mode:** Item ID is only available after `createItem` completes. Fire OCR inside `_uploadQueuedMedia` after each receipt upload, not at queue time.
- **Showing MaterialBanner and Snackbar simultaneously for OCR:** `ScaffoldMessenger.showMaterialBanner` and `showSnackBar` can coexist, but only one OCR success banner should be shown at a time — call `hideCurrentMaterialBanner()` before showing a new one.
- **Reusing `setQueuedMedia(List<ItemMediaUploadDraft>)` for category-aware state:** The existing `setQueuedMedia` method accepts a flat list. The new controller must add `addQueuedMedia(category, draft)` as a separate method and keep `setQueuedMedia` for backward compat (tests).

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| PDF/doc file selection | Custom file browser | `file_picker` | Platform file explorer on all OSes; handles permissions, cloud files, extension filtering |
| Image picking from gallery/camera | Custom camera UI | `image_picker` (already present) | Platform-native; handles permissions, compression, orientation |
| Drag-to-reorder list | Custom gesture detector + position tracking | `ReorderableListView` (Flutter SDK) | Handles accessibility, keyboard reorder, drag physics, RTL |
| Multipart file upload | Raw byte streaming | Existing `uploadAttachment()` in `items_repository.dart` | Already handles `MultipartFile.fromFile` and `MultipartFile.fromBytes` |
| Unique draft IDs | uuid package | `DateTime.now().microsecondsSinceEpoch.toString()` | No extra dependency; sufficient for session-scoped IDs |

**Key insight:** All the hard platform integration work (file picking, camera, upload) is already solved. Phase 14 is primarily widget composition + controller state restructure.

---

## Common Pitfalls

### Pitfall 1: `file_picker` `allowedExtensions` + wrong `FileType`
**What goes wrong:** Passing `allowedExtensions: ['pdf', 'jpg']` with `type: FileType.any` throws `ArgumentError` at runtime.
**Why it happens:** The package enforces that custom extension lists only apply to `FileType.custom`.
**How to avoid:** Always use `FileType.custom` when `allowedExtensions` is non-null. Use `FileType.image` for photo-only, `FileType.any` for unrestricted.
**Warning signs:** Exception on Android/iOS/desktop when user taps "File" source for receipt.

### Pitfall 2: `ItemMediaUploadDraft` has no stable identity
**What goes wrong:** `Dismissible` key collisions when two drafts share the same filename. Rename by filename matches wrong item. Undo snapshot can't find the right draft.
**Why it happens:** Current model only has `name` — not a unique id.
**How to avoid:** Add `draftId` field (optional String, not serialized to API) and set it in `addQueuedMedia()`.
**Warning signs:** Wrong item deleted/renamed when queue has duplicate filenames.

### Pitfall 3: OCR fires in create mode before item ID exists
**What goes wrong:** `ocrReceipt` needs both `itemId` and `attachmentId`. In create mode, neither exists at queue time.
**Why it happens:** User adds a receipt in the form before saving; `state.itemId` is null.
**How to avoid:** Fire OCR only inside `_uploadQueuedMedia` (after `createItem`/`updateItem` provides the item ID), triggered immediately after each receipt-type draft uploads successfully.
**Warning signs:** Null pointer or API 400 error if OCR is called at queue time.

### Pitfall 4: `MaterialBanner` stacking
**What goes wrong:** Multiple OCR success banners stack if user uploads multiple receipts rapidly.
**Why it happens:** `ScaffoldMessenger.showMaterialBanner` stacks banners.
**How to avoid:** Call `ScaffoldMessenger.of(context).hideCurrentMaterialBanner()` before `showMaterialBanner`. Because OCR fires in the controller (not the widget), the controller must surface an `ocrSuccessResult` field in state and let the widget handle the banner imperative call.
**Warning signs:** Multiple banners visible simultaneously.

### Pitfall 5: `copyWith` on `ItemFormState` with new fields breaks existing callsites
**What goes wrong:** Adding new fields (`queuedMediaByCategory`, `uploadingDraftIds`, etc.) to `ItemFormState` requires updating every `copyWith` call and `ItemFormState.initial`. Missing one causes a compile error or silent default.
**Why it happens:** `ItemFormState` uses a hand-written `copyWith` (not Freezed), so all callers must be updated manually.
**How to avoid:** Search for all `state.copyWith(` callsites and `ItemFormState(` constructors before adding fields. Update `initial`, `_stateFromDetail`, and all test usages.
**Warning signs:** Analyzer errors or state fields unexpectedly null after `copyWith`.

### Pitfall 6: `_stateFromDetail` does not load `attachments`
**What goes wrong:** In edit mode, `_stateFromDetail` populates all form fields from `ItemDetail` but does not put existing saved attachments into the form's `savedAttachments` field — the current model only uses `queuedMedia`.
**Why it happens:** Phase 7/13 never needed saved attachments in the form state because the form only showed the queued new uploads.
**How to avoid:** Add `savedAttachments: detail.attachments` (typed as `List<ItemAttachment>`) to the form state and populate in `_stateFromDetail`. The grouped-by-category view in the widget derives from this list.
**Warning signs:** Edit mode shows no existing attachments in the form's attachment section.

### Pitfall 7: `PlatformFile.path` is null on web
**What goes wrong:** `file_picker` on web returns `PlatformFile` with `path == null`; `ItemMediaUploadDraft` requires `filePath`.
**Why it happens:** Web does not have a file system path; data is available only as `bytes`.
**How to avoid:** Use `withData: true` when running on web (`kIsWeb`), and set `draft.bytes` from `PlatformFile.bytes` with `filePath` set to `''`. The existing `uploadAttachment` repo method already handles `bytes != null` by using `MultipartFile.fromBytes`.
**Warning signs:** `null` path assertion on web build.

---

## Code Examples

### Constructing `ItemMediaUploadDraft` from `XFile` (image_picker)
```dart
// Source: existing pattern in item_form_media_preview.dart
ItemMediaUploadDraft(
  name: file.name,
  filePath: file.path,
  type: category,          // 'photo', 'warranty', etc.
  primary: category == 'photo' &&
      (state.queuedMediaByCategory['photo'] ?? []).isEmpty,
  draftId: DateTime.now().microsecondsSinceEpoch.toString(),
)
```

### Constructing `ItemMediaUploadDraft` from `PlatformFile` (file_picker)
```dart
// Source: file_picker pub.dev docs + existing uploadAttachment pattern
final draft = kIsWeb
    ? ItemMediaUploadDraft(
        name: platformFile.name,
        filePath: '',
        type: category,
        bytes: platformFile.bytes,
        mimeType: _inferMimeType(platformFile.name),
        draftId: DateTime.now().microsecondsSinceEpoch.toString(),
      )
    : ItemMediaUploadDraft(
        name: platformFile.name,
        filePath: platformFile.path!,
        type: category,
        mimeType: _inferMimeType(platformFile.name),
        draftId: DateTime.now().microsecondsSinceEpoch.toString(),
      );
```

### `Dismissible` with RTL-aware direction (from Phase 13 pattern)
```dart
// Source: item_custom_fields_editor.dart (Phase 13)
Dismissible(
  key: ValueKey('saved_${attachment.id}'),
  direction: Directionality.of(context) == TextDirection.rtl
      ? DismissDirection.startToEnd
      : DismissDirection.endToStart,
  background: Container(
    alignment: Directionality.of(context) == TextDirection.rtl
        ? Alignment.centerLeft
        : Alignment.centerRight,
    padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
    color: theme.colorScheme.error,
    child: Icon(Icons.delete_outline, color: theme.colorScheme.onError),
  ),
  onDismissed: (_) => controller.deleteSavedAttachment(itemId, attachment.id),
  child: AttachmentSavedRow(attachment: attachment, ...),
)
```

### Platform detection for drag handle visibility
```dart
// Source: HoomiBreakpoints + scanner_screen.dart pattern
// Use context.isExpanded (from breakpoints.dart) for layout-based detection
// Use Platform.isLinux || Platform.isMacOS || Platform.isWindows for pointer-device detection

import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

bool get _isDesktopPlatform =>
    !kIsWeb && (Platform.isLinux || Platform.isMacOS || Platform.isWindows);
```

### OCR `ItemFormState` fields pattern
```dart
// Pre-OCR snapshot fields in ItemFormState
final String? preOcrPurchasePrice;   // snapshot before auto-fill
final String? preOcrVendor;
final DateTime? preOcrPurchaseDate;
final bool ocrFillApplied;           // true while banner is shown

// In undoOcrFill():
state = state.copyWith(
  valueText: state.preOcrPurchasePrice ?? state.valueText,
  purchaseFrom: state.preOcrVendor ?? state.purchaseFrom,
  purchaseTime: state.preOcrPurchaseDate ?? state.purchaseTime,
  setPurchaseTime: state.preOcrPurchaseDate != null,
  ocrFillApplied: false,
  // clear snapshots
  clearPreOcrPurchasePrice: true,
  clearPreOcrVendor: true,
  clearPreOcrPurchaseDate: true,
);
```

---

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| Flat `queuedMedia: List<ItemMediaUploadDraft>` | `queuedMediaByCategory: Map<String, List<ItemMediaUploadDraft>>` | Phase 14 | Category grouping in UI; derived flat list preserves existing upload logic |
| Gallery-only photo attach | Camera + gallery + file picker per category | Phase 14 | All 5 categories supported |
| No OCR | Receipt OCR auto-fill via `POST /ocr/receipt` | Phase 14 | purchasePrice/vendor/date auto-populated from receipt scans |
| `ItemFormMediaPreview` (stateless, no interaction) | `ItemFormAttachmentSection` (`StatefulWidget` for inline rename) | Phase 14 | Full CRUD on queued + saved attachments within the form |

**Deprecated/outdated:**
- `ItemFormMediaPreview`: replaced entirely by `ItemFormAttachmentSection`. File to be deleted in the same plan that introduces the replacement.
- `controller.setQueuedMedia(List)`: superseded by `addQueuedMedia(category, draft)` / `removeQueuedMedia(category, draftId)`. Keep for backward compat with existing tests; do not call from new widgets.

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | OCR endpoint is `/api/v1/ocr/receipt` (not `/ocr/receipt` without prefix) | Architecture Patterns, Pattern 6 | 404 on all OCR calls — fix is one string change in repository |
| A2 | `ReorderableDragStartListener` on mobile activates on long-press when `buildDefaultDragHandles: false` | Architecture Patterns, Pattern 5 | Drag won't work on mobile — may need `ReorderableDelayedDragStartListener` instead |
| A3 | `PUT /v1/items/{id}/attachments/{aid}` accepts `{ "sortOrder": N }` for reorder | Data and API section | Saved photo reorder may need a different endpoint or bulk reorder endpoint |
| A4 | `POST /ocr/receipt` returns JSON deserializable to `OcrReceiptResult` with fields `purchasePrice`, `vendor`, `purchaseDate` | Architecture Patterns, Pattern 6 | Field names may differ; check backend source before writing `fromJson` |

---

## Open Questions

1. **OCR endpoint path prefix**
   - What we know: All existing endpoints use `/api/v1/` prefix in `items_repository.dart`
   - What's unclear: UI-SPEC shows `POST /ocr/receipt` — may or may not have `/api/v1/` prefix
   - Recommendation: Inspect backend API routes before writing `ocrReceipt()` in the repository; default to `/api/v1/ocr/receipt`

2. **Sort order field for attachment reorder**
   - What we know: `ItemAttachmentUpdateRequest` currently has `type`, `title`, `primary` — no `sortOrder` field
   - What's unclear: Whether the backend supports sort order via PUT; may need a separate bulk-reorder endpoint
   - Recommendation: Add `sortOrder` to `ItemAttachmentUpdateRequest` speculatively; test against backend; if unsupported, descope saved-photo reorder to queued-only for Phase 14

3. **OCR in create mode timing**
   - What we know: OCR requires `attachmentId` which only exists after upload; upload requires `itemId` which only exists after `createItem`
   - What's unclear: Whether a single receipt uploaded during create mode should trigger OCR immediately (it can — `_uploadQueuedMedia` runs after `createItem` completes) or only in edit mode
   - Recommendation: Fire OCR in both create and edit mode from within `_uploadQueuedMedia`, which always has the item ID available

---

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| `image_picker` | Camera + gallery for all categories | Yes | `^1.1.2` in pubspec.yaml | — |
| `file_picker` | PDF/doc file source | Not yet — needs `flutter pub add` | `^8.0.3` (pub.dev) | — (required per locked decision) |
| `build_runner` | Regenerate Freezed after model changes | Yes | `^2.4.13` in pubspec.yaml | — |
| Flutter SDK | `ReorderableListView` | Yes | SDK `^3.11.3` | — |

**Missing dependencies with no fallback:**
- `file_picker ^8.0.3` — must be added in Wave 0 before any widget work begins

**Missing dependencies with fallback:**
- None

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | `flutter_test` (Flutter SDK) + `mocktail ^1.0.5` |
| Config file | `pubspec.yaml` `dev_dependencies` |
| Quick run command | `flutter test test/features/items/item_form_controller_test.dart` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| ATT-01 | `addQueuedMedia` appends draft to correct category bucket | unit | `flutter test test/features/items/item_form_controller_test.dart` | Extend existing |
| ATT-02 | `removeQueuedMedia` removes by `draftId`, not index | unit | `flutter test test/features/items/item_form_controller_test.dart` | Extend existing |
| ATT-03 | `reorderQueuedPhotos` updates photo list order only | unit | `flutter test test/features/items/item_form_controller_test.dart` | Extend existing |
| ATT-04 | `_uploadQueuedMedia` uploads all categories; OCR fires for receipt type | unit | `flutter test test/features/items/item_form_controller_test.dart` | Extend existing |
| ATT-05 | `ocrReceipt` auto-fills empty fields; skips non-empty fields | unit | `flutter test test/features/items/item_form_controller_test.dart` | Extend existing |
| ATT-06 | `undoOcrFill` restores pre-OCR snapshots | unit | `flutter test test/features/items/item_form_controller_test.dart` | Extend existing |
| ATT-07 | `deleteSavedAttachment` calls repo delete; holds undo copy | unit | `flutter test test/features/items/item_form_controller_test.dart` | Extend existing |
| ATT-08 | `_stateFromDetail` loads `attachments` from `ItemDetail` | unit | `flutter test test/features/items/item_form_controller_test.dart` | Extend existing |
| ATT-09 | `file_picker` MIME constraints enforced per category | widget | manual | — |
| ATT-10 | Photo reorder drag-and-drop renders correctly | widget | manual on device | — |
| ATT-11 | OCR success banner shows and Undo reverts fields | integration | manual | — |
| ATT-12 | Swipe-to-dismiss saved attachment shows undo snackbar | widget | manual | — |
| ATT-13 | Inline rename commits on focus-out; cancels on Escape | widget | manual | — |

### Sampling Rate
- **Per task commit:** `flutter test test/features/items/item_form_controller_test.dart`
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green before `/gsd-verify-work`

### Wave 0 Gaps
- [ ] `test/features/items/item_form_controller_test.dart` — extend with ATT-01 through ATT-08 test cases
- [ ] Register `OcrReceiptResult` fallback value in `setUpAll` if controller tests mock it

*(Existing test infrastructure covers the framework; no new test files required — extend the existing `item_form_controller_test.dart`)*

---

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | No | Not applicable — form operates within authenticated session |
| V3 Session Management | No | Session managed at app layer (Phase 2) |
| V4 Access Control | No | Item ownership enforced by backend |
| V5 Input Validation | Yes | Filename sanitization before upload; MIME type enforced via `file_picker` type filter |
| V6 Cryptography | No | Files transmitted over HTTPS (Dio TLS) |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Malicious filename in upload | Tampering | Use `draft.name` as provided by OS picker (trusted source); backend is responsible for final sanitization |
| Oversized file upload | Denial of Service | No client-side size cap needed — backend enforces limits; UX shows upload failure snackbar |
| OCR result injection into form fields | Tampering | OCR fills only `purchasePrice`/`vendor`/`purchaseDate`; values treated as plain strings, not executed |

---

## Sources

### Primary (HIGH confidence)
- Codebase: `lib/features/items/data/item_form_controller.dart` — full controller state and `_uploadQueuedMedia` logic
- Codebase: `lib/features/items/models/item_models.dart` — `ItemMediaUploadDraft`, `ItemAttachment`, `ItemAttachmentUpdateRequest`
- Codebase: `lib/features/items/data/items_repository.dart` — `uploadAttachment`, `updateAttachment`, `deleteAttachment` signatures
- Codebase: `lib/features/items/ui/widgets/item_custom_fields_editor.dart` — Phase 13 `Dismissible` + inline edit pattern
- Codebase: `pubspec.yaml` — confirmed `image_picker ^1.1.2`, no `file_picker` yet
- Codebase: `lib/core/theme/breakpoints.dart` — `HoomiBreakpoints`, `context.isExpanded`
- Context7 `/websites/pub_dev_file_picker` — `pickFiles` API, `FileType` enum, `allowedExtensions` constraint

### Secondary (MEDIUM confidence)
- WebSearch → pub.dev: `file_picker ^8.0.3` current version as of 2025-11-18
- Codebase: `14-UI-SPEC.md` — widget names, copy strings, interaction contract (approved 2026-05-15)
- Codebase: `14-CONTEXT.md` — locked decisions

### Tertiary (LOW confidence)
- A1–A4 in Assumptions Log — OCR endpoint path, sort order API, drag start listener behavior on mobile

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all packages verified in pubspec.yaml or pub.dev
- Architecture: HIGH — based on full read of controller, repository, and model source
- Pitfalls: HIGH — derived from direct code inspection (missing `draftId`, hand-written `copyWith`, no `attachments` in form state)
- OCR endpoint details: LOW — not verifiable from Flutter codebase alone

**Research date:** 2026-05-15
**Valid until:** 2026-06-15 (30 days; stable Flutter packages)
