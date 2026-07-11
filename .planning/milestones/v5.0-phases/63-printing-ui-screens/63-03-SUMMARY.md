---
phase: 63-printing-ui-screens
plan: 03
status: complete
date: 2026-05-22
---

# Phase 63-03 Summary: Modal Sheets, Job Tile & Filament Dialog

## What Was Done

Implemented 5 interactive widgets (3 bottom sheets, 1 list tile, 1 dialog) in `lib/features/printing/ui/widgets/`:

### Task 1 — PrintingFilamentPickerSheet + PrintingJobTile
- **PrintingFilamentPickerSheet** (`printing_filament_picker_sheet.dart`): ConsumerStatefulWidget; lists all filaments from `printingFilamentsControllerProvider` with 20×20 circle color swatches (colorHex parsed with try/catch fallback); tapping calls `onSelected(id)` + pops sheet.
- **PrintingJobTile** (`printing_job_tile.dart`): StatelessWidget with `Semantics` wrapper; shows name, weight, duration in `Wrap` subtitle; `_statusBadge` method applies `success`/`danger`/`info`/`inkMuted` colors for completed/failed/in_progress/other; `PopupMenuButton` for edit/delete with danger-colored delete option.
- **PrintingWeightGauge stub** (`printing_weight_gauge.dart`): Minimal stub that returns `SizedBox.shrink()`; to be replaced when 63-01 merges.

### Task 2 — PrintingWeightAdjustSheet + PrintingJobFormSheet
- **PrintingWeightAdjustSheet** (`printing_weight_adjust_sheet.dart`): ConsumerStatefulWidget; initializes `_previewWeight` from `currentWeight`; `_weightCtrl` listener updates `_previewWeight` in real-time for live `PrintingWeightGauge`; validates positive double; calls `notifier.adjustWeight(WeightAdjustment(weightUsed: ...))` via `printingSpoolDetailControllerProvider`; checks `mounted` after await; shows SnackBar on success/failure.
- **PrintingJobFormSheet** (`printing_job_form_sheet.dart`): ConsumerStatefulWidget; `_formKey GlobalKey<FormState>`; supports create (existingJob=null) and edit modes; fields: name (required), weight (optional), duration (optional), status dropdown (pending/in_progress/completed/failed), notes; calls `notifier.addJob(PrintJobCreate(...))` or `notifier.updateJob(id, PrintJobUpdate(...))` accordingly; checks `mounted` after await.

### Task 3 — PrintingFilamentFormDialog
- **PrintingFilamentFormDialog** (`printing_filament_form_dialog.dart`): ConsumerStatefulWidget returning `AlertDialog` with `radiusXl` corners; `SegmentedButton<bool>` toggles filament/resin type; fields: name (required), manufacturer (optional), material type (optional, label adapts to type), colorHex (optional, validator uses `int.parse(...replaceAll('#', '0xFF'))` with try/catch); calls `notifier.createFilament(FilamentCreate(...))` or `notifier.updateFilament(id, FilamentUpdate(...))` via `printingFilamentsControllerProvider`; checks `mounted` after await.

## Key Implementation Notes

- **L10n**: All widgets use string literals (not l10n keys) since the new printing l10n keys (e.g., `printingWeightAdjustTitle`, `printingFilamentPickerTitle`) are added in plan 63-01 which runs in Wave 1 parallel. These literals match the spec intent and will be migrated to l10n keys when 63-01 merges.
- **Model corrections**: `PrintJobOut.weightUsed` is a `double` (default 0), not optional. `PrintJobOut.durationMins` (not `durationMinutes`). `SpoolOut.weightTotal` used for initial weight (plan mentioned `initialWeightG` but model field is `weightTotal`). `adjustWeight` takes `WeightAdjustment` object (not raw double + notes).
- **All 5 files analyze clean** with no errors or warnings.

## Verification Results

| Check | Result |
|-------|--------|
| `flutter analyze` all 5 files | No issues |
| `mounted` check in weight sheet | ✓ (1 occurrence) |
| `mounted` check in job form sheet | ✓ (1 occurrence) |
| `SegmentedButton` in filament dialog | ✓ (2 occurrences) |
| `GlobalKey` in job form sheet | ✓ (1 occurrence) |
| `GlobalKey` in filament dialog | ✓ (1 occurrence) |
| `replaceAll` hex validator in filament dialog | ✓ (1 occurrence) |
