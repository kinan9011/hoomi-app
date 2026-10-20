import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/enabled_modules_store.dart';
import '../../../_shared/module_definitions.dart';
import '../../data/onboarding_notifier.dart';
import '../../data/onboarding_draft_store.dart';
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
    final draftStore = ref.read(onboardingDraftStoreProvider);
    final firstRun = ref.read(firstRunProvider.notifier);
    // Persist the draft locally instead of PATCHing the backend — the user is
    // not authenticated yet. Phase 137 flushes this draft after sign-in. A
    // failed save is logged inside the store and must not block completion.
    final snapshot = flow.finishSnapshot();
    await draftStore.save(snapshot);
    // The enabled-modules controller loaded (core only) before onboarding ran
    // and caches that load; push the picks in so the drawer updates without
    // an app restart.
    await ref
        .read(enabledModulesControllerProvider.notifier)
        .setAll(snapshot.enabledModules);
    await firstRun.complete();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final flow = ref.watch(onboardingFlowProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final picked = flow.inProgress.enabledModules.toSet();
    final chosenOptional = HoomiModule.values.where(
      (m) => !m.isCore && picked.contains(m.id),
    );

    return WizardScaffold(
      key: const ValueKey('wizard.dashboard'),
      stepIndex: flow.stepIndex,
      totalSteps: flow.totalSteps,
      title: l.onboardingStepDashboardTitle,
      subtitle: l.onboardingStepDashboardBody,
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: colors.accentSoft,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
              ),
              child: Icon(
                Icons.dashboard_customize_outlined,
                size: 60,
                color: colors.accent,
              ),
            ),
          ),
          if (chosenOptional.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.lg),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: HoomiSpacing.sm,
              runSpacing: HoomiSpacing.sm,
              children: [
                for (final module in chosenOptional)
                  Chip(
                    avatar: Icon(module.icon, size: 18),
                    label: Text(module.shortLabel(l)),
                  ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l.onboardingStepDashboardWhereToFind,
              style: TextStyle(color: colors.inkMuted),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
      primaryCta: _busy ? l.onboardingCommonFinish : l.signIn,
      onPrimary: _busy ? null : _finish,
      showBack: flow.stepIndex > 0,
      backCta: l.onboardingCommonBack,
      onBack: () => ref.read(onboardingFlowProvider.notifier).back(),
    );
  }
}
