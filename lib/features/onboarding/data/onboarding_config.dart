import '../../../core/env.dart';

/// The distinct kinds of onboarding wizard steps (`hoomi-screens2.jsx:358`).
///
/// `intro` slides are informational (welcome-style) and carry an [introKey]
/// that resolves to l10n strings. The rest collect the user's choices:
/// `language` (language and currency), `modules` (apps) and `look`.
enum OnboardingStepKind { intro, language, modules, look }

/// A single resolved onboarding step. For [OnboardingStepKind.intro] the
/// [introKey] identifies which intro slide content to render.
class OnboardingStep {
  const OnboardingStep(this.kind, {this.introKey});

  final OnboardingStepKind kind;
  final String? introKey;
}

/// Default step order used as a fallback when [Env] config resolves to an
/// empty list: welcome → language & currency → apps → look.
const List<OnboardingStep> _defaultSteps = [
  OnboardingStep(OnboardingStepKind.intro, introKey: 'welcome'),
  OnboardingStep(OnboardingStepKind.language),
  OnboardingStep(OnboardingStepKind.modules),
  OnboardingStep(OnboardingStepKind.look),
];

/// Builds the ordered list of onboarding steps from [Env] config.
///
/// Intro slides come first (in `Env.onboardingIntroSlides` order), followed by
/// the functional steps in `Env.onboardingFunctionalStepOrder`, each gated by
/// its enable flag. `language` and `currency` share one step (shown once, at
/// the first of the two); the step itself hides a part whose flag is off.
/// The old `dashboard` id now places the Look step, which replaced the
/// dashboard summary. Unknown ids are ignored. If the result is empty the
/// [_defaultSteps] fallback is returned so the wizard is never blank.
///
/// The last step finishes onboarding, whichever it is.
List<OnboardingStep> resolveOnboardingSteps() {
  final steps = <OnboardingStep>[];
  final kinds = <OnboardingStepKind>{};
  void add(OnboardingStepKind kind) {
    if (kinds.add(kind)) steps.add(OnboardingStep(kind));
  }

  for (final key in Env.onboardingIntroSlides) {
    steps.add(OnboardingStep(OnboardingStepKind.intro, introKey: key));
  }

  for (final id in Env.onboardingFunctionalStepOrder) {
    switch (id) {
      case 'language' when Env.enableOnboardingLanguageStep:
      case 'currency' when Env.enableOnboardingCurrencyStep:
        add(OnboardingStepKind.language);
      case 'modules' when Env.enableOnboardingModulesStep:
        add(OnboardingStepKind.modules);
      case 'dashboard' when Env.enableOnboardingDashboardStep:
        add(OnboardingStepKind.look);
      // Unknown or disabled id — ignored.
    }
  }

  if (steps.isEmpty) return _defaultSteps;
  return steps;
}

/// Steps of "Show welcome again" (`/onboarding?replay=1`, signed in): only
/// apps and look; language and currency live in settings by then.
List<OnboardingStep> replayOnboardingSteps() {
  final steps = [
    for (final s in resolveOnboardingSteps())
      if (s.kind == OnboardingStepKind.modules ||
          s.kind == OnboardingStepKind.look)
        s,
  ];
  return steps.isEmpty ? _defaultSteps.sublist(2) : steps;
}
