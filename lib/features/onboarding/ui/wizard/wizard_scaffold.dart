import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';

class WizardScaffold extends StatelessWidget {
  const WizardScaffold({
    super.key,
    required this.title,
    this.subtitle,
    required this.body,
    required this.primaryCta,
    this.onPrimary,
    this.secondaryCta,
    this.onSecondary,
    required this.backCta,
    required this.onBack,
    required this.showBack,
    required this.stepIndex,
    required this.totalSteps,
  });

  final String title;
  final String? subtitle;
  final Widget body;
  final String primaryCta;
  final VoidCallback? onPrimary;
  final String? secondaryCta;
  final VoidCallback? onSecondary;
  final String backCta;
  final VoidCallback onBack;
  final bool showBack;
  final int stepIndex;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: colors.bg,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  top: HoomiSpacing.md,
                  left: HoomiSpacing.md,
                  right: HoomiSpacing.md,
                  bottom: HoomiSpacing.sm,
                ),
                child: _StepDots(
                  count: totalSteps,
                  current: stepIndex,
                  colors: colors,
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.lg,
                    vertical: HoomiSpacing.md,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: colors.ink,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: HoomiSpacing.sm),
                        Text(
                          subtitle!,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.inkSoft,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                      const SizedBox(height: HoomiSpacing.lg),
                      body,
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (secondaryCta != null && onSecondary != null) ...[
                      TextButton(
                        onPressed: onSecondary,
                        child: Text(secondaryCta!),
                      ),
                      const SizedBox(height: HoomiSpacing.xs),
                    ],
                    Row(
                      children: [
                        if (showBack) ...[
                          OutlinedButton(
                            onPressed: onBack,
                            child: Text(backCta),
                          ),
                          const SizedBox(width: HoomiSpacing.sm),
                        ],
                        Expanded(
                          child: ElevatedButton(
                            onPressed: onPrimary,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: colors.accent,
                              foregroundColor: colors.accentInk,
                            ),
                            child: Text(primaryCta),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepDots extends StatelessWidget {
  const _StepDots({
    required this.count,
    required this.current,
    required this.colors,
  });

  final int count;
  final int current;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (int i = 0; i < count; i++) ...[
          if (i > 0) const SizedBox(width: HoomiSpacing.xs),
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            width: i == current ? 24.0 : 8.0,
            height: 8,
            decoration: BoxDecoration(
              color: i == current ? colors.accent : colors.hairline,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ],
    );
  }
}
