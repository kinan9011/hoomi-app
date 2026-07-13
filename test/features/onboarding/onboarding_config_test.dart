import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_config.dart';

void main() {
  test('resolves the 4 default functional steps in order, once each', () {
    final steps = resolveOnboardingSteps();
    final kinds = steps.map((s) => s.kind).toList();

    expect(
      kinds,
      [
        OnboardingStepKind.intro,
        OnboardingStepKind.language,
        OnboardingStepKind.currency,
        OnboardingStepKind.modules,
        OnboardingStepKind.dashboard,
      ],
    );
  });

  test('does not duplicate steps when switch cases fall through', () {
    final steps = resolveOnboardingSteps();
    final uniqueKinds = steps.map((s) => s.kind).toSet();
    expect(steps.length, uniqueKinds.length,
        reason: 'each functional id must yield exactly one step');
  });
}