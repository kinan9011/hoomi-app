---
phase: 37-dashboard-and-items-restyling
plan: "01"
subsystem: dashboard
tags: [dashboard, ui, bento-grid, stat-cards, section-header]
dependency_graph:
  requires: []
  provides: [SectionHeader, StatCard-v2, GatedStatsSection, DashboardScreen-CustomScrollView]
  affects: [phases 37-02 through 37-05 via SectionHeader]
tech_stack:
  added: []
  patterns: [bento-row-column-layout, density-aware-spacing, locked-overlay, skeleton-loading]
key_files:
  created:
    - lib/core/widgets/section_header.dart
    - lib/features/dashboard/ui/widgets/gated_stats_section.dart
  modified:
    - lib/features/dashboard/ui/widgets/stat_card.dart
    - lib/features/dashboard/ui/widgets/dashboard_stats_grid.dart
    - lib/features/dashboard/ui/widgets/dashboard_header.dart
    - lib/features/dashboard/ui/widgets/maintenance_alerts_section.dart
    - lib/features/dashboard/ui/widgets/recent_items_section.dart
    - lib/features/dashboard/ui/dashboard_screen.dart
decisions:
  - "Used hardcoded 'Home' string for SliverAppBar title — l10n.home key exists in ARB but not generated in app_localizations.dart"
  - "Density accessed via ref.watch(appearanceNotifierProvider).density (HoomiDensity extension) — HoomiDensityTokens ThemeExtension does not exist in this codebase"
  - "isInitialLoading replaced with statsSection.isLoading && !statsSection.hasData — isInitialLoading is on DashboardState not DashboardSection"
  - "Worktree rebased onto master before implementation — worktree branch was at Phase 30, master at Phase 36"
metrics:
  duration: "~25 minutes"
  completed: "2026-05-19"
  tasks_completed: 3
  files_count: 8
---

# Phase 37 Plan 01: Dashboard Restyling Summary

One-liner: Bento 2-column stat grid with 22/w800 values, 7 subscription-locked overlay cards, shared SectionHeader widget, and CustomScrollView SliverAppBar dashboard.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Create SectionHeader widget | 3020004 | lib/core/widgets/section_header.dart |
| 2 | Restyle StatCard | 4b34b10 | lib/features/dashboard/ui/widgets/stat_card.dart |
| 3 | DashboardStatsGrid + GatedStatsSection + DashboardScreen | 1c9e0e4 | 6 files |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Worktree at Phase 30, master at Phase 36**
- **Found during:** Task 1 (first flutter analyze)
- **Issue:** Worktree branch `worktree-agent-aa3ac11ab4fdc1c73` was based on Phase 30 commits; HoomiColors lacked v2 tokens (ink, inkSoft, inkMuted, accent, accentSoft, etc.)
- **Fix:** Rebased worktree branch onto master before applying any changes
- **Commit:** (pre-task rebase, no separate commit)

**2. [Rule 1 - Bug] l10n.home not generated**
- **Found during:** Task 3 analyze
- **Issue:** `home` key exists in `app_en.arb` but not generated in `app_localizations.dart`
- **Fix:** Used hardcoded `'Home'` string for SliverAppBar title
- **Files modified:** lib/features/dashboard/ui/dashboard_screen.dart

**3. [Rule 1 - Bug] DashboardSection.isInitialLoading does not exist**
- **Found during:** Task 3 analyze
- **Issue:** Plan referenced `statsSection.isInitialLoading` but `DashboardSection<T>` only has `isLoading` and `hasData`; `isInitialLoading` is a getter on `DashboardState`
- **Fix:** Replaced with `statsSection.isLoading && !statsSection.hasData`
- **Files modified:** lib/features/dashboard/ui/widgets/dashboard_stats_grid.dart

**4. [Rule 1 - Bug] HoomiDensityTokens ThemeExtension does not exist**
- **Found during:** Task 2 implementation
- **Issue:** Plan interface said `Theme.of(context).extension<HoomiDensityTokens>()!` but density is accessed via `ref.watch(appearanceNotifierProvider).density` returning `HoomiDensity` enum with extension methods
- **Fix:** Used `ConsumerWidget` + `ref.watch(appearanceNotifierProvider).density` in StatCard, DashboardStatsGrid, GatedStatsSection

**5. [Rule 3 - Blocking] Files written to main repo instead of worktree**
- **Found during:** Task 1 verification
- **Issue:** Write tool used absolute paths resolved to main repo root, not worktree root
- **Fix:** Copied all files to correct worktree paths using cp

## Threat Surface Scan

No new network endpoints, auth paths, or schema changes introduced. Locked stat cards receive `value: '—'` — no premium data passes through the widget (T-37-01-01 mitigated as planned).

## Known Stubs

None — all stat cards render real data (4 basic) or explicit '—' placeholder (7 locked). No UI placeholder text that should be dynamic.

## Self-Check: PASSED

- lib/core/widgets/section_header.dart — exists, confirmed
- lib/features/dashboard/ui/widgets/gated_stats_section.dart — exists, confirmed
- Commits 3020004, 4b34b10, 1c9e0e4 — verified in git log
- flutter analyze: No issues found
