# Phase 135 Plan: Onboarding step config driven by env.dart

**Goal:** Onboarding wizard step composition + order are driven by config in
`env.dart`; intro slides and functional steps can be added/removed/reordered
without touching wizard widget code. `totalSteps` and index→widget mapping
derive from one resolved list.

## Approach

Single source of truth: `env.dart` raw config → `resolveOnboardingSteps()`
resolver → consumed by `OnboardingFlowController` (state carries resolved
`steps`) → `OnboardingScreen` (index→widget), `WizardScaffold` progress dots
(`totalSteps = steps.length`).

## Tasks

1. **env.dart config** — replace `onboardingSlideCount` with:
   - `onboardingIntroSlides` (`List<String>` of intro l10n keys, ordered)
   - `enableOnboardingLanguageStep` / `Currency` / `Modules` / `Dashboard` bools
   - `onboardingFunctionalStepOrder` (`List<String>` of functional step ids)

2. **onboarding_config.dart (new)** — `OnboardingStepKind` enum
   (`intro,language,currency,modules,dashboard`), `OnboardingStep` record
   (kind + optional introKey), `resolveOnboardingSteps()` that:
   - prepends intro slides in list order
   - appends functional steps in `onboardingFunctionalStepOrder`, each gated by
     its enable flag; unknown ids ignored
   - falls back to default 5-step order when the resolved list is empty

3. **OnboardingFlowController** — state carries `steps` (resolved once) +
   `totalSteps` getter; `next()`/`back()` clamp to `steps.length`.

4. **OnboardingScreen** — build widget from `steps[stepIndex].kind`.

5. **IntroStep** — generalize `WelcomeStep` to render any intro slide from its
   `introKey` (l10n lookup with fallback); keep `ValueKey('wizard.<introKey>')`
   so `wizard.welcome` still matches.

6. **Wizard steps** — replace `totalSteps: 5` literals with `flow.totalSteps`.

## Success Criteria

1. Reordering `onboardingFunctionalStepOrder` reorders the wizard.
2. Disabling a step flag removes it from the wizard and from progress dots.
3. Adding an intro slide key adds a slide.
4. Empty/invalid config falls back to default 5-step order.
5. Existing onboarding tests pass; analyzer baseline held.
