---
phase: 46-settings-account
plan: "03"
subsystem: settings/ui-notifiers
tags: [notifiers, dialog, dropdown, shoutrrr, icon-inference]
dependency_graph:
  requires:
    - NotifierType enum (46-01)
    - GroupNotifier model (46-01)
    - notifiers_controller (46-02)
  provides:
    - 5-type notifier creation/edit dialog
    - _inferType URL prefix helper
    - _iconForUrl / _labelForUrl URL prefix helpers
  affects:
    - lib/features/settings/ui/notifiers_screen.dart
    - lib/features/settings/ui/widgets/notifier_list_tile.dart
tech_stack:
  added: []
  patterns:
    - DropdownButtonFormField<NotifierType> for enum-driven form field selection
    - Dart switch expression for URL building and isEmpty validation per type
    - URL prefix string matching for type inference and icon/label lookup
key_files:
  created: []
  modified:
    - lib/features/settings/ui/notifiers_screen.dart
    - lib/features/settings/ui/widgets/notifier_list_tile.dart
decisions:
  - "Used initialValue instead of deprecated value on DropdownButtonFormField (auto-fixed deprecation warning)"
  - "Placed _inferType and _TypeLabel as file-level private helpers (outside class) to match Flutter convention"
  - "Used Uri.tryParse for discord/gotify URL seeding on edit — same pattern already used for telegram"
metrics:
  duration: "~15 minutes"
  completed: "2026-05-20"
  tasks_completed: 2
  tasks_total: 2
  files_modified: 2
---

# Phase 46 Plan 03: Notifier Dialog 5-Type Expansion Summary

5-type shoutrrr notifier dialog with DropdownButtonFormField replacing SegmentedButton, per-type fields, URL building, and icon/label inference in NotifierListTile.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Expand _showNotifierDialog — type selector + per-type fields | 9f15a0d | notifiers_screen.dart |
| 2 | Update NotifierListTile icon inference | 9f15a0d | notifier_list_tile.dart |

## What Was Built

**notifiers_screen.dart:**
- Replaced `SegmentedButton<bool>` / `isTelegram` bool with `DropdownButtonFormField<NotifierType>` offering 5 types: Generic, Discord, Slack, Telegram, Gotify
- Added `channelCtrl` (Discord channel ID) and `hostCtrl` (Gotify host) TextEditingControllers with addListener wiring and dispose
- Per-type field rendering: Generic/Slack show URL field; Discord shows token+channel; Telegram shows token+chatId; Gotify shows host+token
- `buildUrl()` uses Dart switch expression to produce correct shoutrrr scheme per type
- `isEmpty()` uses Dart switch expression per type — nameCtrl always required
- `_inferType(String url)` file-level helper infers NotifierType from URL prefix
- On edit: seeds controllers from existing URL by type (discord/gotify parsed via Uri.tryParse)
- `_TypeLabel` private StatelessWidget renders icon+text row in dropdown items

**notifier_list_tile.dart:**
- `_iconForUrl(String url)` returns correct IconData per scheme prefix (telegram/discord/slack/gotify/generic)
- `_labelForUrl(String url)` returns display string (type name for known prefixes; truncated URL for generic)
- Replaced hardcoded `isTelegram` ternary with calls to these helpers

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Deprecated `value` parameter on DropdownButtonFormField**
- **Found during:** Task 1, flutter analyze
- **Issue:** `value:` is deprecated since Flutter v3.33.0-1.0.pre; should use `initialValue:`
- **Fix:** Changed `value: selectedType` to `initialValue: selectedType`
- **Files modified:** lib/features/settings/ui/notifiers_screen.dart
- **Commit:** 9f15a0d

## Known Stubs

None — all 5 types are fully wired with URL building and field validation.

## Threat Flags

None — no new network endpoints or auth paths introduced. URL construction uses user-supplied credentials (T-46-04/T-46-05 accepted per threat model).

## Self-Check: PASSED

- lib/features/settings/ui/notifiers_screen.dart: FOUND
- lib/features/settings/ui/widgets/notifier_list_tile.dart: FOUND
- Commit 9f15a0d: FOUND
- `flutter analyze` both files: 0 issues
