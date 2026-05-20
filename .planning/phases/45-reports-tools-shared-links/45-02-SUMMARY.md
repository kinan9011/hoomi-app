---
phase: 45-reports-tools-shared-links
plan: 02
subsystem: settings/tools
tags: [tools, utility, settings]
depends_on: []
provides: [ensure-import-refs-tile]
affects: [lib/features/settings/ui/tools_screen.dart]
tech_stack:
  added: []
  patterns: [ListTile utility tile pattern]
key_files:
  modified:
    - lib/features/settings/ui/tools_screen.dart
decisions:
  - "Used state.isSubmitting guard and trailing CircularProgressIndicator consistent with adjacent tiles"
metrics:
  duration: "~5 minutes"
  completed: "2026-05-20"
  tasks_completed: 1
  tasks_total: 1
  files_modified: 1
requirements: [RPT-04]
---

# Phase 45 Plan 02: Add ensure-import-refs Utility Tile Summary

**One-liner:** Added `ensure-import-refs` ListTile to ToolsScreen Utilities section with Icons.numbers_outlined icon, guarded by `state.isSubmitting`.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add ensure-import-refs ListTile to ToolsScreen | f37dd53 | lib/features/settings/ui/tools_screen.dart |

## What Was Built

Inserted a new `ListTile` into the Utilities section of `ToolsScreen` (after the `zero-datetimes` tile), closing the RPT-04 gap:

```dart
ListTile(
  leading: const Icon(Icons.numbers_outlined),
  title: const Text('Ensure Import References'),
  subtitle: const Text('Backfill missing import source IDs'),
  trailing: state.isSubmitting ? const CircularProgressIndicator() : null,
  onTap: state.isSubmitting
      ? null
      : () => _onRunUtility(context, ref, 'ensure-import-refs'),
),
```

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Fixed semicolon typo on Divider widget**
- **Found during:** Task 1 verification (dart analyze)
- **Issue:** Edit accidentally introduced `const Divider();` (semicolon) instead of `const Divider(),` (comma) in the ListView children array
- **Fix:** Changed semicolon to comma
- **Files modified:** lib/features/settings/ui/tools_screen.dart
- **Commit:** f37dd53 (same commit, fixed before committing)

## Verification

- `dart analyze lib/features/settings/ui/tools_screen.dart` → 0 errors
- `grep -c "ensure-import-refs" tools_screen.dart` → 1
- `grep -c "numbers_outlined" tools_screen.dart` → 1

## Self-Check: PASSED

- File exists: lib/features/settings/ui/tools_screen.dart — FOUND
- Commit f37dd53 — FOUND
