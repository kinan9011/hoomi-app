---
phase: 23-settings-collection-members-invites
plan: "01"
subsystem: settings
tags: [freezed, repository, tdd, models]
dependency_graph:
  requires: []
  provides: [GroupInfo, GroupMember, GroupInvitation, SettingsRepository-group-methods]
  affects: [wave2-controllers]
tech_stack:
  added: []
  patterns: [freezed-const-factory, defensive-list-parse, guard-wrapper]
key_files:
  created:
    - lib/features/settings/ui/collection_screen.dart
    - test/features/settings/collection_controller_test.dart
    - test/features/settings/members_controller_test.dart
    - test/features/settings/invites_controller_test.dart
    - test/core/routing/settings_collection_route_test.dart
  modified:
    - lib/features/settings/models/settings_models.dart
    - lib/features/settings/models/settings_models.freezed.dart
    - lib/features/settings/models/settings_models.g.dart
    - lib/features/settings/data/settings_repository.dart
decisions:
  - "PUT /api/v1/groups uses put<void> (assumed 204 per RESEARCH.md A3); sends all 3 fields always"
  - "fetchMembers/fetchInvitations use defensive shape check: data is List ? data : data['items']"
  - "CollectionScreen stub created to unblock route test compilation"
metrics:
  duration: ~10min
  completed: 2026-05-16
---

# Phase 23 Plan 01: Freezed Models + Repository Methods + RED Test Stubs Summary

3 freezed models (GroupInfo, GroupMember, GroupInvitation) and 8 repository methods added to unblock Wave 2 controllers; 10 RED test stubs created across 4 files.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add 3 freezed models + 8 repository methods | 93ee345 | settings_models.dart, settings_repository.dart, .freezed.dart, .g.dart |
| 2 | Create 4 RED test stub files | 78f0414 | 4 test files + collection_screen.dart stub |

## Verification

- `dart run build_runner build --delete-conflicting-outputs` — 0 errors, 453 outputs
- `flutter analyze lib/features/settings/ --no-fatal-infos` — 0 errors
- `grep -c "class GroupInfo\|class GroupMember\|class GroupInvitation" settings_models.dart` — 3
- `grep -c "fetchGroup\|updateGroup\|..." settings_repository.dart` — 8
- All 10 test stubs fail at runtime (RED confirmed): "Some tests failed"

## Deviations from Plan

None — plan executed exactly as written.

## Known Stubs

- `lib/features/settings/ui/collection_screen.dart` — minimal `SizedBox()` widget; intentional stub to enable route test compilation. Will be replaced in Wave 3.

## Threat Flags

None — no new network endpoints or trust boundaries beyond those already in the plan's threat model (T-23-01..T-23-04). The `_guard()` wrapper is reused without modification, maintaining existing DioException → typed exception mapping.

## Self-Check: PASSED

- lib/features/settings/models/settings_models.dart: FOUND
- lib/features/settings/data/settings_repository.dart: FOUND
- test/features/settings/collection_controller_test.dart: FOUND
- test/features/settings/members_controller_test.dart: FOUND
- test/features/settings/invites_controller_test.dart: FOUND
- test/core/routing/settings_collection_route_test.dart: FOUND
- lib/features/settings/ui/collection_screen.dart: FOUND
- Commit 93ee345: FOUND
- Commit 78f0414: FOUND
