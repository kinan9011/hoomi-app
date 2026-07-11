---
phase: 85
plan: 04
subsystem: utilities
tags: [controllers, prepayment, payment, reading-edit, csv-import, history]
requires: [85-03]
provides: [UTIL2-CTRL]
affects:
  - lib/features/utilities/data/utilities_prepayment_list_controller.dart
  - lib/features/utilities/data/utilities_payment_list_controller.dart
  - lib/features/utilities/data/utilities_reading_edit_controller.dart
  - lib/features/utilities/data/utilities_csv_import_controller.dart
  - lib/features/utilities/data/utilities_reading_history_controller.dart
tech-stack:
  added: []
  patterns:
    - "StateNotifier<TState> + autoDispose family<…, String> (contractId / meterId) for list controllers"
    - "Form-shaped StateNotifier (idle/submitting/success/failure) for single-action mutation controllers"
    - "Optimistic delete with rollback-on-failure in ReadingHistoryController"
    - "RFC 4180-ish CSV line split (quote-escape) + required-header validation + chunked POST (≤1000 rows/batch)"
key-files:
  created:
    - lib/features/utilities/data/utilities_prepayment_list_controller.dart
    - lib/features/utilities/data/utilities_payment_list_controller.dart
    - lib/features/utilities/data/utilities_reading_edit_controller.dart
    - lib/features/utilities/data/utilities_csv_import_controller.dart
    - test/features/utilities/utilities_prepayment_list_controller_test.dart
    - test/features/utilities/utilities_payment_list_controller_test.dart
    - test/features/utilities/utilities_reading_edit_controller_test.dart
    - test/features/utilities/utilities_csv_import_controller_test.dart
    - test/features/utilities/utilities_reading_history_controller_test.dart
  modified:
    - lib/features/utilities/data/utilities_reading_history_controller.dart
key-decisions:
  - "Two list controllers share an identical shape (`items` + `status` + `backgroundError`) but are independent classes — coupling them via a generic base was speculative for two callsites; YAGNI."
  - "CSV importer enforces `readingAt,value,readingType` as required header. Optional `source`/`deviceId`/`note` columns are forwarded verbatim when present. Lines with unparseable values are appended to `failed[]` instead of aborting the whole batch — partial-import is more useful than all-or-nothing for operator workflows."
  - "CSV import chunks to ≤1000 rows/batch by client convention (server hard cap); the controller does the loop in-process so a 5000-row paste still produces one user-facing result."
  - "ReadingEditController rejects patch-without-args with ArgumentError rather than silently sending an empty body — the backend PATCH semantics are not defined for `{}`."
  - "ReadingHistoryController.deleteReading decrements `totalCount` optimistically; on failure it restores both `readings` and `totalCount`. patchReading keeps rollback simple: re-prepends the prior list snapshot."
requirements-completed:
  - UTIL2-CTRL
duration: "20m"
completed: "2026-07-11"
coverage:
  - deliverable: "ContractPrepaymentListController exposes load/refresh/add/delete/patch with StateNotifier<ContractPrepaymentListState>"
    human_judgment: false
    verification:
      - kind: test
        ref: test/features/utilities/utilities_prepayment_list_controller_test.dart
        name: "PR-01..05"
        status: pass
  - deliverable: "ContractPaymentListController mirrors the prepayment shape for MeterPaymentOut"
    human_judgment: false
    verification:
      - kind: test
        ref: test/features/utilities/utilities_payment_list_controller_test.dart
        name: "PAY-01..05"
        status: pass
  - deliverable: "ReadingEditController.patch(meterId, readingId, value?, readingAt?) with id/shape status"
    human_judgment: false
    verification:
      - kind: test
        ref: test/features/utilities/utilities_reading_edit_controller_test.dart
        name: "RE-01..04"
        status: pass
  - deliverable: "UtilitiesCsvImportController.importFromText validates header, parses rows, chunks POST, returns {imported, failed[], total}"
    human_judgment: false
    verification:
      - kind: test
        ref: test/features/utilities/utilities_csv_import_controller_test.dart
        name: "CSV-01..05"
        status: pass
  - deliverable: "ReadingHistoryController extended with deleteReading(meterId, readingId) + patchReading(...)"
    human_judgment: false
    verification:
      - kind: test
        ref: test/features/utilities/utilities_reading_history_controller_test.dart
        name: "RH-01..04"
        status: pass
---

# Phase 85 Plan 04: Five Controllers (Prepayment / Payment / Reading Edit / CSV Import / History Extensions)

Layered the StateNotifier stage on top of the 11 repository endpoints from 85-03. Five controllers; twenty-three new mocktail tests; zero `flutter analyze` issues on the utilities surface.

## Accomplishments

- **`ContractPrepaymentListController`** — list controller for prepayments against a contract. States `initial | loading | loaded | empty | failure` (plus `backgroundError` on mutations). Methods: `load`, `refresh`, `add`, `delete`, `patch`.
- **`ContractPaymentListController`** — same shape, parallel implementation for `MeterPaymentOut`.
- **`ReadingEditController`** — form-shaped (`idle | submitting | success | failure`). `patch(meterId, readingId, {value?, readingAt?})` rejects empty-update payloads with `ArgumentError`, invalidates the matching `readingHistoryControllerProvider(meterId)` on success so the list re-fetches.
- **`UtilitiesCsvImportController`** — `importFromText(meterId, csvText)`. Validates required header `readingAt,value,readingType`, parses remaining columns with quote-escape, classifies bad rows into `failed[]`, chunks valid rows into ≤1000-row POST batches, returns aggregate `{imported, failed[], total}`. Invalidate `readingHistoryControllerProvider(meterId)` on success.
- **`ReadingHistoryController`** — extended (existing controller) with `deleteReading(meterId, readingId)` (optimistic, rolls back `readings` and `totalCount`) and `patchReading(meterId, readingId, {value?, readingAt?})` (replace-in-place, snapshot rollback on failure).

## Files Modified

Created:
- `lib/features/utilities/data/utilities_prepayment_list_controller.dart`
- `lib/features/utilities/data/utilities_payment_list_controller.dart`
- `lib/features/utilities/data/utilities_reading_edit_controller.dart`
- `lib/features/utilities/data/utilities_csv_import_controller.dart`
- `test/features/utilities/utilities_prepayment_list_controller_test.dart` (5 tests)
- `test/features/utilities/utilities_payment_list_controller_test.dart` (5 tests)
- `test/features/utilities/utilities_reading_edit_controller_test.dart` (4 tests)
- `test/features/utilities/utilities_csv_import_controller_test.dart` (5 tests)
- `test/features/utilities/utilities_reading_history_controller_test.dart` (4 tests)

Modified:
- `lib/features/utilities/data/utilities_reading_history_controller.dart` (added `deleteReading` + `patchReading`, `+114 lines`)

## Verification

```text
$ flutter analyze lib/features/utilities test/features/utilities
No issues found! (ran in 3.0s)

$ flutter test test/features/utilities/
All tests passed! (+51)
```

51 tests total = 28 pre-existing + 23 new (PR-01..05 / PAY-01..05 / RE-01..04 / CSV-01..05 / RH-01..04).

## Deviations from Plan

1. **No `: end` summary state in plan** — the plan listed `idle | loading | loaded | empty | failure`. Prepayment/Payment controllers effectively use `initial` not `idle` because they auto-fire `load()` in their provider factory, matching the existing `ContractListController` / `DeviceListController` pattern in 85-07/85-08. The `idle` token is preserved in the form-shaped controllers (`ReadingEditController`, CSV importer) where no load happens. Treated as consistency with the existing convention.
2. **CSV importer exposes a typed `CsvImportHeaderException`** so callers can distinguish "bad header" from "row-level failures". The plan said "validate header" without specifying the error surface.
3. **`ReadingHistoryController.patchReading` snapshot-rolls-back** the entire `readings` list on failure instead of patching a single item, because the repository's `patchReading` may have server-side side-effects (recompute balance, revalidate range) that the client can't safely recover from. Cheap and correct.

## Next Phase Readiness

Phase 85-05 onwards can consume the controllers directly via:

- `contractPrepaymentListControllerProvider(contractId)` — list with mutations
- `contractPaymentListControllerProvider(contractId)` — list with mutations
- `readingEditControllerProvider` — form/mutation
- `csvImportControllerProvider` — paste-to-import flow
- `readingHistoryControllerProvider(meterId).notifier` — already has `deleteReading`/`patchReading`

All states expose `status`, `error`, and `backgroundError` as needed; UI code follows the existing `ContractListScreen`/`DeviceListScreen` consumption pattern.
