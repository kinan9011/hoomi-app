---
phase: 73-input-validation-security
plan: "03"
subsystem: items-upload-pipeline
tags: [security, file-size, dos-prevention, l10n, sec-15]
dependency_graph:
  requires: []
  provides: [file-size-guards-csv, file-size-guards-attachment]
  affects: [items_list_screen, item_form_attachment_section]
tech_stack:
  added: []
  patterns: [ui-layer-size-check, snackbar-rejection]
key_files:
  created: []
  modified:
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
    - lib/features/items/ui/items_list_screen.dart
    - lib/features/items/ui/widgets/item_form_attachment_section.dart
decisions:
  - Placed attachment size check at onDraftReady call site in item_form_attachment_section.dart (UI layer, BuildContext available) rather than in the StateNotifier, avoiding state-field complexity
  - Used File.lengthSync() for attachment size check — draft.filePath is always non-null (required field on ItemMediaUploadDraft)
  - Used result.files.single.size (PlatformFile field, no disk I/O) for CSV check before File() construction, consistent with plan intent
metrics:
  duration: "8 minutes"
  completed: "2026-06-14"
  tasks_completed: 2
  tasks_total: 2
  files_modified: 7
---

# Phase 73 Plan 03: File Size Guards (SEC-15) Summary

File size validation guards added to the CSV import pipeline (5 MB limit) and attachment queue pipeline (25 MB limit), preventing denial-of-service from oversized uploads reaching the backend.

## Tasks Completed

### Task 1: L10n strings — commit 12de7a9
- Added `fileTooLargeAttachment` and `fileTooLargeCsv` keys to `app_en.arb` and `app_ar.arb`
- Added abstract getter declarations to `app_localizations.dart`
- Added English implementations to `app_localizations_en.dart`
- Added Arabic implementations to `app_localizations_ar.dart`

### Task 2: Size guards — commit fb31867
- **CSV guard** (`items_list_screen.dart` `_onImportCsv`): checks `result.files.single.size > 5_242_880` after null guards, before `File()` construction — shows `SnackBar(fileTooLargeCsv)` and returns early
- **Attachment guard** (`item_form_attachment_section.dart` `onDraftReady` callback): checks `File(draft.filePath).lengthSync() > 26_214_400` before calling `widget.onAddQueued` — shows `SnackBar(fileTooLargeAttachment)` and returns early

## Must-Have Verification

| Truth | Status |
|-------|--------|
| CSV import rejects > 5 MB with SnackBar before calling importItems | SATISFIED — size check at line 441, returns before File() at line 451 |
| addQueuedMedia rejects > 25 MB with SnackBar before constructing ItemMediaUploadDraft | SATISFIED — guard at call site prevents onAddQueued invocation |
| Error strings in both app_en.arb and app_ar.arb | SATISFIED — both keys present in both files |

## Deviations from Plan

**1. [Rule 2 - Missing functionality] Added abstract declarations to generated localizations files**
- **Found during:** Task 2 analysis
- **Issue:** `app_localizations.dart`, `app_localizations_en.dart`, `app_localizations_ar.dart` are hand-maintained in this project (not build_runner generated). The ARB-only change was insufficient.
- **Fix:** Added abstract getters to `app_localizations.dart` and `@override` implementations to both locale files.
- **Files modified:** `lib/l10n/app_localizations.dart`, `lib/l10n/app_localizations_en.dart`, `lib/l10n/app_localizations_ar.dart`
- **Commit:** fb31867 (included in Task 2 commit)

**2. [Rule 1 - Bug] Attachment guard placed at call site, not in controller**
- The plan offered a "SIMPLER ALTERNATIVE" — use the UI call site if BuildContext is available. Confirmed `onDraftReady` in `item_form_attachment_section.dart` has BuildContext in scope, so the guard was placed there instead of adding state fields to the controller.
- This is the cleaner approach and matches plan guidance.

## Known Stubs

None.

## Threat Flags

None — no new network endpoints or trust boundaries introduced.

## Self-Check

- [x] `lib/features/items/ui/items_list_screen.dart` contains `fileTooLargeCsv`
- [x] `lib/features/items/ui/widgets/item_form_attachment_section.dart` contains `fileTooLargeAttachment`
- [x] `lib/l10n/app_en.arb` contains both keys
- [x] `lib/l10n/app_ar.arb` contains both keys
- [x] Commit 12de7a9 exists (Task 1)
- [x] Commit fb31867 exists (Task 2)
- [x] `flutter analyze lib/features/items/` — zero errors (54 pre-existing info lints)

## Self-Check: PASSED
