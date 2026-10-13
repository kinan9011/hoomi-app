import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

/// Displays a spool's weight remaining as a modern, color-coded progress bar.
class PrintingWeightGauge extends StatelessWidget {
  const PrintingWeightGauge({
    super.key,
    required this.remaining,
    required this.initial,
  });

  final double remaining;
  final double initial;

  Color _gaugeColor(HoomiColors colors) {
    if (initial <= 0) return colors.success;
    final ratio = remaining / initial;
    if (ratio > 0.50) return colors.success;
    if (ratio >= 0.10) return colors.warning;
    return colors.danger;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final ratio = initial > 0 ? (remaining / initial).clamp(0.0, 1.0) : 0.0;
    final gaugeColor = _gaugeColor(colors);
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      label: l10n.printingWeightGaugeSemantics(
        remaining.toStringAsFixed(0),
        initial.toStringAsFixed(0),
      ),
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Wrap instead of Row: at large text scales on narrow cards the
          // amount badge drops below the label instead of overflowing.
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.xs,
            children: [
              Text(
                l10n.printingWeightRemaining,
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.inkSoft,
                  letterSpacing: 0.3,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: gaugeColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: gaugeColor.withValues(alpha: 0.2)),
                ),
                child: Text(
                  '${remaining.toStringAsFixed(0)}g / ${initial.toStringAsFixed(0)}g',
                  style: textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: gaugeColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          LinearProgressIndicator(
            value: ratio,
            minHeight: 12,
            borderRadius: BorderRadius.circular(6),
            backgroundColor: colors.surfaceAlt,
            valueColor: AlwaysStoppedAnimation<Color>(gaugeColor),
          ),
        ],
      ),
    );
  }
}
