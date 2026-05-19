---
phase: 14-item-form-full-attachment-management-and-receipt-ocr
plan: "01"
subsystem: items/models, items/data, l10n
tags: [models, freezed, ocr, localization, tdd, file-picker]
dependency_graph:
  requires: []
  provides:
    - OcrReceiptResult Freezed model
    - ItemMediaUploadDraft.draftId field
    - ItemsRepository.ocrReceipt()
    - file_picker dependency
    - Phase 14 ARB strings (en + ar)
    - Failing test stubs ATT-01 through ATT-08
  affects:
    - lib/features/items/models/item_models.dart
    - lib/features/items/models/item_models.freezed.dart
    - lib/features/items/models/item_models.g.dart
    - lib/features/items/data/items_repository.dart
    - pubspec.yaml
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - test/features/items/item_form_controller_test.dart
tech_stack:
  added:
    - file_picker: ^8.0.3
  patterns:
    - Freezed model with @JsonKey(includeFromJson: false, includeToJson: false) for draftId
    - @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson) on OcrReceiptResult.purchaseDate
    - _guard() wrapper pattern for new ocrReceipt() repository method
    - dynamic-typed test stubs with skip: for TDD RED phase
key_files:
  created: []
  modified:
    - lib/features/items/models/item_models.dart
    - lib/features/items/models/item_models.freezed.dart
    - lib/features/items/models/item_models.g.dart
    - lib/features/items/data/items_repository.dart
    - pubspec.yaml
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - test/features/items/item_form_controller_test.dart
decisions:
  - Use dynamic-typed test stubs for TDD RED gate — methods don't exist yet, so stubs use `dynamic c` to compile while remaining skipped
  - Reuse existing _nullableDateTimeFromJson/_nullableDateTimeToJson for OcrReceiptResult.purchaseDate — already in scope, no duplication
  - Place ocrReceipt() after deleteAttachment() — logical grouping with attachment-related operations
metrics:
  duration: ~25 minutes
  completed: 2026-05-15
  tasks_completed: 3
  files_modified: 8
---

# Phase 14 Plan 01: Data Layer Foundation and TDD Gate Summary

OcrReceiptResult Freezed model and draftId field added; ocrReceipt() repository method wired to POST /api/v1/ocr/receipt; file_picker added; 24 ARB strings for en+ar; 8 skipped TDD stubs establish the RED gate.

## Tasks Completed

| Task | Name | Commit | Key Files |
|------|------|--------|-----------|
| 1 | Extend item_models.dart — draftId and OcrReceiptResult | 3286212 | item_models.dart, item_models.freezed.dart, item_models.g.dart |
| 2 | Add ocrReceipt() to ItemsRepository and file_picker to pubspec | 8ac4974 | items_repository.dart, pubspec.yaml, pubspec.lock |
| 3 | ARB strings + failing controller test stubs ATT-01–08 | 66e5fec | app_en.arb, app_ar.arb, item_form_controller_test.dart |

## Verification Results

- `dart run build_runner build --delete-conflicting-outputs` — completed, 453 outputs written
- `flutter analyze --no-fatal-infos` — no new errors introduced (pre-existing FlutterSecureStorage test errors unrelated to this plan)
- `flutter test test/features/items/item_form_controller_test.dart` — 4 pass, 8 skipped (ATT-01–08 RED gate)
- `flutter test test/features/items/item_models_test.dart` — 11 pass, 1 pre-existing failure (ConditionEntry camelCase test, pre-dates this plan)
- `flutter test test/features/items/items_repository_test.dart` — 17 pass
- All verification greps pass (OcrReceiptResult, draftId, ocrReceipt, file_picker, itemFormAddAttachment in en+ar)

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] ItemAttachment requires `path` field in test stubs**
- **Found during:** Task 3
- **Issue:** Test stubs constructed `ItemAttachment(...)` without required `path` field — Dart compile error
- **Fix:** Added `path: '/files/...'` to all `ItemAttachment` constructor calls in stubs
- **Files modified:** test/features/items/item_form_controller_test.dart

**2. [Rule 1 - Bug] Dart compile errors from static-typed test stubs with non-existent methods**
- **Found during:** Task 3
- **Issue:** Test stubs calling `controller.addQueuedMedia()`, `controller.queuedMediaByCategory`, etc. — these don't exist yet; Dart compile fails even with `skip:` annotations
- **Fix:** Declared controller variable as `dynamic c = ItemFormController(...)` so all method calls are dynamically dispatched; added `// ignore_for_file: avoid_dynamic_calls` at file top
- **Files modified:** test/features/items/item_form_controller_test.dart

## TDD Gate Compliance

RED phase: All 8 stubs are skipped (ATT-01 through ATT-08). The skips encode that the controller methods don't exist yet.

GREEN phase: Plan 02 implements the controller methods — removing `skip:` from each test must make them pass.

## Known Stubs

None — this plan adds foundational data models and stubs, not UI rendering.

## Threat Flags

None — no new network endpoints, auth paths, or trust boundary changes introduced beyond the planned `ocrReceipt()` method (already captured in the plan's threat model as T-14-01).

## Self-Check: PASSED
