import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/onboarding_notifier.dart';
import '../../../preferences/data/preferences_controller.dart';
import '../../data/onboarding_flow_controller.dart';
import 'wizard_scaffold.dart';

class DashboardPromptStep extends ConsumerStatefulWidget {
  const DashboardPromptStep({super.key});

  @override
  ConsumerState<DashboardPromptStep> createState() =>
      _DashboardPromptStepState();
}

class _DashboardPromptStepState extends ConsumerState<DashboardPromptStep> {
  bool _busy = false;

  Future<void> _finish() async {
    if (_busy) return;
    setState(() => _busy = true);
    final flow = ref.read(onboardingFlowProvider.notifier);
    final prefsCtl = ref.read(preferencesControllerProvider.notifier);
    final firstRun = ref.read(firstRunProvider.notifier);
    try {
      await prefsCtl.patch(flow.finishSnapshot());
    } catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      // ponytail: localized l10n key not yet added; show a clean message
      // and let the user retry instead of leaking the raw exception type.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Couldn't save preferences. Please try again."),
          action: SnackBarAction(label: 'Retry', onPressed: _finish),
        ),
      );
      return;
    }
    await firstRun.complete();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final flow = ref.watch(onboardingFlowProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return WizardScaffold(
      key: const ValueKey('wizard.dashboard'),
      stepIndex: flow.stepIndex,
      totalSteps: 5,
      title: l.onboardingStepDashboardTitle,
      subtitle: l.onboardingStepDashboardBody,
      body: Center(
        child: Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            color: colors.accentSoft,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
          ),
          child: Icon(
            Icons.dashboard_customize_outlined,
            size: 80,
            color: colors.accent,
          ),
        ),
      ),
      primaryCta:
          _busy ? l.onboardingCommonFinish : l.onboardingStepDashboardCta,
      onPrimary: _busy ? null : _finish,
      secondaryCta: l.onboardingStepDashboardSkip,
      onSecondary: _busy ? null : _finish,
      showBack: flow.stepIndex > 0,
      backCta: l.onboardingCommonBack,
      onBack: () => ref.read(onboardingFlowProvider.notifier).back(),
    );
  }
}