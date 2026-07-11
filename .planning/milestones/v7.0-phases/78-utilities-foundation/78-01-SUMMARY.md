---
phase: 78-utilities-foundation
plan: "01"
subsystem: utilities
tags: [freezed, riverpod, repository, api-paths, data-layer]
dependency_graph:
  requires: []
  provides:
    - lib/features/utilities/models/utilities_models.dart
    - lib/core/api/utilities_api_paths.dart
    - lib/features/utilities/data/utilities_repository.dart
  affects: []
tech_stack:
  added: []
  patterns:
    - freezed immutable models with nullable DateTime/double serialization helpers
    - repository _guard pattern (DioException → ApiErrorMapper, cancel rethrows)
    - Provider<Repository> using ref.watch(dioProvider)
key_files:
  created:
    - lib/features/utilities/models/utilities_models.dart
    - lib/core/api/utilities_api_paths.dart
    - lib/features/utilities/data/utilities_repository.dart
  modified: []
decisions:
  - MeterUpdate fields are all nullable (no @Default) to support partial PATCH semantics
  - Serialization helpers copied verbatim from printing_models.dart for consistency
  - No @JsonSerializable(explicitToJson: true) needed — no nested freezed classes in meter models
metrics:
  duration: 72s
  completed: "2026-06-20T15:10:16Z"
  tasks_completed: 2
  files_created: 3
---

# Phase 78 Plan 01: Utilities Foundation — Data Layer Summary

Freezed models + API path constants + repository for the Utilities meters module, mirroring the printing module patterns exactly.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Utilities @freezed models + MeterType enum | 701667c | lib/features/utilities/models/utilities_models.dart |
| 2 | UtilitiesApiPaths + UtilitiesRepository | b7c0860 | lib/core/api/utilities_api_paths.dart, lib/features/utilities/data/utilities_repository.dart |

## What Was Built

**MeterType enum** — 5 variants: `electricity`, `gas`, `water`, `heating`, `other`.

**3 freezed classes:**
- `MeterCreate` — required name/type/unit, defaults for icon ('bolt') and notes ('')
- `MeterUpdate` — all fields nullable for partial update semantics
- `MeterOut` — full server response including id, createdAt, updatedAt, name, type, unit, icon, notes

**UtilitiesApiPaths** — `meters` constant + `meter(id)` path helper.

**UtilitiesRepository** — 5 CRUD methods all wrapped in `_guard`:
- `fetchMeters` → `List<MeterOut>`
- `fetchMeter(id)` → `MeterOut`
- `createMeter(request)` → `MeterOut`
- `updateMeter(id, request)` → `MeterOut`
- `deleteMeter(id)` → `void`

## Deviations from Plan

None — plan executed exactly as written.

## Known Stubs

None — this is a data layer only; no UI or controller wired yet.

## Threat Flags

None — no new network endpoints beyond what the plan specifies. All Dio calls pass through existing auth interceptor. `printError` logs exception type + message only (no PII, no tokens per T-78-02 disposition).

## Self-Check: PASSED

- lib/features/utilities/models/utilities_models.dart — FOUND (701667c)
- lib/core/api/utilities_api_paths.dart — FOUND (b7c0860)
- lib/features/utilities/data/utilities_repository.dart — FOUND (b7c0860)
- dart format: 0 changes required
- flutter analyze errors: all from missing generated files (expected until Plan 05)
