import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_config.dart';

void main() {
  test('resolves the default steps in order, once each', () {
    final steps = resolveOnboardingSteps();
    final kinds = steps.map((s) => s.kind).toList();

    expect(kinds, [
      OnboardingStepKind.intro,
      // 'language' and 'currency' share the "Language & currency" step.
      OnboardingStepKind.language,
      OnboardingStepKind.modules,
      // The 'dashboard' id places the Look step that replaced it.
      OnboardingStepKind.look,
    ]);
  });

  test('does not duplicate steps when switch cases fall through', () {
    final steps = resolveOnboardingSteps();
    final uniqueKinds = steps.map((s) => s.kind).toSet();
    expect(
      steps.length,
      uniqueKinds.length,
      reason: 'each functional id must yield exactly one step',
    );
  });

  test('replay keeps only apps and look', () {
    expect(
      [for (final s in replayOnboardingSteps()) s.kind],
      [OnboardingStepKind.modules, OnboardingStepKind.look],
    );
  });
}
