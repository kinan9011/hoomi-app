---
phase: 24
plan: 07
subsystem: settings-ui
tags: [flutter, riverpod, ui, shares, settings]
dependency_graph:
  requires: [24-04]
  provides: [SharesScreen, ShareListTile]
  affects: [lib/features/settings/ui/]
tech_stack:
  added: []
  patterns: [ConsumerWidget, StateNotifierProvider, AsyncValue.when, RefreshIndicator]
key_files:
  created:
    - lib/features/settings/ui/widgets/share_list_tile.dart
    - lib/features/settings/ui/shares_screen.dart
  modified: []
decisions:
  - FAB creates share directly (no dialog) per CONTEXT.md Shared Links Design decision
  - String literal TODOs for all l10n keys — Plan 08 replaces them with ARB keys
  - l10n import omitted from ShareListTile (unused until Plan 08 wires real keys)
  - _buildExpiryText receives BuildContext context param (same fix as Phase 23)
metrics:
  duration: "~8 minutes"
  completed: "2026-05-16"
  tasks_completed: 2
  tasks_total: 2
  files_created: 2
  files_modified: 0
---

# Phase 24 Plan 07: Shares UI — SharesScreen and ShareListTile Summary

SharesScreen + ShareListTile widgets: token preview (first 8 chars UUID), copy-to-clipboard building baseUrl/share/shareToken, direct revoke with optimistic remove and spinner, no confirm dialog.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Build ShareListTile widget | 765e93c | lib/features/settings/ui/widgets/share_list_tile.dart |
| 2 | Build SharesScreen | fd53611 | lib/features/settings/ui/shares_screen.dart |

## Verification Results

- `flutter analyze lib/features/settings/ui/ --no-pub` → No issues found
- `grep -c "shareToken.substring(0, 8)"` → 1 (token preview confirmed)
- `grep -c "baseUrl"` → 2 (assignment + interpolation — correct)
- `grep -c "revokeShare"` → 1 (direct revoke confirmed)

## Implementation Notes

**ShareListTile:**
- Leading: `Icons.link_outlined`
- Title: `share.shareToken.substring(0, 8) + '...'`
- Subtitle: created date + optional expiry text (days remaining or "Expired")
- Trailing: copy button + revoke button (spinner when `deletingId == share.id`)
- Copy link: `$baseUrl/share/${share.shareToken}` via `ref.read(dioProvider).options.baseUrl`
- Revoke: calls `notifier.revokeShare(share.id)` directly (no confirm dialog)

**SharesScreen:**
- FAB calls `_createShare()` → `notifier.createShare()` directly (no dialog)
- `RefreshIndicator` wraps `state.shares.when(...)` for pull-to-refresh
- `AuthErrorBanner` for `sectionError` display
- Empty state: `Icons.link_off_outlined` + string literal text (TODO l10n Plan 08)

## Deviations from Plan

**1. [Rule 2 - Missing Import Cleanup] Removed unused l10n import from ShareListTile**
- Found during: Task 1 verification (flutter analyze reported unused_import warning)
- Issue: Plan specified `app_localizations.dart` import but all text uses string literals (TODO placeholders per plan spec)
- Fix: Removed the unused import to achieve 0 analyze errors/warnings
- Files modified: lib/features/settings/ui/widgets/share_list_tile.dart

## Known Stubs

| File | Stub | Reason |
|------|------|--------|
| share_list_tile.dart | `'Link copied to clipboard'` | TODO: l10n.shareLinkCopied — Plan 08 |
| share_list_tile.dart | `'Expires in $days day(s)'` | TODO: l10n.shareExpiresIn — Plan 08 |
| share_list_tile.dart | `'Expired'` | TODO: l10n.shareExpired — Plan 08 |
| shares_screen.dart | `'Share Links'` | TODO: l10n.sharesTitle — Plan 08 |
| shares_screen.dart | `'No share links yet.'` | TODO: l10n.sharesEmpty — Plan 08 |

All stubs are intentional per plan spec ("use string literals with TODO — Plan 08 replaces them"). The screen's goal (create/list/copy/revoke share links) is fully achieved.

## Threat Surface Scan

| Flag | File | Description |
|------|------|-------------|
| threat_flag: info_disclosure | share_list_tile.dart | T-24-12 mitigated: full shareToken only in clipboard, UI shows 8-char preview |

## Self-Check: PASSED

- lib/features/settings/ui/widgets/share_list_tile.dart: FOUND
- lib/features/settings/ui/shares_screen.dart: FOUND
- Commit 765e93c: FOUND
- Commit fd53611: FOUND
