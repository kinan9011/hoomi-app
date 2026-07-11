---
phase: 79
plan: "01"
subsystem: utilities
tags: [models, api-paths, repository, freezed, data-layer]
dependency_graph:
  requires: []
  provides: [utilities-contracts-models, utilities-readings-models, utilities-devices-models, utilities-api-paths-nested, utilities-repository-crud]
  affects: [utilities-repository, utilities-models]
tech_stack:
  added: []
  patterns: [freezed-models, guard-pattern-repository, json-value-enum-serialization]
key_files:
  created: []
  modified:
    - lib/features/utilities/models/utilities_models.dart
    - lib/features/utilities/models/utilities_models.freezed.dart
    - lib/features/utilities/models/utilities_models.g.dart
    - lib/core/api/utilities_api_paths.dart
    - lib/features/utilities/data/utilities_repository.dart
decisions:
  - "ReadingMode and BillingCycle use @JsonValue annotations for lowercase JSON serialization"
  - "MeterReadingCreate.recordedAt typed as DateTime? (nullable) to allow _nullableDateTimeFromJson via @JsonKey"
  - "ReadingsPage is a plain (non-@freezed) class — no code generation needed for this wrapper"
metrics:
  duration: "~5 minutes"
  completed: "2026-06-20"
  tasks_completed: 2
  tasks_total: 2
---

# Phase 79 Plan 01: @freezed Models + API Paths + Repository — Summary

**One-liner:** 2 enums + 8 @freezed classes + ReadingsPage + 6 API path methods + 11 repository methods establishing the full data layer for utilities contracts, readings, and devices.

## Tasks Completed

| # | Name | Commit | Key Files |
|---|------|--------|-----------|
| 1 | Add enums + @freezed models | 4e01e7a | utilities_models.dart |
| 2 | Extend ApiPaths + Repository + build_runner | 4e01e7a | utilities_api_paths.dart, utilities_repository.dart, .freezed.dart, .g.dart |

## What Was Built

### utilities_models.dart
- `enum BillingCycle` — monthly, quarterly, annual, custom; each value annotated `@JsonValue('...')` for exact backend casing
- `enum ReadingMode` — cumulative, delta; same `@JsonValue` treatment
- `MeterContractCreate` — POST body for contract creation (allowanceAmount, allowanceUnit, costTierRules, standingCharge, prepaymentAmount, billingCycle, startDate, endDate)
- `MeterContractUpdate` — PATCH body; all fields nullable
- `MeterContractOut` — full contract response with id, meterId, all contract fields + createdAt/updatedAt
- `MeterReadingCreate` — POST body (value, mode, recordedAt, notes)
- `MeterReadingOut` — reading response with id, meterId, all reading fields + createdAt
- `MeterDeviceCreate` — POST body (name, powerWatts, notes)
- `MeterDeviceUpdate` — PATCH body; all nullable
- `MeterDeviceOut` — device response with id, meterId, all device fields + createdAt/updatedAt
- `ReadingsPage` — plain class wrapping `List<MeterReadingOut>` + `int total` for paginated API responses

### utilities_api_paths.dart
Added 6 static path methods under existing `UtilitiesApiPaths`:
- `contracts(meterId)`, `contract(meterId, contractId)`
- `readings(meterId)`, `reading(meterId, readingId)`
- `devices(meterId)`, `device(meterId, deviceId)`

### utilities_repository.dart
Added 11 methods, all using the `_guard(...)` pattern:
- Contracts: `fetchContracts`, `fetchContract`, `createContract`, `updateContract`, `deleteContract`
- Readings: `fetchReadings` (paginated, returns ReadingsPage), `createReading`, `deleteReading`
- Devices: `fetchDevices`, `createDevice`, `updateDevice`, `deleteDevice`

`fetchReadings` passes `page`, `limit`, `orderBy=recordedAt`, `order=desc` as query parameters and decodes the `{items, total}` envelope pattern.

## Deviations from Plan

None — plan executed exactly as written.

## Known Stubs

None — this is a pure data layer plan with no UI. All repository methods call real API endpoints; no hardcoded/placeholder data.

## Threat Surface Scan

No new network endpoints, auth paths, file access patterns, or schema changes beyond what the plan's threat model covers. All 11 new repository methods go through the existing `_guard` → `ApiErrorMapper.map` chain (T-79-01 mitigated). `costTierRules` stored as opaque String (T-79-02 accepted).

## Self-Check: PASSED

- `lib/features/utilities/models/utilities_models.dart` — exists, contains both enums + all 8 @freezed classes + ReadingsPage
- `lib/core/api/utilities_api_paths.dart` — exists, contains 6 new static path methods
- `lib/features/utilities/data/utilities_repository.dart` — exists, contains all 11 new methods
- `lib/features/utilities/models/utilities_models.freezed.dart` — generated file exists
- `lib/features/utilities/models/utilities_models.g.dart` — generated file exists
- Commit `4e01e7a` verified in git log
- `flutter analyze` on all touched files: No issues found
