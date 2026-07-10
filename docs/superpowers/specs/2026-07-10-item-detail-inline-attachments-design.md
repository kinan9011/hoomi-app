# Item Detail — Inline Add Photos & Attachments

**Status:** approved 2026-07-10
**Scope:** `lib/features/items/ui/item_detail_screen.dart` and the Details-tab widget tree (controller, sections widget, tab view, new adder widget, l10n).

## Goal

Let a user add new photos and non-photo attachments (warranty / manual / receipt / other) directly from the item **detail view** without first opening the edit form. The existing `ItemDetailController.uploadPhoto` method already handles all five `ItemAttachment.type` values, and the existing category + source picker sheets are reusable. The only missing pieces are entry points on the detail screen.

## Non-Goals

- No new backend endpoints, no model changes, no schema changes.
- No preview / download handlers for non-photo attachments on the detail view (preview / download callback props stay no-op).
- No "make primary" flow other than the existing star button on `PhotoCardWithStar`.
- No delete UI for photos on the detail view (photos are read-only except for set-primary; deletion remains form-only).
- No drag-reorder, no bulk upload, no paste-from-clipboard, no OCR trigger.

## UX

### Entry points (gated by `items:write` → `canWrite`)

| Location | Tapping it opens |
| --- | --- |
| Photo strip ExpansionTile header (`item_detail_sections.dart`) — trailing `IconButton(Icons.add_a_photo_outlined)` | Source sheet directly with `category = 'photo'` (camera / gallery / file picker) |
| Each non-photo category section header (warranty / manual / receipt / other) — trailing `IconButton(Icons.add_outlined)` | Source sheet directly with the matching category |
| Each non-photo category section **body** (when empty) — single "Add {type}" centered button | Same source sheet |

No new AppBar action. No new FAB. The detail view already has edit / duplicate / delete / sub-item / template in the overflow menu — adding a 6th entry there is noise.

### Flow per tap

1. User taps `+` on a header.
2. `ItemDetailAttachmentAdder.showSourceSheetForCategory(context, category, onDraft)` opens the existing `_AttachmentSourceSheetContent` for that category.
   - `photo` → camera + gallery + (no file picker — file picker is hidden for photos by existing logic).
   - `warranty` / `manual` / `attachment` → camera + gallery + file picker (any).
   - `receipt` → camera + gallery + file picker (jpg / jpeg / png / pdf only).
3. User picks source → `onDraft(ItemMediaUploadDraft)` fires.
4. Caller validates file size ≤ 25 MB (matches the form's existing guard, see `attachment_source_sheet.dart` use site in `item_form_attachment_section.dart:97`). Larger → snackbar `l10n.fileTooLargeAttachment`, no upload.
5. Caller invokes `controller.uploadAttachment(draft)`.
6. Controller sets `mediaMutationStatus = submitting`, calls `repository.uploadAttachment`, updates `state.detail` from server response, sets `mediaMutationStatus = success` or `failure`.
7. UI re-renders: new photo appears in `ItemPhotoGallery` carousel + photo strip; new non-photo row appears in the matching category section.
8. Failure: existing `mediaMutationFailure` Card in `DetailsTabView` (already wired, `details_tab_view.dart:124-138`) shows the error. Dismiss → `controller.clearMediaMutationFeedback()`.

### Behavior details

- `canWrite` false → all `+` buttons hidden. `ItemDetailScreen` already computes `canWrite` from `user?.can('items:write')`. No changes to permission logic.
- Newly uploaded photos are NOT auto-promoted to primary. The user taps the star on the chosen card. (Form behavior `_resolvePrimaryDrafts` is form-specific and stays unchanged.)
- New photo carousel still uses the existing `PageView`; new cards appear in the existing `PhotoCardWithStar` strip. No layout changes.
- Empty non-photo category section: render a single centered "Add {type}" button (no empty-state text), matching the gallery's empty-state pattern.

## Files

**New**
- `lib/features/items/ui/widgets/item_detail_attachment_adder.dart` (~80 LOC) — stateless helper exposing one public function:
  ```dart
  void showItemDetailAttachmentSourceSheet(
    BuildContext context, {
    required String category,
    required void Function(ItemMediaUploadDraft draft) onDraft,
  });
  ```
  Reuses the existing `showAttachmentSourceSheet` from `attachment_source_sheet.dart` unchanged. No new sheet widget.

**Modified**
- `lib/features/items/data/item_detail_controller.dart` (+4 LOC) — add `uploadAttachment` as a thin alias of `uploadPhoto`:
  ```dart
  Future<void> uploadAttachment(ItemMediaUploadDraft draft) =>
      uploadPhoto(draft);
  ```
  `uploadPhoto` is kept for source compatibility (no internal callers outside this file today, but stays as a deprecated alias).
- `lib/features/items/ui/widgets/tabs/details_tab_view.dart` (+18 LOC) — extend `DetailsTabView`:
  - New props `onAddAttachment: void Function(String category)?`, `canWrite: bool` (existing `canWrite` field is currently marked `unused_field` — drop the suppression, wire it).
  - In `build`, fetch the controller once more (already done) and pass `onAddAttachment` and `canWrite` to `ItemDetailSections`.
  - Also pass `onAddPhoto: () => onAddAttachment?.call('photo')` to `ItemPhotoGallery` — the gallery's empty-state `TextButton.icon` already exists (`item_photo_gallery.dart:47-51`) and currently fires nothing. With this wire it becomes the empty-state entry point; the photo-strip header `+` becomes the non-empty entry point. Never both visible at once.
- `lib/features/items/ui/widgets/item_detail_sections.dart` (+30 LOC) — extend `ItemDetailSections`:
  - New props `onAddAttachment: ValueChanged<String>?`, `canWrite: bool` (default `true` so existing tests don't break).
  - Photo strip ExpansionTile (`item_detail_sections.dart:453-475`): when `onAddAttachment != null && canWrite`, render `Row(title, Spacer, IconButton(Icons.add_a_photo_outlined, tooltip: l10n.addItemPhotoTooltip, onPressed: () => onAddAttachment!('photo')))`. Title still `l10n.primaryPhoto` (matches existing label; rename out of scope).
  - Each non-photo category section: replace the existing `SectionHeader(label)` with a `_SectionHeaderWithAdd(label, onAdd: canWrite ? () => onAddAttachment!(type) : null)`. The new row mirrors the photo-strip header.
  - Empty category body: when `(grouped[type] ?? []).isEmpty && onAddAttachment != null && canWrite`, render a centered `OutlinedButton.icon(Icons.add_outlined, label: l10n.itemFormAddAttachment, onPressed: () => onAddAttachment!(type))`.
- `lib/features/items/ui/item_detail_screen.dart` (+8 LOC) — compute `onAddAttachment` and pass through:
  ```dart
  void onAddAttachment(String category, ItemMediaUploadDraft draft) {
    controller.uploadAttachment(draft);
  }
  ```
  Pass to `DetailsTabView(itemId, detail, path, showAll, onSetPrimary, canWrite, onAddAttachment: ...)`. Keep the existing `canWrite` variable.
- `lib/l10n/app_en.arb` and `app_ar.arb` (+2 keys each) — add:
  - `addItemPhotoTooltip` — "Add photo"
  - `addItemAttachmentTooltip` — "Add attachment"
  Regenerate `app_localizations.dart`, `app_localizations_en.dart`, `app_localizations_ar.dart` via `flutter gen-l10n` (matches the existing generated-file pattern).

No other files touched. No `pubspec.yaml` changes. No router changes. No permission checks beyond the existing `canWrite` lookup.

## Data flow

```
User taps +
  → ItemDetailAttachmentAdder.showSourceSheetForCategory(context, category, onDraft)
    → showAttachmentSourceSheet(context, category: category, onDraftReady: ...)
      → ImagePicker / FilePicker
    → onDraft(draft) (adapter closure in DetailsTabView)
      → size check (25 MB) → if fail, snackbar
      → controller.uploadAttachment(draft)
        → _runMediaMutation → repository.uploadAttachment
        → state.detail = response.detail
        → state.mediaMutationStatus = success | failure
  → Consumer rebuilds → gallery + photo strip + categorized rows reflect new data
```

## Error handling

| Failure | Surfacing |
| --- | --- |
| File > 25 MB | `ScaffoldMessenger.showSnackBar(l10n.fileTooLargeAttachment)`. No state change. |
| User dismisses sheet without picking | Silent no-op. |
| `repository.uploadAttachment` throws | `_runMediaMutation` catches → `mediaMutationStatus = failure`. The `DetailsTabView` Card renders with `l10n.itemMediaMutationFailure` + a "Dismiss" `TextButton` calling `controller.clearMediaMutationFeedback()` (already wired). |
| Network cancel (autoDispose) | `_runMediaMutation` rethrows → caught by `printError`, no state change. |
| `canWrite` false | Buttons hidden. No fallback path. |
| Detail not loaded | `uploadAttachment` early-exits if `state.detail == null` (existing guard in `uploadPhoto`). No-op. |

## Localization

Two new tooltip keys, English + Arabic:

- `addItemPhotoTooltip`: en = "Add photo", ar = "إضافة صورة"
- `addItemAttachmentTooltip`: en = "Add attachment", ar = "إضافة مرفق"

All other strings reused from existing keys: `addItemPhoto`, `itemFormAddAttachment`, `attachmentSectionWarranty` / `attachmentSectionManuals` / `attachmentSectionReceipts` / `attachmentSectionOther`, `fileTooLargeAttachment`, `itemMediaMutationFailure`, `dismiss`.

## Testing

- One widget test for `ItemDetailAttachmentAdder`: stub `showAttachmentSourceSheet` via `pumpWidget` + a test harness widget that captures the draft; assert that the harness receives an `ItemMediaUploadDraft` with the requested `category` after a tap. (Existing detail/section tests untouched.)
- One controller test: `ItemDetailController.uploadAttachment(draft)` calls `repository.uploadAttachment` once with the given draft and updates `state.detail` on success. Mirrors the existing pattern for `uploadPhoto`.
- All existing tests must still pass (no public-API removals).

## Out-of-scope follow-ups (deferred)

- Delete UI for photos on detail view (deferred — requires a new permission check + bottom-sheet confirmation).
- Preview / download handlers for non-photo rows on detail view (deferred — requires a URL-launcher / file-download service decision; out of scope for "add" feature).
- Drag-reorder for photos on detail view (deferred — form already supports this for queued drafts; saved-photo reorder is a separate feature).
- Auto-promote newly uploaded photo to primary (deferred — surprising UX; user already has the star button).