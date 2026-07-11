---
phase: 33-design-system-v2
plan: "04"
subsystem: core/widgets
tags: [design-system, hoomi-card, consumer-widget, riverpod, v2-tokens]
dependency_graph:
  requires:
    - 33-02 (HoomiColors v2 with surfaceAlt/surface/hairline/hairlineSoft)
    - 33-03 (AppearanceNotifier + appearanceNotifierProvider + HoomiDensity.cardPad)
  provides:
    - HoomiCard v2 ConsumerWidget reading density.cardPad from appearanceNotifierProvider
    - HoomiCardStyle moved to hoomi_spacing.dart (circular dep resolution)
  affects:
    - All HoomiCard call sites (no API changes — transparent ConsumerWidget upgrade)
tech_stack:
  added: []
  patterns:
    - ConsumerWidget for ref.watch() access to AppearanceNotifier
    - Theme.of(context).extension<HoomiColors>()! for v2 color tokens
    - HoomiShadows.md(brightness) for mode-aware elevation shadow
    - export shim in hoomi_card.dart re-exports HoomiCardStyle for backward compat
key_files:
  created: []
  modified:
    - lib/core/widgets/hoomi_card.dart
    - lib/core/theme/hoomi_spacing.dart
    - lib/features/settings/data/appearance_notifier.dart
decisions:
  - "HoomiCardStyle moved to hoomi_spacing.dart — circular import resolution (hoomi_card.dart cannot import appearance_notifier.dart if appearance_notifier.dart imports hoomi_card.dart)"
  - "hoomi_card.dart re-exports HoomiCardStyle via export shim — all call sites continue to use HoomiCardStyle without import changes"
  - "const constructor kept on ConsumerWidget — valid and unchanged"
metrics:
  duration: "~5 minutes"
  completed: "2026-05-18"
  tasks_completed: 1
  files_modified: 3
---

# Phase 33 Plan 04: HoomiCard v2 ConsumerWidget Summary

HoomiCard migrated from StatelessWidget to ConsumerWidget; reads density.cardPad from appearanceNotifierProvider; all color references updated to v2 tokens (surfaceAlt, surface, hairline, hairlineSoft); HoomiShadows.md(brightness) used for elevated shadow.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Migrate HoomiCard to ConsumerWidget with v2 token names and density padding | a744df3 | lib/core/widgets/hoomi_card.dart, lib/core/theme/hoomi_spacing.dart, lib/features/settings/data/appearance_notifier.dart |

## What Was Built

### Task 1 — HoomiCard v2 ConsumerWidget

`HoomiCard` class changes:
- `extends StatelessWidget` → `extends ConsumerWidget`
- `build(BuildContext context)` → `build(BuildContext context, WidgetRef ref)`
- Added inside `build()`:
  - `final colors = Theme.of(context).extension<HoomiColors>()!`
  - `final brightness = Theme.of(context).brightness`
  - `final appearance = ref.watch(appearanceNotifierProvider)`
  - `final defaultPadding = EdgeInsets.all(appearance.density.cardPad)`
- BoxDecoration switch updated:
  - flat: `colors.surfaceAlt`, no border, no shadow
  - outlined: `colors.surface`, `Border.all(color: colors.hairline, width: 1)`
  - elevated: `colors.surface`, `Border.all(color: colors.hairlineSoft, width: 1)`, `HoomiShadows.md(brightness)`
- Padding: `padding ?? defaultPadding` (was `padding ?? const EdgeInsets.all(HoomiSpacing.md)`)

`HoomiCardStyle` enum moved to `hoomi_spacing.dart` (alongside `HoomiDensity`):
- `hoomi_card.dart` re-exports it via `export '../theme/hoomi_spacing.dart' show HoomiCardStyle`
- All existing call sites continue to import `HoomiCardStyle` from `hoomi_card.dart` without changes

`appearance_notifier.dart` updated:
- Removed `import '../../../core/widgets/hoomi_card.dart'` (was there for `HoomiCardStyle`)
- Now uses `HoomiCardStyle` from `hoomi_spacing.dart` (already imported)

## Success Criteria Verification

| Criterion | Status |
|-----------|--------|
| HoomiCard extends ConsumerWidget | PASS |
| build() takes (BuildContext context, WidgetRef ref) | PASS |
| ref.watch(appearanceNotifierProvider) used for density.cardPad | PASS |
| v2 token: colors.surfaceAlt (flat bg) | PASS |
| v2 token: colors.surface (outlined/elevated bg) | PASS |
| v2 token: colors.hairline (outlined border) | PASS |
| v2 token: colors.hairlineSoft (elevated border) | PASS |
| HoomiShadows.md(brightness) for elevated shadow | PASS |
| Old v1 token references absent (surfaceContainerLow, outlineVariant) | PASS |
| flutter analyze lib/core/widgets/hoomi_card.dart: 0 errors | PASS |
| grep count (ConsumerWidget\|appearanceNotifierProvider\|surfaceAlt\|HoomiShadows.md(brightness) = 4 | PASS |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Moved HoomiCardStyle to hoomi_spacing.dart to resolve circular import**
- **Found during:** Task 1 implementation
- **Issue:** `appearance_notifier.dart` imports `hoomi_card.dart` to get `HoomiCardStyle`. If `hoomi_card.dart` then imports `appearance_notifier.dart`, Dart reports a circular import error and compilation fails.
- **Fix:** Moved `HoomiCardStyle` enum from `hoomi_card.dart` to `hoomi_spacing.dart` (alongside `HoomiDensity`). Added `export '../theme/hoomi_spacing.dart' show HoomiCardStyle` to `hoomi_card.dart` so all call sites continue to work unchanged. Removed `import hoomi_card.dart` from `appearance_notifier.dart`.
- **Files modified:** `lib/core/theme/hoomi_spacing.dart`, `lib/core/widgets/hoomi_card.dart`, `lib/features/settings/data/appearance_notifier.dart`
- **Commit:** a744df3

**2. [Rule 3 - Blocking] Merged master before execution to bring in wave 1-3 changes**
- **Found during:** Pre-execution setup
- **Issue:** Worktree branched before Plans 33-01/33-02/33-03 were merged to master. `appearance_notifier.dart` and `HoomiColors` were missing.
- **Fix:** `git merge master` (fast-forward)

## Pre-existing Issues (Out of Scope)

`lib/core/theme/app_theme.dart` has 2 errors referencing `HoomiTypography.light` and `HoomiTypography.dark` (removed in Plan 33-03). These are pre-existing from Plan 33-03 scope and are not caused by Plan 33-04 changes. Plan 33-05 is responsible for updating `app_theme.dart`.

## Known Stubs

None — HoomiCard v2 is fully implemented with live token lookups.

## Threat Flags

None — no new network endpoints, auth paths, or trust boundary changes. Token lookup uses `!` operator (T-33-05 accepted).

## Self-Check: PASSED

- lib/core/widgets/hoomi_card.dart — FOUND, contains ConsumerWidget
- lib/core/theme/hoomi_spacing.dart — FOUND, contains HoomiCardStyle
- lib/features/settings/data/appearance_notifier.dart — FOUND, no hoomi_card.dart import
- commit a744df3 — FOUND
- flutter analyze lib/core/widgets/hoomi_card.dart: No issues found
