# Phase 14: Item Form — Full Attachment Management and Receipt OCR - Pattern Map

**Mapped:** 2026-05-15
**Files analyzed:** 7 (3 new widgets, 2 modified data files, 1 modified model, 1 config)
**Analogs found:** 6 / 7 (pubspec.yaml has no meaningful analog)

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/features/items/ui/widgets/item_form_attachment_section.dart` | component | file-I/O + event-driven | `lib/features/items/ui/widgets/item_custom_fields_editor.dart` | exact (StatefulWidget, inline edit, Dismissible, local list + onChanged callback) |
| `lib/features/items/ui/widgets/attachment_queued_row.dart` | component | event-driven | `lib/features/items/ui/widgets/item_attachment_row.dart` | role-match (row widget for a single attachment entity) |
| `lib/features/items/ui/widgets/attachment_saved_row.dart` | component | event-driven | `lib/features/items/ui/widgets/item_attachment_row.dart` | exact (same model, same action surface) |
| `lib/features/items/data/item_form_controller.dart` | controller | CRUD + file-I/O | itself (MODIFY) | self |
| `lib/features/items/data/items_repository.dart` | service | request-response | itself (MODIFY) | self |
| `lib/features/items/models/item_models.dart` | model | transform | itself (MODIFY — Freezed) | self |
| `pubspec.yaml` | config | — | `pubspec.yaml` | self |

---

## Pattern Assignments

### `lib/features/items/ui/widgets/item_form_attachment_section.dart` (component, file-I/O + event-driven)

**Analog:** `lib/features/items/ui/widgets/item_custom_fields_editor.dart`

**Imports pattern** (lines 1–8):
```dart
import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';
```

**StatefulWidget shell pattern** (lines 7–35):
```dart
class ItemFormAttachmentSection extends StatefulWidget {
  const ItemFormAttachmentSection({
    super.key,
    required this.queuedMediaByCategory,
    required this.savedAttachments,
    required this.onAddQueued,     // (String category, ItemMediaUploadDraft draft)
    required this.onRemoveQueued,  // (String category, String draftId)
    required this.onDeleteSaved,   // (String attachmentId)
    required this.onRenameSaved,   // (String attachmentId, String title)
    required this.uploadingDraftIds,
  });
  // ...
  @override
  State<ItemFormAttachmentSection> createState() => _ItemFormAttachmentSectionState();
}

class _ItemFormAttachmentSectionState extends State<ItemFormAttachmentSection> {
  int? _editingIndex;                                     // mirrors _editingIndex in custom fields
  final Map<String, TextEditingController> _renameControllers = {};  // mirrors _keyControllers
```

**Local-list mutation + notify pattern** (lines 45–80 of `item_custom_fields_editor.dart`):
```dart
// Copy this pattern for draft removal + undo snackbar:
void _dismissDraft(String category, int index) {
  final removed = widget.queuedMediaByCategory[category]![index];
  setState(() { /* remove from local mirror */ });
  widget.onRemoveQueued(category, removed.draftId!);

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(l10n.itemFormAttachmentRemoved),
      action: SnackBarAction(
        label: l10n.itemFormCustomFieldUndo,   // reuse same l10n key
        onPressed: () => widget.onAddQueued(category, removed),
      ),
    ),
  );
}
```

**Dismissible with RTL-aware direction pattern** (lines 325–345 of `item_custom_fields_editor.dart`):
```dart
Dismissible(
  key: ValueKey('cf_${field.id ?? field.name}_$index'),  // use draftId / attachment.id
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
  onDismissed: (_) => _dismissField(index),
  child: isEditing ? _buildEditRow(index, field) : _buildIdleRow(index, field),
)
```

**ExpansionTile per-category pattern** (lines 96–143 of `item_form_advanced_sections.dart`):
```dart
// Each category (photo / warranty / manual / receipt / attachment) becomes one tile:
ExpansionTile(
  leading: const Icon(Icons.photo_outlined),
  title: Text(l10n.attachmentCategoryPhoto),
  initiallyExpanded: (widget.queuedMediaByCategory['photo'] ?? []).isNotEmpty,
  children: [
    // ReorderableListView for photos, Column for other categories
    ...draftRows,
    ...savedRows,
  ],
),
```

**HoomiCard section wrapper pattern** (lines 26–64 of `item_form_media_preview.dart`):
```dart
// Top-level wrapper — copy from ItemFormMediaPreview:
return HoomiCard(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(l10n.attachmentsSection, style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: HoomiSpacing.sm),
      // ...category tiles...
      TextButton.icon(
        onPressed: _showCategorySheet,
        icon: const Icon(Icons.add),
        label: Text(l10n.itemFormAddAttachment),
      ),
    ],
  ),
);
```

**Image picking pattern** (lines 66–83 of `item_form_media_preview.dart`):
```dart
// Existing pattern for gallery/camera — copy and extend with category param:
Future<void> _pickPhoto(BuildContext context) async {
  final picker = ImagePicker();
  final file = await picker.pickImage(source: ImageSource.gallery);
  if (file == null) return;

  final draft = ItemMediaUploadDraft(
    name: file.name,
    filePath: file.path,
    type: 'photo',
    primary: queuedMedia.where((d) => d.type == 'photo').isEmpty,
  );
  onMediaChanged([...queuedMedia, draft]);
}
// Phase 14: extend to accept category + source; add draftId assignment
```

**Empty state pattern** (lines 47–52 of `item_attachment_sheet.dart`):
```dart
// Copy EmptyStateView usage:
import '../../../../core/widgets/empty_state_view.dart';

if (attachments.isEmpty)
  EmptyStateView(
    icon: Icons.attach_file_outlined,
    title: l10n.noAttachments,
    subtitle: l10n.attachmentsEmptyBody,
  )
```

---

### `lib/features/items/ui/widgets/attachment_queued_row.dart` (component, event-driven)

**Analog:** `lib/features/items/ui/widgets/item_attachment_row.dart`

**Imports pattern** (lines 1–6 of `item_attachment_row.dart`):
```dart
import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';
```

**Row structure pattern** (lines 22–66 of `item_attachment_row.dart`):
```dart
// Same 72px fixed-height Row layout; replace preview/download icons with:
// - "Pending" Chip (if not uploading)
// - LinearProgressIndicator (if draftId in uploadingDraftIds)
// - Delete IconButton
SizedBox(
  height: 72,
  child: Row(
    children: [
      const Icon(Icons.attach_file),           // or thumbnail
      const SizedBox(width: HoomiSpacing.sm),
      Expanded(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(draft.name, maxLines: 1, overflow: TextOverflow.ellipsis),
            if (isUploading)
              const LinearProgressIndicator()
            else
              Chip(label: Text(l10n.attachmentPendingBadge)),  // "Pending"
          ],
        ),
      ),
      IconButton(
        tooltip: l10n.deleteAttachment,
        onPressed: onDelete,
        icon: const Icon(Icons.delete_outline),
      ),
    ],
  ),
)
```

**Inline rename pattern** — copy `_buildEditRow` from `item_custom_fields_editor.dart` lines 156–211, simplified to single `TextFormField` for the attachment title, with `TextButton` "Done" that calls `onRename(controller.text.trim())`.

---

### `lib/features/items/ui/widgets/attachment_saved_row.dart` (component, event-driven)

**Analog:** `lib/features/items/ui/widgets/item_attachment_row.dart`

**Core pattern** (lines 7–66 of `item_attachment_row.dart`): Copy as direct base. Remove `onPreview`/`onDownload` from the form context (form does not need preview); keep `onDelete`. Add `onRename` callback and inline-edit toggle identical to the draft row.

**Key difference from draft row:** `key` must be `ValueKey('saved_${attachment.id}')` using the server-assigned `attachment.id`, not a `draftId`.

---

### `lib/features/items/data/item_form_controller.dart` (MODIFY — controller, CRUD + file-I/O)

**Base:** itself (lines 1–766 as read above)

**`ItemFormState` new fields — copyWith sentinel pattern** (lines 236–353):

The existing `copyWith` uses explicit `bool clear*` sentinel flags for nullable fields. Follow this exact pattern for every new nullable field:

```dart
// In ItemFormState constructor and copyWith — add after conflictItemId:
required this.queuedMediaByCategory,    // Map<String, List<ItemMediaUploadDraft>>
required this.savedAttachments,         // List<ItemAttachment>
required this.uploadingDraftIds,        // Set<String>
// OCR undo snapshots:
this.ocrFillApplied,                    // bool, default false
this.preOcrPurchasePrice,               // String?
this.preOcrVendor,                      // String?
this.preOcrPurchaseDate,                // DateTime?
// ocrSuccessResult for widget to show banner:
this.ocrSuccessResult,                  // OcrReceiptResult?

// In copyWith:
Map<String, List<ItemMediaUploadDraft>>? queuedMediaByCategory,
List<ItemAttachment>? savedAttachments,
Set<String>? uploadingDraftIds,
bool? ocrFillApplied,
String? preOcrPurchasePrice,
bool clearPreOcrPurchasePrice = false,
String? preOcrVendor,
bool clearPreOcrVendor = false,
DateTime? preOcrPurchaseDate,
bool clearPreOcrPurchaseDate = false,
OcrReceiptResult? ocrSuccessResult,
bool clearOcrSuccessResult = false,
```

**`initial` factory — initialization pattern** (lines 139–184):
```dart
// Add to ItemFormState.initial:
queuedMediaByCategory = const <String, List<ItemMediaUploadDraft>>{},
savedAttachments = const <ItemAttachment>[],
uploadingDraftIds = const <String>{},
ocrFillApplied = false,
preOcrPurchasePrice = null,
preOcrVendor = null,
preOcrPurchaseDate = null,
ocrSuccessResult = null,
```

**`_stateFromDetail` pattern** (lines 713–765): Add `savedAttachments: detail.attachments` to the `copyWith` call. All other fields follow the existing `detail.fieldName ?? ''` / `detail.fieldName` pattern.

**`_uploadQueuedMedia` pattern** (lines 643–666): Extend with per-draft progress state mutations and post-receipt OCR call:
```dart
Future<void> _uploadQueuedMedia(String itemId) async {
  final drafts = _resolvePrimaryDrafts(state.queuedMedia);  // derived flat list
  if (drafts.isEmpty) return;

  final failed = <ItemMediaUploadDraft>[];
  for (final draft in drafts) {
    state = state.copyWith(
      uploadingDraftIds: {...state.uploadingDraftIds, draft.draftId ?? ''},
    );
    try {
      final result = await _repository.uploadAttachment(itemId, draft);
      if (draft.type == 'receipt') {
        // find the newly created attachment id from result.attachments
        final uploaded = result.attachments.lastWhere(
          (a) => a.type == 'receipt',
          orElse: () => result.attachments.last,
        );
        await _ocrReceiptSilent(itemId, uploaded.id);
      }
    } catch (_) {
      failed.add(draft);
    } finally {
      state = state.copyWith(
        uploadingDraftIds: state.uploadingDraftIds.difference({draft.draftId}),
      );
    }
  }
  if (failed.isNotEmpty) {
    state = state.copyWith(
      hasPartialMediaFailure: true,
      failedMedia: failed,
      savedItemId: itemId,
    );
  }
}
```

**`queuedMedia` backward-compat derived getter:**
```dart
// Add to ItemFormState (after fields):
List<ItemMediaUploadDraft> get queuedMedia =>
    queuedMediaByCategory.values.expand((list) => list).toList();
```

**`setQueuedMedia` backward-compat** (line 495–501): Keep unchanged. New widgets use `addQueuedMedia`/`removeQueuedMedia` instead.

**Error handling pattern** (lines 534–557 in `save()`): All controller async methods follow:
```dart
try {
  // ...
} catch (error) {
  state = state.copyWith(status: ItemFormStatus.failure, error: error);
}
```

---

### `lib/features/items/data/items_repository.dart` (MODIFY — service, request-response)

**Base:** itself (lines 1–306 as read above)

**New method — `_guard` wrapper pattern** (lines 294–305):
```dart
// All methods wrap the Dio call in _guard:
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    final mapped = error.error;
    if (mapped is Exception) throw mapped;
    throw ApiErrorMapper.map(error);
  }
}
```

**`ocrReceipt` new method — POST pattern** (modeled on `duplicateItem`, lines 86–93):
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

**`updateAttachment` existing method** (lines 152–165): Reuse directly for rename (pass updated `title`) and for `primary` toggling. No new method needed.

**`deleteAttachment` existing method** (lines 167–171): Reuse directly for saved attachment delete from the form.

---

### `lib/features/items/models/item_models.dart` (MODIFY — model, transform)

**Base:** itself (lines 1–728 as read above)

**Freezed model addition pattern** (lines 479–491 — `ItemMediaUploadDraft`):

Add `draftId` field following the existing `@JsonKey(includeFromJson: false, includeToJson: false)` pattern already used for `bytes`:
```dart
@freezed
class ItemMediaUploadDraft with _$ItemMediaUploadDraft {
  const factory ItemMediaUploadDraft({
    required String name,
    required String filePath,
    @Default('attachment') String type,
    @Default(false) bool primary,
    String? mimeType,
    @JsonKey(includeFromJson: false, includeToJson: false) List<int>? bytes,
    @JsonKey(includeFromJson: false, includeToJson: false) String? draftId,  // ADD
  }) = _ItemMediaUploadDraft;

  factory ItemMediaUploadDraft.fromJson(Map<String, dynamic> json) =>
      _$ItemMediaUploadDraftFromJson(json);
}
```

**New `OcrReceiptResult` model — nullable-fields Freezed pattern** (modeled on `BulkEditResult`, lines 303–311):
```dart
@freezed
class OcrReceiptResult with _$OcrReceiptResult {
  const factory OcrReceiptResult({
    String? purchasePrice,
    String? vendor,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? purchaseDate,
  }) = _OcrReceiptResult;

  factory OcrReceiptResult.fromJson(Map<String, dynamic> json) =>
      _$OcrReceiptResultFromJson(json);
}
```

Note: `_nullableDateTimeFromJson` / `_nullableDateTimeToJson` are private functions already defined at lines 655–677 in the same file — reuse directly.

**`ItemAttachmentUpdateRequest`** (lines 467–476): No new fields needed for rename (title already present). For sort order, add `int? sortOrder` with `@JsonKey(includeIfNull: false)` following the `parentId` pattern at line 363.

---

### `pubspec.yaml` (MODIFY — config)

**Pattern:** Add `file_picker: ^8.0.3` under `dependencies:`, immediately after `image_picker: ^1.1.2` (alphabetically adjacent). No analog needed — standard `flutter pub add` operation.

---

## Shared Patterns

### HoomiCard Section Wrapper
**Source:** `lib/features/items/ui/widgets/item_form_media_preview.dart` lines 26–64
**Apply to:** `item_form_attachment_section.dart` (top-level wrapper)
```dart
return HoomiCard(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(l10n.attachmentsSection, style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: HoomiSpacing.sm),
      // ... content ...
    ],
  ),
);
```

### Dismissible with RTL Direction
**Source:** `lib/features/items/ui/widgets/item_custom_fields_editor.dart` lines 325–345
**Apply to:** `item_form_attachment_section.dart` (draft rows), `attachment_saved_row.dart`
```dart
Dismissible(
  key: ValueKey('...'),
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
  onDismissed: (_) => ...,
  child: ...,
)
```

### SnackBar with Undo Action
**Source:** `lib/features/items/ui/widgets/item_custom_fields_editor.dart` lines 66–81
**Apply to:** `item_form_attachment_section.dart` (draft delete undo), `attachment_saved_row.dart` (saved delete undo)
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text(l10n.itemFormCustomFieldRemoved),
    action: SnackBarAction(
      label: l10n.itemFormCustomFieldUndo,
      onPressed: () {
        setState(() { _fields.insert(index, removedField); });
        _notify();
      },
    ),
  ),
);
```

### ScaffoldMessenger SnackBar (from form screen)
**Source:** `lib/features/items/ui/item_form_screen.dart` lines 76–109
**Apply to:** `item_form_screen.dart` (OCR failure toast), OCR banner shown in screen-level listener
```dart
ScaffoldMessenger.of(context).clearSnackBars();
ScaffoldMessenger.of(context).showSnackBar(SnackBar(
  content: Text(l10n.ocrFailureMessage),
  duration: const Duration(seconds: 4),
));
```

### ExpansionTile for Collapsible Sections
**Source:** `lib/features/items/ui/widgets/item_form_advanced_sections.dart` lines 96–143
**Apply to:** `item_form_attachment_section.dart` (per-category expansion tiles)
```dart
ExpansionTile(
  leading: const Icon(Icons.photo_outlined),
  title: Text(l10n.attachmentCategoryPhoto),
  initiallyExpanded: false,
  children: [ /* rows */ ],
),
```

### Repository `_guard` Wrapper
**Source:** `lib/features/items/data/items_repository.dart` lines 294–305
**Apply to:** `ocrReceipt()` method in `items_repository.dart`
```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    final mapped = error.error;
    if (mapped is Exception) throw mapped;
    throw ApiErrorMapper.map(error);
  }
}
```

### `_nullableDateTimeFromJson` / `_nullableDateTimeToJson`
**Source:** `lib/features/items/models/item_models.dart` lines 655–677
**Apply to:** `OcrReceiptResult.purchaseDate` field annotation — these functions are already in scope in the same file; reference them directly in `@JsonKey`.

### `ItemFormState.copyWith` Sentinel Flag Pattern
**Source:** `lib/features/items/data/item_form_controller.dart` lines 236–353
**Apply to:** Every new nullable field added to `ItemFormState`
- Nullable `DateTime?` fields: add paired `bool set* = false` parameter
- Nullable `String?` / `Object?` fields: add paired `bool clear* = false` parameter
- Non-nullable fields with defaults: no sentinel needed

---

## No Analog Found

| File | Role | Data Flow | Reason |
|------|------|-----------|--------|
| `pubspec.yaml` (file_picker addition) | config | — | Config edit, no behavioral analog needed |

---

## Critical Implementation Notes for Planner

1. **`ItemFormState` is hand-written, not Freezed.** Every new field requires updating: constructor, `initial` factory, `copyWith` method, AND `_stateFromDetail`. Search `ItemFormState(` (5 occurrences) before adding fields. Missing one causes a compile error.

2. **`build_runner` must run after model changes.** `item_models.dart` changes (`draftId` field, `OcrReceiptResult` class) require `flutter pub run build_runner build --delete-conflicting-outputs` before any widget compilation.

3. **`draftId` generation site.** Assign in the new `addQueuedMedia(category, draft)` controller method — not in the widget. Use `DateTime.now().microsecondsSinceEpoch.toString()`. Do not require a `uuid` package.

4. **OCR fires inside `_uploadQueuedMedia`, not at queue time.** In create mode, item ID is null at queue time. `_uploadQueuedMedia` always has the ID available (called after `createItem` completes).

5. **`setQueuedMedia` kept for backward compat.** Existing tests call `controller.setQueuedMedia(List)`. Do not remove it. New widgets use `addQueuedMedia` / `removeQueuedMedia`.

6. **`item_form_screen.dart` import swap.** Replace `import 'widgets/item_form_media_preview.dart'` with `import 'widgets/item_form_attachment_section.dart'` and replace the `ItemFormMediaPreview(...)` widget call at line 153 with `ItemFormAttachmentSection(...)`. Delete `item_form_media_preview.dart` in the same plan wave.

---

## Metadata

**Analog search scope:** `lib/features/items/` (all dart files)
**Files scanned:** 10 source files read directly
**Pattern extraction date:** 2026-05-15
