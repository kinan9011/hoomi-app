import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

class FeatureRow extends StatelessWidget {
  const FeatureRow({super.key, required this.label, required this.included});

  final String label;
  final bool included;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    // One announcement per row ("Premium modules, Not included") instead
    // of an icon and a label read separately.
    return MergeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            label: included
                ? l10n.payFeatureIncludedSemantic
                : l10n.payFeatureNotIncludedSemantic,
            excludeSemantics: true,
            child: Icon(
              included ? Icons.check_circle_outline : Icons.remove,
              size: 18,
              color: included ? colors.accent : colors.inkSoft,
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: included ? colors.ink : colors.inkSoft,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
