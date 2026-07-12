import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../../data/onboarding_flow_controller.dart';
import 'wizard_scaffold.dart';

class WelcomeStep extends ConsumerWidget {
  const WelcomeStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final flow = ref.watch(onboardingFlowProvider);
    final flowCtl = ref.read(onboardingFlowProvider.notifier);
    return WizardScaffold(
      key: const ValueKey('wizard.welcome'),
      stepIndex: flow.stepIndex,
      totalSteps: 5,
      title: l.onboardingWelcomeTitle,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Text(
          l.onboardingWelcomeBody,
          textAlign: TextAlign.center,
        ),
      ),
      primaryCta: l.onboardingWelcomeCta,
      onPrimary: flowCtl.next,
      showBack: false,
      backCta: l.onboardingCommonBack,
      onBack: flowCtl.back,
    );
  }
}