---
phase: 27-admin-panel-subscriptions-collections-branding
plan: "07"
subsystem: admin-ui
tags: [flutter, riverpod, admin, collections, branding, ui]
dependency_graph:
  requires: ["27-04", "27-05"]
  provides: [AdminCollectionsScreen, CollectionListTile, AdminBrandingScreen]
  affects: [admin-shell-routing]
tech_stack:
  added: [file_picker]
  patterns: [ConsumerWidget, ConsumerStatefulWidget, AsyncValue.when, RefreshIndicator, AlertDialog confirm, ref.listen controller populate]
key_files:
  created:
    - lib/features/admin/ui/widgets/collection_list_tile.dart
    - lib/features/admin/ui/admin_collections_screen.dart
    - lib/features/admin/ui/admin_branding_screen.dart
  modified: []
decisions:
  - "Omitted AppBar from both screens: existing admin screens (admin_users_screen, admin_unblock_screen) use Scaffold(body:) only; AdminShell provides the outer AppBar with adminPanelTitle"
  - "pickLogo uses file_picker in the UI (FilePicker.platform.pickFiles) then passes path to controller.pickLogo(path); controller signature requires String filePath"
  - "Used hoomiColors?.surfaceVariant for logo placeholder background to match design system; falls back to colorScheme.surfaceContainerHighest"
metrics:
  duration: "12 minutes"
  completed: "2026-05-17"
  tasks_completed: 2
  tasks_total: 2
  files_created: 3
  files_modified: 0
---

# Phase 27 Plan 07: AdminCollectionsScreen + AdminBrandingScreen Summary

Collections management UI with per-row delete spinner/confirm dialog, and Branding settings Form with logo upload/delete using file_picker.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | CollectionListTile + AdminCollectionsScreen | 7b08996 | collection_list_tile.dart, admin_collections_screen.dart |
| 2 | AdminBrandingScreen (Form + logo section) | 546e3c8 | admin_branding_screen.dart |

## Verification

- `flutter analyze` on all 3 files: 0 errors, 0 warnings
- `flutter test test/features/admin/ --no-pub`: 28 GREEN, 1 pre-existing failure (REPO27-01 mock type mismatch, unrelated to this plan)

## Deviations from Plan

### Auto-adjusted (not deviations per se)

**1. AppBar omitted from both screens**
- Plan spec mentioned `appBar: AppBar(title: Text(...))` in the Scaffold
- Existing screen pattern: `admin_users_screen.dart` and `admin_unblock_screen.dart` both use `Scaffold(body:)` without AppBar
- AdminShell provides the outer AppBar (`adminPanelTitle`) for all child screens
- Decision: follow established pattern to avoid double AppBar

**2. pickLogo UI implementation**
- Controller `pickLogo(String filePath)` takes a path argument
- Plan spec implied a no-arg `pickLogo()` call; actual UI must pick the file first
- Added `FilePicker.platform.pickFiles(type: FileType.image)` in the screen before calling `controller.pickLogo(path)`
- `file_picker: ^8.0.3` already declared in pubspec.yaml

## Known Stubs

None — all data flows wired to real controllers (collectionsControllerProvider, brandingControllerProvider).

## Threat Flags

None — no new network endpoints or trust boundaries beyond what the plan's threat model covers.

## Self-Check: PASSED

Files exist:
- lib/features/admin/ui/widgets/collection_list_tile.dart: FOUND
- lib/features/admin/ui/admin_collections_screen.dart: FOUND
- lib/features/admin/ui/admin_branding_screen.dart: FOUND

Commits exist:
- 7b08996: FOUND
- 546e3c8: FOUND
