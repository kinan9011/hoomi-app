---
phase: 31-cross-cutting-real-time-updates-global-search-polish
plan: 05
subsystem: shell-integration
tags: [adaptive-shell, search, keyboard-shortcuts, websocket-banner, integration]
dependency_graph:
  requires: [31-02, 31-03, 31-04]
  provides: [shell-search-icon, desktop-keyboard-shortcuts, ws-reconnection-banner]
  affects: [adaptive_shell.dart]
tech_stack:
  added: []
  patterns: [Shortcuts+Actions, ValueListenableBuilder, AnimatedSize, Intent classes]
key_files:
  created:
    - test/core/routing/adaptive_shell_shortcuts_test.dart
  modified:
    - lib/core/routing/adaptive_shell.dart
decisions:
  - "Used Flexible wrap for disconnected banner text to prevent overflow on narrow screens"
  - "Fake WS service initializes as connected to avoid banner interference in tests"
metrics:
  duration: "~12 min"
  completed: "2026-05-17"
---

# Phase 31 Plan 05: AdaptiveShell Integration Summary

Search icon + desktop keyboard shortcuts + WS reconnection banner integrated into AdaptiveShell across all 3 breakpoint layouts.

## What Was Done

### Task 1: AdaptiveShell modifications (cbfd1a3)
- Added search IconButton before NotificationBell in compact, medium, and expanded layouts
- Wrapped shell output with Shortcuts+Actions for Ctrl+N (quick create), Ctrl+F (search), Ctrl+/ (shortcuts help) on desktop
- macOS uses Cmd (LogicalKeyboardKey.meta) instead of Ctrl
- Added WsReconnectionBanner with AnimatedSize above navigation shell body in all layouts
- Banner shows reconnecting state (cloud_off + "Reconnecting..."), disconnected+retry state, collapses when connected
- ref.watch(wsEventListenerProvider) called in build to keep WS event dispatch alive
- Defined 3 private Intent classes: _QuickCreateIntent, _OpenSearchIntent, _ShowShortcutsIntent
- Desktop sidebar updated: search button + notification bell in a Row

### Task 2: Widget tests (227b9c1)
- KB-01: search icon rendered in compact (390px), medium (700px), and expanded (1200px) layouts
- KB-03: tooltip includes "Ctrl+F" hint when platform is Linux desktop
- 4 tests, all passing

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Fixed text overflow in WsReconnectionBanner disconnected state**
- **Found during:** Task 2 (tests revealed RenderFlex overflow)
- **Issue:** Disconnected banner Row with long text + retry button overflowed on narrow screens
- **Fix:** Wrapped Text widget in Flexible with TextOverflow.ellipsis
- **Files modified:** lib/core/routing/adaptive_shell.dart
- **Commit:** 227b9c1

## Known Stubs

None - all integrations wire to real providers and widgets from Plans 02, 03, and 04.

## Commits

| Task | Commit | Message |
|------|--------|---------|
| 1 | cbfd1a3 | feat(31-05): integrate search icon, keyboard shortcuts, WS banner into AdaptiveShell |
| 2 | 227b9c1 | test(31-05): add keyboard shortcuts widget tests for AdaptiveShell |
