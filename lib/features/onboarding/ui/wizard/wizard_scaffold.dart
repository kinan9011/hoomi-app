import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

/// Shared onboarding frame (`hoomi-screens2.jsx:368-410`) over the app's
/// glass background: top row with a back [HIconButton] and an optional
/// "Skip" ghost, the step [body] (fades in per step, keyed by [bodyKey]),
/// then step dots (8 px, the current one a 22 px accent pill) above the
/// full-width primary button. System back runs [onBack] (or nothing).
class WizardScaffold extends StatelessWidget {
  const WizardScaffold({
    super.key,
    required this.bodyKey,
    required this.body,
    required this.stepIndex,
    required this.totalSteps,
    required this.primaryLabel,
    required this.onPrimary,
    this.primaryIcon,
    this.busy = false,
    this.onBack,
    this.onSkip,
    this.centerBody = false,
  });

  final Key bodyKey;
  final Widget body;
  final int stepIndex;
  final int totalSteps;
  final String primaryLabel;
  final IconData? primaryIcon;
  final VoidCallback? onPrimary;
  final bool busy;
  final VoidCallback? onBack;
  final VoidCallback? onSkip;

  /// Centre the body vertically (welcome).
  final bool centerBody;

  static const double _maxWidth = 560;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final still = MediaQuery.disableAnimationsOf(context);
    final scroll = SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: body,
    );
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !busy) onBack?.call();
      },
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxWidth),
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 44),
                      child: Row(
                        children: [
                          if (onBack != null)
                            HIconButton(
                              key: const ValueKey('wizard.back'),
                              icon: Icons.arrow_back_rounded,
                              label: l.onboardingCommonBack,
                              size: 44,
                              onPressed: busy ? null : onBack,
                            ),
                          const Spacer(),
                          if (onSkip != null)
                            HButton.ghost(
                              key: const ValueKey('wizard.skip'),
                              label: l.onboardingSkip,
                              onPressed: busy ? null : onSkip,
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: still
                            ? Duration.zero
                            : const Duration(milliseconds: 250),
                        child: KeyedSubtree(
                          key: bodyKey,
                          child: centerBody ? Center(child: scroll) : scroll,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _StepDots(count: totalSteps, current: stepIndex),
                    const SizedBox(height: 16),
                    HButton(
                      key: const ValueKey('wizard.primary'),
                      full: true,
                      icon: primaryIcon,
                      label: primaryLabel,
                      loading: busy,
                      onPressed: onPrimary,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StepDots extends StatelessWidget {
  const _StepDots({required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final still = MediaQuery.disableAnimationsOf(context);
    return Semantics(
      label: AppLocalizations.of(context)!.onboardingStepOf(current + 1, count),
      excludeSemantics: true,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < count; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            AnimatedContainer(
              key: ValueKey('wizard.dot.$i'),
              duration: still
                  ? Duration.zero
                  : const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              width: i == current ? 22 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: i == current ? g.accent : g.hair,
                borderRadius: BorderRadius.circular(9),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
