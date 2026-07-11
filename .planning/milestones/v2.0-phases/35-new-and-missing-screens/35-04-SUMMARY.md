---
plan: 35-04
phase: 35-new-and-missing-screens
status: complete
wave: 2
tasks_total: 1
tasks_complete: 1
requirements: [SCR-02]

subsystem: onboarding
tags: [ui, carousel, flutter, onboarding]

dependency_graph:
  requires:
    - 35-03 (firstRunProvider / OnboardingNotifier.complete())
  provides:
    - OnboardingScreen — exported from lib/features/onboarding/ui/onboarding_screen.dart
  affects:
    - lib/core/routing/app_router.dart (already wired in 35-03 to /onboarding route)

tech_stack:
  added: []
  patterns:
    - ConsumerStatefulWidget + PageController carousel pattern
    - AnimatedContainer page indicator dots
    - Flutter-native art placeholder containers (no image assets)
    - PopScope(canPop: false) for back-gesture prevention

key_files:
  created:
    - lib/features/onboarding/ui/onboarding_screen.dart
  modified: []

decisions:
  - "Used HoomiColors v2 semantic tokens directly (bg, accent, accentSoft, etc.) — available after master merge"
  - "Art placeholders use colored Container/Stack/GridView — no image assets"
  - "Page indicator gap uses for-loop with spread to allow conditional SizedBox(xs)"
  - "SafeArea wraps body Column to handle notch/status bar correctly"

metrics:
  duration: "~15 minutes"
  completed: "2026-05-19"
---

# Phase 35 Plan 04: OnboardingScreen Carousel Summary

## What Was Built

**OnboardingScreen** (`lib/features/onboarding/ui/onboarding_screen.dart`) — 3-step onboarding carousel implementing SCR-02.

The screen is structured in four logical sections:

1. **Step data model** — `_OnboardStep` const list with titles and body text for all 3 pages
2. **Art placeholder widgets** — `_OnboardArtA` (rotated mini-cards on accentSoft background), `_OnboardArtB` (2-column module grid with on/off state borders), `_OnboardArtC` (CircleAvatar + center card + 4 orbiting badge chips)
3. **OnboardingScreen** ConsumerStatefulWidget with `PageController`, `_page` state, `_goNext`/`_goPrev`/`_complete` methods
4. **build()** — `PopScope(canPop:false)` wrapping `Scaffold(bg: colors.bg)` with top bar, Expanded PageView art zone, text block, AnimatedContainer indicator row, and action row

Key design decisions:
- `NeverScrollableScrollPhysics()` on PageView — navigation via buttons only (spec requirement)
- `_complete()` calls `ref.read(firstRunProvider.notifier).complete()` — router redirect handles navigation, no `context.go()`
- "Go back" button only rendered when `_page > 0` (steps 2 and 3)
- ElevatedButton label changes: "Continue" for steps 0–1, "Set up home" for step 2
- AnimatedContainer dots: active width=24, inactive width=8, both height=8, radius=4, duration=250ms

## Artifacts

| File | Status |
|------|--------|
| `lib/features/onboarding/ui/onboarding_screen.dart` | Created |

## Commits

- `e25fa69` feat(35-04): create OnboardingScreen 3-step carousel (SCR-02)

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocker] Master sync required before task execution**
- **Found during:** Pre-task setup
- **Issue:** Worktree branch was based on commit `9331073` (Phase 30), which predated all Phase 35 commits including `onboarding_notifier.dart` and the updated `HoomiColors` v2 tokens
- **Fix:** Fast-forward merged master into the worktree branch before creating the screen. This brought in `firstRunProvider`, updated `HoomiColors` with v2 tokens (`bg`, `accent`, `accentSoft`, `accentInk`, `hairline`, `hairlineSoft`, `inkMuted`, `inkSoft`, `surface`), and all other Phase 35 work
- **Files modified:** All files (fast-forward, no conflicts)
- **Commit:** Not committed separately — pre-task merge

**2. [Rule 2 - Missing] SafeArea added to body Column**
- **Found during:** Task 1 implementation
- **Issue:** Plan spec did not include SafeArea but the screen needs it to handle notch/status-bar on devices without a system Scaffold AppBar
- **Fix:** Wrapped body `Column` in `SafeArea(child: Column(...))`
- **Files modified:** `lib/features/onboarding/ui/onboarding_screen.dart`
- **Commit:** Included in `e25fa69`

## Known Stubs

None — all data is hardcoded step content per spec. The art placeholders are intentionally Flutter-native containers (no image assets required per plan).

## Threat Flags

None — no new network endpoints, auth paths, file access, or schema changes introduced.

## Self-Check: PASSED

- `lib/features/onboarding/ui/onboarding_screen.dart` — FOUND
- Commit `e25fa69` — FOUND
- `flutter analyze` — No issues found
- `NeverScrollableScrollPhysics` — 2 matches (PageView + GridView in OnboardArtB)
- `PopScope(canPop: false)` — 1 match
- `firstRunProvider.notifier).complete()` — 1 match
- No `context.go/push/replace` in executable code (2 comment-only matches)
- `AnimatedContainer` — 1 match (page indicator)
