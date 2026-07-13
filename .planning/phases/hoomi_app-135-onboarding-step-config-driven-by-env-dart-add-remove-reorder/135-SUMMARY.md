---
phase: 135
status: passed
completed: 2026-07-13
---

# Phase 135 Summary: Onboarding step config driven by env.dart

## What shipped

Onboarding wizard step composition and order are now driven by `lib/core/env.dart`.

- **env.dart** — replaced `onboardingSlideCount` with:
  - `onboardingIntroSlides` (ordered intro slide keys)
  - `enableOnboarding{Language,Currency,Modules,Dashboard}Step` bool flags
  - `onboardingFunctionalStepOrder` (ordered functional step ids)
- **`onboarding_config.dart`** (new) — `OnboardingStepKind` enum, `OnboardingStep`,
  and `resolveOnboardingSteps()` resolver (intro slides first, then enabled
  functional steps in configured order; unknown ids ignored; empty → default
  5-step fallback).
- **`OnboardingFlowController`** — state carries resolved `steps` + `totalSteps`;
  `next()`/`back()` clamp to `steps.length`.
- **`OnboardingScreen`** — maps `steps[stepIndex].kind` → step widget.
- **`IntroStep`** (new, replaces `WelcomeStep`) — renders any intro slide from
  its `introKey` via l10n lookup w/ welcome fallback; keeps `ValueKey('wizard.<key>')`.
- **Wizard steps** — `totalSteps: 5` literals replaced with `flow.totalSteps`.

## Verification

- `flutter analyze lib/features/onboarding lib/core/env.dart` — 0 errors (1
  pre-existing info in env.dart cert doc comment).
- `flutter test test/features/onboarding/` — all pass (12).

## Notes

- ponytail: `dashboard` step finishes onboarding; keep it enabled. Fallback only
  triggers on a fully empty resolved list.
- Local draft persistence + Sign-in CTA deferred to Phase 136.
