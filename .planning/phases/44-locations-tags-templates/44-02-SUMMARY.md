---
phase: 44-locations-tags-templates
plan: "02"
subsystem: tags
tags: [tags, tag-detail, hoomi-colors, token-migration, delete, edit]
dependency_graph:
  requires: []
  provides: [tag-detail-delete-action, tag-detail-edit-action, tag-detail-description]
  affects: [lib/features/tags]
tech_stack:
  added: []
  patterns: [HoomiColors token migration, StateNotifier controller pattern]
key_files:
  created: []
  modified:
    - lib/features/tags/data/tag_detail_controller.dart
    - lib/features/tags/ui/tag_detail_screen.dart
decisions:
  - deleteTag uses Navigator.maybePop() for safe back-navigation after deletion
  - reload() resets state to TagDetailState.initial before re-fetching (clean slate)
  - _parseTagColor updated to accept HoomiColors instead of ThemeData; fallback uses colors.accentSoft (was colorScheme.primaryContainer)
metrics:
  duration: "~8 minutes"
  completed: "2026-05-20"
  tasks_completed: 2
  tasks_total: 2
---

# Phase 44 Plan 02: Tag Detail Actions and Token Migration Summary

TagDetailScreen completed to web spec — edit/delete AppBar actions, conditional description display, full HoomiColors token migration, and deleteTag/reload wired on the controller.

## Tasks Completed

| # | Name | Commit | Files |
|---|------|--------|-------|
| 1 | Add deleteTag and reload to TagDetailController | 0d9a232 | lib/features/tags/data/tag_detail_controller.dart |
| 2 | Update TagDetailScreen — description, edit/delete actions, token migration | 3dddceb | lib/features/tags/ui/tag_detail_screen.dart |

## What Was Built

**TagDetailController** (`tag_detail_controller.dart`):
- `deleteTag(BuildContext context)`: calls `_tagsRepo.deleteTag(state.tagId)`, then `Navigator.of(context).maybePop()` on success; sets failure state on error
- `reload()`: resets state to `TagDetailState.initial(tagId)` then calls `load()`
- Added `flutter/material.dart` import for BuildContext

**TagDetailScreen** (`tag_detail_screen.dart`):
- Edit IconButton (`Icons.edit_outlined`) in AppBar actions — opens `showModalBottomSheet` with `TagInlineEditor(initialTag: state.tag, onDone: controller.reload)`
- Delete IconButton (`Icons.delete_outline`) in AppBar actions — opens `TagDeleteDialog.show(...)` with `onConfirm: () => controller.deleteTag(context)`
- Conditional description: `if (state.tag?.description?.isNotEmpty == true)` block renders description Text below tag name
- Full token migration: all `colorScheme.*` refs replaced with `HoomiColors` tokens
- Scaffold `backgroundColor: colors.bg` added to all three Scaffold instances
- `_parseTagColor` helper updated to accept `HoomiColors` instead of `ThemeData`

## Token Migration Applied

| Old | New |
|-----|-----|
| `theme.colorScheme.surface` | `colors.surface` |
| `theme.colorScheme.surfaceContainerLow` | `colors.surfaceAlt` |
| `theme.colorScheme.surfaceContainerHighest` | `colors.surfaceAlt` |
| `theme.colorScheme.onSurface` | `colors.ink` |
| `theme.colorScheme.onSurfaceVariant` | `colors.inkSoft` |
| `theme.colorScheme.primary` | `colors.accent` |
| `theme.colorScheme.primaryContainer` | `colors.accentSoft` |

## Deviations from Plan

None — plan executed exactly as written. Minor adaptation: `_parseTagColor` signature changed from `(String, ThemeData)` to `(String, HoomiColors)` to avoid re-extracting `theme` in a private method that only needed the fallback color — cleaner and consistent with the token migration.

## Verification

- `dart analyze lib/features/tags/data/tag_detail_controller.dart` → No issues found
- `dart analyze lib/features/tags/ui/tag_detail_screen.dart` → No issues found
- `grep -c "Icons.edit_outlined" tag_detail_screen.dart` → 1
- `grep -c "colorScheme" tag_detail_screen.dart` → 0
- `grep -c "deleteTag" tag_detail_controller.dart` → 2

## Known Stubs

None.

## Threat Flags

None — no new network endpoints, auth paths, or schema changes introduced.

## Self-Check: PASSED

- lib/features/tags/data/tag_detail_controller.dart — FOUND
- lib/features/tags/ui/tag_detail_screen.dart — FOUND
- Commit 0d9a232 — FOUND
- Commit 3dddceb — FOUND
