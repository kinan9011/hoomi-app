---
phase: 74-code-quality-l10n
plan: "02"
subsystem: dependencies
tags: [cleanup, pubspec, drift, shimmer, sqlite3]
dependency_graph:
  requires: [74-01]
  provides: [clean-pubspec]
  affects: [pubspec.yaml, pubspec.lock, lib/core/widgets/]
tech_stack:
  added: []
  patterns: [shimmer-replaced-with-local-widget]
key_files:
  created:
    - lib/core/widgets/shimmer_box.dart
  modified:
    - pubspec.yaml
    - pubspec.lock
    - lib/core/widgets/hoomi_network_image.dart
    - lib/features/analytics/ui/widgets/analytics_section_shell.dart
    - lib/features/analytics/ui/widgets/analytics_lent_card.dart
decisions:
  - "Replaced shimmer package with local ShimmerBox (AnimationController fade) rather than removing all shimmer effects — 3 active usages found required migration"
metrics:
  duration: "8 minutes"
  completed: "2026-06-14"
requirements: [CQ-03]
---

# Phase 74 Plan 02: Remove Unused Dependencies Summary

Removed 4 unused packages (drift, sqlite3_flutter_libs, shimmer, drift_dev) from pubspec.yaml. Migrated 3 active shimmer usages to a zero-dependency local widget.

## Tasks Completed

| # | Task | Commit | Files |
|---|------|--------|-------|
| 1 | Remove unused deps + migrate shimmer usages | fd9616d | pubspec.yaml, pubspec.lock, 3 widget files, shimmer_box.dart |
| 2 | Verify flutter analyze (no new errors in lib/) | — | (verification only, no new files) |

## Verification

- `grep -E "drift|sqlite3_flutter_libs|shimmer" pubspec.yaml` returns 0 lines
- `flutter pub get` exits 0 — 8 packages removed from lock file
- `flutter analyze` — zero errors in lib/; pre-existing test errors unchanged

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Shimmer package had 3 active usages — could not simply remove import**
- **Found during:** Task 2 (grep for stray imports)
- **Issue:** `hoomi_network_image.dart`, `analytics_section_shell.dart`, and `analytics_lent_card.dart` all used `Shimmer.fromColors(...)` — not dead code
- **Fix:** Created `lib/core/widgets/shimmer_box.dart` — a local `ShimmerBox` widget using `AnimationController` + `ColorTween` with `repeat(reverse: true)`. Migrated all 3 files to `ShimmerBox`. API is identical: `baseColor`, `highlightColor`, `child`.
- **Files modified:** shimmer_box.dart (new), hoomi_network_image.dart, analytics_section_shell.dart, analytics_lent_card.dart
- **Commit:** fd9616d

## Known Stubs

None — all shimmer placeholders are functional loading indicators wired to real async data.

## Threat Flags

None — no new network endpoints, auth paths, or trust boundary changes introduced.

## Self-Check: PASSED

- lib/core/widgets/shimmer_box.dart: FOUND
- pubspec.yaml drift/shimmer entries: 0 (FOUND = removed)
- fd9616d: FOUND in git log
