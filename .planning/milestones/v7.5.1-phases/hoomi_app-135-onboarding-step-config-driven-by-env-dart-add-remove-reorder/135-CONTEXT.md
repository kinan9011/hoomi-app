# Phase 135: Onboarding step config driven by env.dart - Context

**Gathered:** 2026-07-13
**Status:** Ready for planning
**Mode:** Interactive discuss

<domain>
## Phase Boundary

Make the onboarding wizard's step composition and order configurable from
`lib/core/env.dart`, replacing the hardcoded 5-step switch in
`OnboardingScreen` and the scattered `totalSteps: 5` literals.

In scope:
- Add/remove/reorder intro (informational) slides
- Hide/reorder functional steps (language, currency, modules, dashboard prompt)
- A single config surface in `env.dart` that both `OnboardingScreen` and
  `OnboardingFlowController` read for step count, order, and presence

Out of scope:
- Local draft persistence (Phase 136)
- Backend flush of prefs (Phase 137)
- New wizard step *types* beyond the existing intro/language/currency/modules/dashboard
</domain>

<decisions>
## Implementation Decisions

### Config representation — Per-step bool flags + order list
`env.dart` exposes per-step enable flags (e.g. `enableLanguageStep`,
`enableCurrencyStep`, `enableModulesStep`, `enableDashboardPromptStep`) PLUS an
ordered list defining sequence. A step appears only if its flag is true AND it
is present in the order list. This mirrors the existing `enableX` feature-flag
convention already used throughout `env.dart` (enableScanner, enableRecipes...).

### Intro slides — list entries with l10n keys
Intro/welcome slides are configured as ordered entries, each mapping to l10n
title/body keys. Adding/removing/reordering intro slides = editing that list.
Replaces the legacy numeric `onboardingSlideCount = 3` and single hardcoded
`WelcomeStep`.

### Invalid config handling — fallback to default order
If the resolved step list is empty or references unknown step ids, fall back to
the current default order (welcome/intro → language → currency → modules →
dashboard). Never render an empty/broken wizard. `totalSteps` must derive from
the resolved list, not a hardcoded 5.

### Required steps — all freely configurable
No functional step is mandatory. Any of language/currency/modules/dashboard can
be hidden or reordered. Defaults keep all enabled to match current behavior.
</decisions>

<code_context>
## Existing Code Insights

- `lib/core/env.dart` — central config; already uses `enableX` bool feature
  flags and `keyOnboardingComplete`. Has legacy `onboardingSlideCount = 3` and
  `splashDurationMsec`.
- `lib/features/onboarding/ui/onboarding_screen.dart` — hardcoded `switch (step)`
  mapping index 0..4 to WelcomeStep/LanguageStep/CurrencyStep/ModuleStep/
  DashboardPromptStep.
- `lib/features/onboarding/data/onboarding_flow_controller.dart` — holds
  `stepIndex`, `_totalSteps = 5` hardcoded, `next()`/`back()` clamp to 5.
- Wizard steps (`welcome_step.dart` etc.) hardcode `totalSteps: 5` passed to
  `WizardScaffold` for progress display.
- Step widgets read/write `UserPreferences` via `onboardingFlowProvider`.

Integration points: the step list must feed (1) OnboardingScreen's index→widget
resolution, (2) OnboardingFlowController's total/clamp, (3) each step's progress
indicator (totalSteps derived, not literal).
</code_context>

<specifics>
## Specific Ideas

- Prefer a resolver (e.g. `Env.onboardingStepOrder` filtered by enable flags)
  that returns an ordered `List<OnboardingStepId>` consumed everywhere so
  `totalSteps` and index mapping share one source of truth.
- Keep step widgets dumb: they render whatever the resolved list places at their
  position; progress = position/total from the resolved list.
</specifics>

<deferred>
## Deferred Ideas

- Local draft persistence and Sign-in CTA → Phase 136
- Backend flush on sign-in → Phase 137
- Ship-gate tests/e2e → Phase 138
</deferred>
