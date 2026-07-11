---
phase: 40
plan: 04
subsystem: notifications
tags: [ui, restyle, card, notification-tile]
dependency_graph:
  requires: []
  provides: [notification-tile-card-restyle]
  affects: [lib/features/notifications/ui/widgets/notification_tile.dart]
tech_stack:
  added: []
  patterns: [HoomiColors extension, Card elevation-0, type-colored icon container]
key_files:
  modified:
    - lib/features/notifications/ui/widgets/notification_tile.dart
decisions:
  - Used HoomiColors.warning/error/success/info for type colors (no accentSoft/surfaceAlt tokens in current HoomiColors)
  - Used colors.surfaceVariant for Card background (closest to surfaceAlt intent)
  - Used colors.primary for unread left border (colors.accent not available)
metrics:
  duration: 5m
  completed: "2026-05-19"
---

# Phase 40 Plan 04: Notification Tile Card Restyle Summary

NotificationTile restyled with elevation-0 Card, 40dp type-specific circular icon containers, and preserved unread left-border treatment.

## Tasks

| # | Task | Commit | Status |
|---|------|--------|--------|
| 1 | Restyle notification_tile.dart | 7431476 | Done |

## What Changed

- `NotificationTile.build` now resolves `HoomiColors` extension and derives `typeColor` / `typeIcon` per notification type
- `ListTile` wrapped in `Card(color: colors.surfaceVariant, elevation: 0, shape: radiusMd, margin: md/xs)`
- Plain `Icon` leading replaced with 40x40 circle `Container` (typeColor at 15% opacity bg, 20dp icon)
- Type color map: `warning`→`colors.warning`, `error`→`colors.error`, `success`→`colors.success`, `info`/default→`colors.info`
- `tileColor` removed from `ListTile` (Card handles bg)
- Unread tiles: outer `Container` with `Border(left: BorderSide(color: colors.primary, width: 4))` wrapping the Card

## Deviations from Plan

**1. [Rule 2 - Token mapping] `surfaceAlt`, `accentSoft`, `accent` not in HoomiColors**
- Key context specified `colors.surfaceAlt` for Card bg and `colors.accentSoft`/`colors.accent` for info icon
- `HoomiColors` has no such fields; mapped to nearest semantic equivalents:
  - `surfaceAlt` → `colors.surfaceVariant`
  - `colors.accent` (unread border) → `colors.primary`
  - `accentSoft` bg + `accent` icon (info) → `colors.info` (both bg tint and icon)

## Self-Check

- [x] `notification_tile.dart` modified: confirmed
- [x] Commit 7431476 exists: confirmed
