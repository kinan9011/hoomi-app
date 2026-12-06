import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

class WizardStepIndicator extends StatelessWidget {
  const WizardStepIndicator({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  final int currentStep;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final label = AppLocalizations.of(
      context,
    )!.payWizardStepOf(currentStep + 1, totalSteps);

    return Semantics(
      label: label,
      excludeSemantics: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var index = 0; index < totalSteps; index++)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.xs,
                  ),
                  child: AnimatedContainer(
                    duration: MediaQuery.disableAnimationsOf(context)
                        ? Duration.zero
                        : const Duration(milliseconds: 200),
                    // Done/current steps fill in, so progress reads at a
                    // glance rather than as one lit dot.
                    width: index == currentStep ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: index <= currentStep ? g.accent : g.hair,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            label,
            style: hText(
              context,
              13,
              weight: FontWeight.w700,
              color: g.inkSoft,
            ),
          ),
        ],
      ),
    );
  }
}
