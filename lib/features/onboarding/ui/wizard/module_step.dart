import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_card.dart';
import '../../../_shared/module_definitions.dart';
import '../../data/onboarding_flow_controller.dart';
import 'wizard_scaffold.dart';

/// Picker for which optional modules to enable. Core modules are locked-on.
class ModuleStep extends ConsumerWidget {
  const ModuleStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final flow = ref.watch(onboardingFlowProvider);
    final flowCtl = ref.read(onboardingFlowProvider.notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final picked = flow.inProgress.enabledModules.toSet();
    final width = MediaQuery.of(context).size.width;

    final optional = HoomiModule.values.where((m) => !m.isCore).toList();
    final optionalPicked = optional.where((m) => picked.contains(m.id)).length;

    return WizardScaffold(
      key: const ValueKey('wizard.modules'),
      stepIndex: flow.stepIndex,
      totalSteps: flow.totalSteps,
      title: l.onboardingStepModulesTitle,
      subtitle: l.onboardingStepModulesSubtitle,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              TextButton(
                key: const ValueKey('wizard.modules.selectAll'),
                onPressed: () {
                  final next = <String>{
                    ...picked,
                    for (final m in optional) m.id,
                  }.toList();
                  flowCtl.setEnabledModules(next);
                },
                child: Text(l.onboardingStepModulesSelectAll),
              ),
              TextButton(
                key: const ValueKey('wizard.modules.clear'),
                onPressed: () {
                  final next = picked
                      .where((id) => coreModules.any((m) => m.id == id))
                      .toList();
                  flowCtl.setEnabledModules(next);
                },
                child: Text(l.onboardingStepModulesClear),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(right: HoomiSpacing.sm),
                child: Text(
                  l.onboardingStepModulesCount(optionalPicked, optional.length),
                  style: TextStyle(color: colors.inkMuted, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = width > 1200
                  ? 6
                  : width > 800
                  ? 5
                  : 3;
              // A fixed aspect ratio clips the description line added in
              // Wave 3 at large text scales — size the tile height off the
              // text scale instead so it grows with the text.
              final textScale = MediaQuery.textScalerOf(context).scale(1.0);
              final tileHeight = (128 * textScale).clamp(128.0, 260.0);
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: cols,
                  mainAxisSpacing: HoomiSpacing.sm,
                  crossAxisSpacing: HoomiSpacing.sm,
                  mainAxisExtent: tileHeight,
                ),
                itemCount: HoomiModule.values.length,
                itemBuilder: (context, i) {
                  final m = HoomiModule.values[i];
                  final on = picked.contains(m.id);
                  return ModuleCard(
                    key: ValueKey('wizard.module.${m.id}'),
                    module: m,
                    enabled: on,
                    locked: m.isCore,
                    onToggle: () {
                      final next = {...picked};
                      if (on) {
                        next.remove(m.id);
                      } else {
                        next.add(m.id);
                      }
                      flowCtl.setEnabledModules(next.toList());
                    },
                  );
                },
              );
            },
          ),
        ],
      ),
      primaryCta: l.onboardingCommonNext,
      onPrimary: flowCtl.next,
      showBack: flow.stepIndex > 0,
      backCta: l.onboardingCommonBack,
      onBack: flowCtl.back,
    );
  }
}
