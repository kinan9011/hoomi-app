---
phase: 154
plan: 03
status: complete
date: 2026-07-21
commit_count: 2
---

# Plan 154-03: Printing Locations Controller + Picker l10n

## Outcome

- New controller `printingLocationsControllerProvider` (StateNotifier) in `lib/features/printing/data/printing_locations_controller.dart` wraps `LocationsRepository.fetchLocations()` with the same shape used by other printing list controllers (`PrintingLabelPresetsController`).
- Eager-loads on first read; `refresh()` is explicit and cancels any in-flight `CancelToken` to avoid stale responses.
- Exposes `locations`, `status`, `error` via `PrintingLocationsState`. Status enum mirrors existing controllers: `initial / loading / loaded / empty / failure`.
- `findById(String id)` returns the matching `LocationSummary` or null — used by the spool detail chip (Plan 154-04).
- 3 new l10n keys for the picker UI (`printingLocationPickerTitle`, `printingLocationPickerEmpty`, `printingLocationPickerClear`) shipped in all 3 .arb files + regenerated localizations.

## Test Results

- **Controller tests:** 6/6 pass (initial loading state, populated success, empty-list success-not-failure, network failure surfaces as failure + exception, refresh replaces list, findById).
- **Analyzer:** clean.

## Commits

1. `test(154-03): add failing printing-locations controller tests`
2. `feat(154-03): add printing locations controller and picker l10n keys`

## Deviations

- Test fix: initial RED build failed to import `dart:async` for `Completer`. One-line addition; committed inline as part of the GREEN commit. No semantic change.

## Requirements Addressed

- LOC-01: cached locations provider ✓
- LOC-05: 3 picker l10n keys ✓