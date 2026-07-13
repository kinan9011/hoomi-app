import '../../../core/env.dart';

/// The distinct kinds of onboarding wizard steps.
///
/// `intro` slides are informational (welcome-style) and carry an [introKey]
/// that resolves to l10n strings. The rest are functional steps that collect
/// user preferences.
enum OnboardingStepKind { intro, language, currency, modules, dashboard }

/// A single resolved onboarding step. For [OnboardingStepKind.intro] the
/// [introKey] identifies which intro slide content to render.
class OnboardingStep {
  const OnboardingStep(this.kind, {this.introKey});

  final OnboardingStepKind kind;
  final String? introKey;
}

/// Default step order used as a fallback when [Env] config resolves to an
/// empty list (e.g. every step disabled or the order list misconfigured).
/// Mirrors the original hardcoded wizard: welcome → language → currency →
/// modules → dashboard.
const List<OnboardingStep> _defaultSteps = [
  OnboardingStep(OnboardingStepKind.intro, introKey: 'welcome'),
  OnboardingStep(OnboardingStepKind.language),
  OnboardingStep(OnboardingStepKind.currency),
  OnboardingStep(OnboardingStepKind.modules),
  OnboardingStep(OnboardingStepKind.dashboard),
];

/// Builds the ordered list of onboarding steps from [Env] config.
///
/// Intro slides come first (in `Env.onboardingIntroSlides` order), followed by
/// the functional steps in `Env.onboardingFunctionalStepOrder`, each gated by
/// its enable flag. Unknown functional ids are ignored. If the result is empty
/// the [_defaultSteps] fallback is returned so the wizard is never blank.
///
/// ponytail: `dashboard` is the step that finishes onboarding — keep it enabled
/// or the wizard has no completion action. Fallback only triggers on a fully
/// empty list, not a missing-dashboard list.
List<OnboardingStep> resolveOnboardingSteps() {
  final steps = <OnboardingStep>[];

  for (final key in Env.onboardingIntroSlides) {
    steps.add(OnboardingStep(OnboardingStepKind.intro, introKey: key));
  }

  for (final id in Env.onboardingFunctionalStepOrder) {
    // ponytail: Dart switch falls through unless each case terminates with
    // break/continue/return/throw. Missing breaks here duplicated every step
    // 4× (16 entries for a 4-id order).
    switch (id) {
      case 'language':
        if (Env.enableOnboardingLanguageStep) {
          steps.add(const OnboardingStep(OnboardingStepKind.language));
        }
        break;
      case 'currency':
        if (Env.enableOnboardingCurrencyStep) {
          steps.add(const OnboardingStep(OnboardingStepKind.currency));
        }
        break;
      case 'modules':
        if (Env.enableOnboardingModulesStep) {
          steps.add(const OnboardingStep(OnboardingStepKind.modules));
        }
        break;
      case 'dashboard':
        if (Env.enableOnboardingDashboardStep) {
          steps.add(const OnboardingStep(OnboardingStepKind.dashboard));
        }
        break;
      // Unknown id — ignored.
    }
  }

  if (steps.isEmpty) return _defaultSteps;
  return steps;
}
