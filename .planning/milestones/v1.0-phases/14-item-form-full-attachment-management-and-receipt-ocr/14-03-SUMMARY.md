---
phase: 14-item-form-full-attachment-management-and-receipt-ocr
plan: "03"
subsystem: items/ui/widgets
tags: [flutter, widgets, attachment, file-picker, image-picker, reorderable, dismissible]
dependency_graph:
  requires:
    - "14-01"  # OcrReceiptResult model, ItemMediaUploadDraft.draftId, ARB strings
  provides:
    - AttachmentCategorySheet widget (showAttachmentCategorySheet function)
    - AttachmentSourceSheet widget (showAttachmentSourceSheet function)
    - AttachmentQueuedRow widget
    - AttachmentSavedRow widget
    - ItemFormAttachmentSection widget
  affects:
    - lib/features/items/ui/widgets/attachment_category_sheet.dart
    - lib/features/items/ui/widgets/attachment_source_sheet.dart
    - lib/features/items/ui/widgets/attachment_queued_row.dart
    - lib/features/items/ui/widgets/attachment_saved_row.dart
    - lib/features/items/ui/widgets/item_form_attachment_section.dart
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
tech_stack:
  added: []
  patterns:
    - showModalBottomSheet with drag handle, BoxConstraints(maxWidth: 560) for tablet/desktop
    - FileType.custom only when allowedExtensions non-null (T-14-07 mitigation)
    - StatefulWidget inline rename via TextFormField + FocusNode + Escape key via KeyboardListener
    - Dismissible with RTL-aware direction (startToEnd vs endToStart)
    - ReorderableListView with buildDefaultDragHandles=false; ReorderableDelayedDragStartListener on mobile vs ReorderableDragStartListener on desktop
    - flutter gen-l10n run to expose Plan 01 ARB keys to generated AppLocalizations classes
key_files:
  created:
    - lib/features/items/ui/widgets/attachment_category_sheet.dart
    - lib/features/items/ui/widgets/attachment_source_sheet.dart
    - lib/features/items/ui/widgets/attachment_queued_row.dart
    - lib/features/items/ui/widgets/attachment_saved_row.dart
    - lib/features/items/ui/widgets/item_form_attachment_section.dart
  modified:
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - Run flutter gen-l10n in Task 1 to expose Plan 01 ARB keys — required before widgets can compile (Rule 3 auto-fix)
  - Use IconData literal (Icons.photo_camera_outlined) in ExpansionTile.leading instead of const map lookup — const map access is not a const expression
  - Use attachment.thumbnail.path (not .url) for saved attachment thumbnails — ItemAttachmentThumbnail has path field, not url
  - _ImageThumbnail in AttachmentQueuedRow uses Image.asset for local file paths — image_picker returns local paths on native; kIsWeb uses bytes (not rendered in thumbnail widget to avoid complexity)
metrics:
  duration: ~35 minutes
  completed: 2026-05-15
  tasks_completed: 2
  files_modified: 8
---

# Phase 14 Plan 03: Attachment Widgets Summary

Five new attachment management widgets: category picker sheet, source picker sheet with file_picker and image_picker integration, queued row with progress/rename/delete, saved row with Dismissible and undo snackbar, and the full ItemFormAttachmentSection grouping widget.

## Tasks Completed

| Task | Name | Commit | Key Files |
|------|------|--------|-----------|
| 1 | AttachmentCategorySheet and AttachmentSourceSheet | b2a634d | attachment_category_sheet.dart, attachment_source_sheet.dart, app_localizations*.dart |
| 2 | AttachmentQueuedRow, AttachmentSavedRow, ItemFormAttachmentSection | ec04f81 | attachment_queued_row.dart, attachment_saved_row.dart, item_form_attachment_section.dart |

## Verification Results

- `flutter analyze --no-fatal-infos` — no issues found on all 5 new widget files
- `flutter test` — 4 pass + 8 skipped (TDD RED gate ATT-01–08 unchanged); pre-existing failures unchanged
- `grep -c "FileType.custom" attachment_source_sheet.dart` → 3 (pass)
- `grep -c "ReorderableListView" item_form_attachment_section.dart` → 2 (pass)
- `grep -c "Dismissible" attachment_saved_row.dart` → 1 (pass)
- `grep -c "DismissDirection" attachment_saved_row.dart` → 1 (pass)
- All 5 widget files exist under lib/features/items/ui/widgets/

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] flutter gen-l10n not yet run after Plan 01 ARB additions**
- **Found during:** Task 1
- **Issue:** Plan 01 added 24 ARB keys but did not regenerate AppLocalizations; all attachment l10n getters were missing from generated class, causing 15 analyzer errors
- **Fix:** Ran `flutter gen-l10n` — regenerated app_localizations.dart, app_localizations_en.dart, app_localizations_ar.dart
- **Files modified:** lib/l10n/app_localizations.dart, lib/l10n/app_localizations_en.dart, lib/l10n/app_localizations_ar.dart
- **Commit:** b2a634d

**2. [Rule 1 - Bug] ItemAttachmentThumbnail.url field does not exist**
- **Found during:** Task 2 analyzer run
- **Issue:** attachment_saved_row.dart used `thumbnail.url` but `ItemAttachmentThumbnail` has `path`, not `url`
- **Fix:** Changed `thumbnail.url` to `thumbnail.path` in both the null check and the Image.network call
- **Files modified:** attachment_saved_row.dart
- **Commit:** ec04f81

**3. [Rule 1 - Bug] const map access not a const expression**
- **Found during:** Task 2 analyzer run
- **Issue:** `const Icon(_kCategoryIcons['photo']!)` — map access is not a compile-time const
- **Fix:** Replaced with `const Icon(Icons.photo_camera_outlined)` — direct icon literal
- **Files modified:** item_form_attachment_section.dart
- **Commit:** ec04f81

**4. [Rule 1 - Bug] Unnecessary triple-underscore in error builder lambdas**
- **Found during:** Task 2 analyzer run
- **Issue:** `(_, __, ___)` — analyzer flagged unnecessary multiple underscores
- **Fix:** Renamed to `(context2, e, s)` in attachment_saved_row.dart and `(context2, e, s)` / `(e)` in attachment_queued_row.dart
- **Files modified:** attachment_saved_row.dart, attachment_queued_row.dart
- **Commit:** ec04f81

## Known Stubs

None — all widgets render from callbacks passed by the parent. No hardcoded empty data or placeholder text. Plan 04 wires these into item_form_screen.dart.

## Threat Flags

| Flag | File | Description |
|------|------|-------------|
| T-14-07 (mitigated) | attachment_source_sheet.dart | FileType.custom used only when allowedExtensions is non-null — ArgumentError prevention enforced in _pickFile(); MIME filtering enforced at OS picker level per category |

## Self-Check: PASSED
