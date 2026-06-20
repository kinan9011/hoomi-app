---
phase: 79
plan: 03
subsystem: utilities
tags: [reading-history, modal-sheet, pagination, riverpod, l10n]
dependency_graph:
  requires: [79-01]
  provides: [reading-history-screen, reading-form-sheet, reading-controllers]
  affects: [app_router]
tech_stack:
  added: []
  patterns: [autoDispose.family StateNotifier, paginated load/loadMore, ConsumerStatefulWidget, SegmentedButton mode toggle, showModalBottomSheet]
key_files:
  created:
    - lib/features/utilities/data/utilities_reading_history_controller.dart
    - lib/features/utilities/data/utilities_reading_form_controller.dart
    - lib/features/utilities/ui/utilities_reading_history_screen.dart
    - lib/features/utilities/ui/widgets/utilities_reading_form_sheet.dart
  modified:
    - lib/core/routing/app_router.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - "ReadingHistoryController uses autoDispose.family keyed by meterId — no ..load() in provider, widget triggers via addPostFrameCallback"
  - "ReadingFormController captures Ref in constructor to call ref.invalidate(readingHistoryControllerProvider(meterId)) on success"
  - "recordedAt on MeterReadingOut is DateTime? (nullable) — display falls back to em dash if null"
metrics:
  duration: "~6 minutes"
  completed: "2026-06-20"
  tasks_completed: 2
  files_created: 4
  files_modified: 6
---

# Phase 79 Plan 03: Reading Modal Sheet + History Screen Summary

Paginated reading history (newest-first) and modal recording sheet for utility meters — ported ActivityTabController pagination pattern to ReadingHistoryController, wired ref.invalidate refresh on submit.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | ReadingHistoryController + ReadingFormController | 3d7ecb0 | utilities_reading_history_controller.dart, utilities_reading_form_controller.dart |
| 2 | Screens + Router + L10n | 3d7ecb0 | utilities_reading_history_screen.dart, utilities_reading_form_sheet.dart, app_router.dart, app_en.arb, app_ar.arb |

## What Was Built

**ReadingHistoryController** (`autoDispose.family<String>`): Paginated controller ported from ActivityTabController. Supports `load()` (page 1), `loadMore()` (append next page, guards `hasMore && !isLoadingMore`), `refresh()` (reset then load). DioException cancel guard on all methods.

**ReadingFormController** (`autoDispose`): Form controller that captures `Ref` in constructor. `submit(meterId, MeterReadingCreate)` calls `createReading` then `ref.invalidate(readingHistoryControllerProvider(meterId))` on success to trigger history refresh. `clearFeedback()` resets to idle.

**UtilitiesReadingHistoryScreen**: ConsumerStatefulWidget with ScrollController. Three-phase state guards (loading/failure/empty), then paginated ListView with `_ReadingRow` + `_ModeBadge` + `_LoadMoreFooter`. FAB opens `UtilitiesReadingFormSheet` via `showModalBottomSheet`. Scroll listener triggers `loadMore` at 200px from bottom.

**UtilitiesReadingFormSheet**: ConsumerStatefulWidget modal. `SegmentedButton<ReadingMode>` for cumulative/delta toggle. `_DateTimePickerField` chains `showDatePicker` + `showTimePicker` with mounted guards. Value field validated as non-empty parseable double. Submit calls controller then pops; error shows SnackBar.

**Routes**: `GoRoute(path: 'readings')` nested inside `meters/:id` in app_router.dart.

**L10n**: 23 new keys in both `app_en.arb` and `app_ar.arb` (readings section: title, empty states, form labels, success/error messages).

## Deviations from Plan

**1. [Rule 1 - Bug] MeterReadingOut.recordedAt is DateTime? not DateTime**
- **Found during:** Task 2 — flutter analyze caught `argument_type_not_assignable`
- **Issue:** The model field `recordedAt` in `MeterReadingOut` is declared `required DateTime? recordedAt` (nullable), so `DateFormat.format()` required non-null
- **Fix:** Guarded with `reading.recordedAt != null ? DateFormat(...).format(reading.recordedAt!) : '—'`
- **Files modified:** utilities_reading_history_screen.dart
- **Commit:** 3d7ecb0

## Known Stubs

None — all data flows through real controllers and repository calls.

## Threat Surface Scan

No new network endpoints, auth paths, or schema changes beyond what the plan's threat model covers (T-79-03-01 through T-79-SC). Value validation (T-79-03-01) implemented: non-empty + double.tryParse check. loadMore guard (T-79-03-02) implemented: `if (!state.hasMore || state.isLoadingMore) return;`.

## Self-Check: PASSED

- `lib/features/utilities/data/utilities_reading_history_controller.dart` — FOUND
- `lib/features/utilities/data/utilities_reading_form_controller.dart` — FOUND
- `lib/features/utilities/ui/utilities_reading_history_screen.dart` — FOUND
- `lib/features/utilities/ui/widgets/utilities_reading_form_sheet.dart` — FOUND
- Commit 3d7ecb0 — FOUND
- `readingHistoryControllerProvider` in controller — FOUND
- `ref.invalidate(readingHistoryControllerProvider` in form controller — FOUND
- `utilitiesReadingsTitle` in app_en.arb — FOUND (23 keys total)
- `readings` GoRoute in app_router.dart — FOUND
