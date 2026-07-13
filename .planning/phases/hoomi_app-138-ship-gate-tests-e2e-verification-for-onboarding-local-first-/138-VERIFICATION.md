---
phase: 138
status: passed
completed: 2026-07-13
---

# Phase 138 Verification: Onboarding local-first save + post-login flush

**Scope:** Ship gate for phases 135–138 (onboarding step config, local-first
draft persistence, post-login flush).

## Headline numbers

- `flutter analyze` — **127 errors** (baseline held; identical to v7.5.1 ship
  gate). The 2 errors in the auth area are pre-existing stale tests
  (`auth_controller_test.dart` / `auth_controller_blocked_test.dart` use a
  removed `repository:` constructor param) — not introduced by this work.
- `flutter test test/features/onboarding/` — **19 pass, 0 fail.**
- New source files added this milestone analyze with **0 errors / 0 warnings**.

## Per-phase results

| Phase | Deliverable | Status |
|---|---|---|
| 135 | env.dart-driven onboarding step config (flags + order list, intro slides, fallback) | ✅ passed |
| 136 | Local `OnboardingDraftStore`; Sign-In CTA; no pre-auth PATCH | ✅ passed |
| 137 | `OnboardingFlushService`; flush on any authenticated transition; retry-safe | ✅ passed |
| 138 | Ship-gate tests + e2e verification | ✅ passed |

## Success criteria roll-up

1. Wizard step composition/order driven by `env.dart` — ✅ (`resolveOnboardingSteps`).
2. Onboarding writes the draft locally with **no backend PATCH** — ✅ asserted
   in `onboarding_local_first_flush_test.dart` (`patchCount == 0` after Sign-In).
3. Draft persisted with the collected prefs — ✅ (`currency EUR`, `locale en`,
   modules non-empty).
4. Post-login flush PATCHes exactly once then clears the draft — ✅
   (`patchCount == 1`, `store.read() == null`).
5. Failed flush keeps the draft for retry — ✅ (`onboarding_flush_service_test.dart`).
6. Analyzer baseline held (≤127 errors) — ✅.

## Test inventory (this milestone)

- `onboarding_flow_controller_test.dart` — controller (existing, still green).
- `wizard_step_navigation_test.dart` — wizard nav (existing, still green).
- `onboarding_draft_store_test.dart` — save/read/clear round-trip (135/136).
- `onboarding_flush_service_test.dart` — flush success / no-draft / failure (137).
- `onboarding_local_first_flush_test.dart` — end-to-end local-first + flush (138).

## Gaps / blockers

- None for this milestone. Pre-existing 14-failure baseline (stale auth tests,
  removed `lib/core/app.dart` / `HoomiApp` references) is unchanged and out of
  scope.

## Recommendation

**Ship.** All four phases meet their success criteria; analyzer baseline held;
onboarding suite fully green.
