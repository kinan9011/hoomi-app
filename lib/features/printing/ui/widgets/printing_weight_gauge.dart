import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

/// Displays a spool's weight remaining as a color-coded LinearProgressIndicator.
///
/// Color thresholds (D-02):
/// - > 50% remaining → success (green)
/// - 10–50% remaining → warning (yellow)
/// - < 10% remaining → danger (red)
///
/// Guard: initial <= 0 returns ratio 0.0 and success color (Pitfall-02).
class PrintingWeightGauge extends StatelessWidget {
  const PrintingWeightGauge({
    super.key,
    required this.remaining,
    required this.initial,
  });

  /// Weight remaining in grams.
  final double remaining;

  /// Initial weight in grams (total capacity of the spool).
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
    // PITFALL-02: divide-by-zero guard
    final ratio = initial > 0 ? (remaining / initial).clamp(0.0, 1.0) : 0.0;
    final gaugeColor = _gaugeColor(colors);
    final l10n = AppLocalizations.of(context)!;

    return Semantics(
      label: l10n.printingWeightGaugeSemantics(
        remaining.toStringAsFixed(0),
        initial.toStringAsFixed(0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                l10n.printingWeightRemaining,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const Spacer(),
              Text(
                '${remaining.toStringAsFixed(0)}g / ${initial.toStringAsFixed(0)}g',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: gaugeColor,
                    ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          ClipRRect(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 8, // semantic widget boundary — literal permitted
              backgroundColor: colors.surfaceAlt,
              valueColor: AlwaysStoppedAnimation(gaugeColor),
            ),
          ),
        ],
      ),
    );
  }
}
