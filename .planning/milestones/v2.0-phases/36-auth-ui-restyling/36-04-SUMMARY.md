---
phase: 36-auth-ui-restyling
plan: "04"
subsystem: payments/ui
tags: [payments, tier-card, paywall, hoomi-colors, migration]
dependency_graph:
  requires: [36-01]
  provides: [AUTHU-04]
  affects: [lib/features/payments/ui/widgets/tier_card.dart, lib/features/payments/ui/widgets/feature_row.dart, lib/features/payments/ui/screens/paywall_screen.dart]
tech_stack:
  added: []
  patterns: [HoomiColors token access, FilledButton/OutlinedButton CTA split, HoomiMark inline header]
key_files:
  created: []
  modified:
    - lib/features/payments/ui/widgets/tier_card.dart
    - lib/features/payments/ui/widgets/feature_row.dart
    - lib/features/payments/ui/screens/paywall_screen.dart
decisions:
  - HoomiCard(flat) replaced with plain Padding to avoid surfaceAlt color overriding tier-specific DecoratedBox
  - AppBar title set to SizedBox.shrink() to preserve back navigation while removing duplicate title text
metrics:
  duration: ~8min
  completed: 2026-05-19
  tasks_completed: 2
  files_modified: 3
---

# Phase 36 Plan 04: PaywallScreen Tier Cards & Header Restyle Summary

PaywallScreen tier cards and header fully migrated to HoomiColors tokens — per-tier backgrounds, FilledButton/OutlinedButton CTA split, FeatureRow accent icons, and HoomiMark inline header replacing colorScheme.* throughout.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Migrate TierCard and FeatureRow to HoomiColors tokens | c704bc8 | tier_card.dart, feature_row.dart |
| 2 | Restyle PaywallScreen header and migrate remaining colorScheme tokens | fb73f67 | paywall_screen.dart |

## Deviations from Plan

None — plan executed exactly as written.

## Key Changes

### tier_card.dart
- Replaced `HoomiCard(style: HoomiCardStyle.flat)` with `Padding(EdgeInsets.all(HoomiSpacing.md))` to prevent `surfaceAlt` from painting over tier-specific DecoratedBox backgrounds (critical fix from PATTERNS.md)
- Per-tier BoxDecoration: free → `colors.surface + colors.hairlineSoft border`; premium → `colors.accentSoft`; selfHost → `colors.surfaceAlt`
- Recommended chip: `colors.accent` bg + `colors.accentInk` text
- CTA: `FilledButton` when `recommendedLabel != null`, `OutlinedButton` otherwise; loading state uses `FilledButton(onPressed: null)` with `CircularProgressIndicator`
- Removed `purchase_loading_button.dart` import (CTA inlined)

### feature_row.dart
- Included icon: `colors.accent` (was `colors?.success ?? colorScheme.primary`)
- Excluded icon: `colors.hairline` (was `colorScheme.outlineVariant`)
- Changed to `colors!.accent` / `colors!.hairline` (non-nullable, HoomiColors always registered)

### paywall_screen.dart
- Added `HoomiMark(size: 40)` + title (20/w700/letterSpacing:-0.5/`colors.ink`) + subtitle (14/w400/`colors.inkSoft`) inline header at top of body Column
- AppBar kept with `title: const SizedBox.shrink()` to preserve back navigation
- Removed standalone subtitle Text widget (merged into inline header)
- Error text: `colors.danger` (was `colorScheme.error`)
- Subheading color: `colors.inkSoft` (was `colorScheme.onSurfaceVariant`)

## Known Stubs

None.

## Threat Flags

None — no new network endpoints, auth paths, or schema changes introduced.

## Self-Check: PASSED

- lib/features/payments/ui/widgets/tier_card.dart: exists, compiles clean, 0 colorScheme calls
- lib/features/payments/ui/widgets/feature_row.dart: exists, compiles clean, 0 colorScheme calls
- lib/features/payments/ui/screens/paywall_screen.dart: exists, compiles clean, 0 colorScheme calls
- FilledButton count in tier_card.dart: 2 (loading + recommended CTA)
- OutlinedButton count in tier_card.dart: 1
- HoomiMark count in paywall_screen.dart: 1
- Commits c704bc8 and fb73f67 verified in git log
