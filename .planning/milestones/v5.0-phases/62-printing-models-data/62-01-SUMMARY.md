---
phase: 62-printing-models-data
plan: 01
subsystem: printing
tags: [freezed, models, api-paths, codegen]
dependency_graph:
  requires: []
  provides: [PrintingApiPaths, printing-freezed-models]
  affects: [62-02-repository, 62-03-controllers]
tech_stack:
  added: []
  patterns: [freezed-models, json-helpers, api-path-constants]
key_files:
  created:
    - lib/core/api/printing_api_paths.dart
    - lib/features/printing/models/printing_models.dart
    - lib/features/printing/models/printing_models.freezed.dart
    - lib/features/printing/models/printing_models.g.dart
  modified: []
decisions:
  - Used double-typed JSON helpers (_doubleFromJson/_nullableDoubleFromJson) instead of num-typed helpers because json_serializable requires exact type match for @JsonKey fromJson return type
metrics:
  duration: 208s
  completed: 2026-05-22T00:48:00Z
---

# Phase 62 Plan 01: Printing API Paths & Freezed Models Summary

API path constants for 22 printing endpoints and 18 Freezed model classes with double-typed JSON helpers and Go zero-value DateTime handling.

## Task Results

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | PrintingApiPaths constants | 90e98e9 | lib/core/api/printing_api_paths.dart |
| 2 | 18 Freezed models + build_runner | f51eb1d | lib/features/printing/models/printing_models.dart, .freezed.dart, .g.dart |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Fixed num->double type mismatch in JSON helpers**
- **Found during:** Task 2
- **Issue:** Plan specified `_numFromJson`/`_nullableNumFromJson` helpers (copied from supplies_models.dart which uses `num` typed fields). Printing models use `double` typed fields. json_serializable rejected `num` return type for `double` fields: "The fromJson function _numFromJson return type num is not compatible with field type double."
- **Fix:** Created `_doubleFromJson`, `_doubleToJson`, `_nullableDoubleFromJson`, `_nullableDoubleToJson` helpers that return `double`/`double?` instead of `num`/`num?`. Same coercion logic (handles string/num from Go), just with `.toDouble()` conversion.
- **Files modified:** lib/features/printing/models/printing_models.dart
- **Commit:** f51eb1d

## Verification Results

- `grep -c "static" lib/core/api/printing_api_paths.dart` = 13 (8 const + 5 methods)
- `grep -c "@freezed" lib/features/printing/models/printing_models.dart` = 18
- `dart run build_runner build` succeeded, generated .freezed.dart (205KB) + .g.dart (19KB)
- `flutter analyze lib/features/printing/ lib/core/api/printing_api_paths.dart` = No issues found

## Key Validations

- PrintJobCreate has NO spoolId field (path param, not body)
- PrintJobUpdate has NO weightUsed field (immutable after creation)
- FilamentUpdate matches FilamentCreate fields (PUT full replacement)
- SpoolOut.filament is FilamentOut? (nullable)
- SpoolOut.locationId is String? (not nested object)
- WeightAdjustment has single field weightUsed (double)
- All DateTime fields use _nullableDateTimeFromJson for Go zero-value handling
- SpoolQuery includes toQueryParameters() method

## Known Stubs

None.
