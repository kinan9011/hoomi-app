---
phase: 25
plan: "02"
subsystem: settings
tags: [controllers, tdd, riverpod, statenotifier, settings]
key-files:
  created:
    - lib/features/settings/controllers/tools_controller.dart
    - lib/features/settings/controllers/subscription_controller.dart
    - lib/features/settings/controllers/trash_controller.dart
    - test/features/settings/tools_controller_test.dart
    - test/features/settings/subscription_controller_test.dart
    - test/features/settings/trash_controller_test.dart
decisions:
  - "Used mocktail (not mockito) per project convention — all existing controller tests use mocktail"
  - "importBackup takes File parameter per repository signature (not String filePath as suggested in prompt stubs)"
  - "TrashItem.deletedAt is DateTime (not String) — used DateTime.parse in test fixtures"
  - "SubscriptionState and TrashState use AsyncValue fields per PLAN.md spec (not simple list fields)"
  - "ToolsController has no load() call in constructor — action-based screen, no data to fetch on init"
metrics:
  controllers_created: 3
  tests_passing: 6
  analyze_errors: 0
  duration_minutes: ~5
  completed_date: "2026-05-16"
---

# Phase 25 Plan 02: Controllers (TDD) Summary

Three StateNotifier controllers (ToolsController, SubscriptionController, TrashController) implemented via RED-GREEN TDD cycle using mocktail mocks and ProviderContainer overrides.

## Commits

| Task | Commit | Description |
|------|--------|-------------|
| T1 RED | 14f5ef4 | test(25-02): RED — ToolsController, SubscriptionController, TrashController test stubs |
| T2 GREEN | 55f8f78 | feat(25-02): implement ToolsController, SubscriptionController, TrashController — tests GREEN |

## TDD Gate Compliance

- RED gate commit: `14f5ef4` — 3 test files, compile failures confirmed (missing controller imports)
- GREEN gate commit: `55f8f78` — 6 tests PASS, `flutter analyze` 0 errors

## Deviations from Plan

### Deviation 1 — Test pattern: mocktail not mockito (Rule 2 — convention)

The prompt provided mockito-style test stubs with `@GenerateMocks` and build_runner. The PLAN.md and all existing controller tests use `mocktail` (class-based mocks, no codegen). Used mocktail throughout for consistency.

### Deviation 2 — importBackup signature

The prompt stubs passed `String filePath` to `importBackup`. The actual `SettingsRepository.importBackup` takes `File file` (dart:io). Tests and controller use the correct `File` type.

### Deviation 3 — TrashItem.deletedAt type

The prompt stubs used `deletedAt: '2026-01-01T00:00:00Z'` (String). The actual `TrashItem` model has `DateTime deletedAt`. Test fixtures use `DateTime.parse(...)`.

## Self-Check

PASSED — 6 tests GREEN, flutter analyze 0 errors, all 6 controller files exist.
