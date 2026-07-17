import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/onboarding_config.dart';
import '../data/onboarding_flow_controller.dart';
import 'wizard/currency_step.dart';
import 'wizard/dashboard_prompt_step.dart';
import 'wizard/intro_step.dart';
import 'wizard/language_step.dart';
import 'wizard/module_step.dart';

/// Wizard host for first-run onboarding.
///
/// Step composition and order are driven by config in [Env] and resolved by
/// `resolveOnboardingSteps()`; the resolved list is held on
/// [OnboardingFlowController]'s state. This widget maps the current step index
/// to the matching step widget. Finish writes `UserPreferences` and clears
/// `firstRunProvider`, after which the GoRouter redirect sends the user to
/// /login.
class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flow = ref.watch(onboardingFlowProvider);
    final index = flow.stepIndex.clamp(0, flow.steps.length - 1);
    final step = flow.steps[index];
    return switch (step.kind) {
      OnboardingStepKind.intro => IntroStep(
        introKey: step.introKey ?? 'welcome',
      ),
      OnboardingStepKind.language => const LanguageStep(),
      OnboardingStepKind.currency => const CurrencyStep(),
      OnboardingStepKind.modules => const ModuleStep(),
      OnboardingStepKind.dashboard => const DashboardPromptStep(),
    };
  }
}
