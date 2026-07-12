import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/onboarding_flow_controller.dart';
import 'wizard/currency_step.dart';
import 'wizard/dashboard_prompt_step.dart';
import 'wizard/language_step.dart';
import 'wizard/module_step.dart';
import 'wizard/welcome_step.dart';

/// Wizard host for first-run onboarding.
///
/// Replaces the previous 3-step intro carousel with the 5-step wizard:
/// welcome → language → currency → modules → dashboard prompt.
/// Step index is owned by [OnboardingFlowController]; Finish writes
/// `UserPreferences` and clears `firstRunProvider`, after which the GoRouter
/// redirect sends the user to /login.
class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final step = ref.watch(onboardingFlowProvider.select((s) => s.stepIndex));
    return switch (step) {
      0 => const WelcomeStep(),
      1 => const LanguageStep(),
      2 => const CurrencyStep(),
      3 => const ModuleStep(),
      _ => const DashboardPromptStep(),
    };
  }
}