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
    final colors = theme.extension<HoomiColors>();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          label: included
              ? l10n.payFeatureIncludedSemantic
              : l10n.payFeatureNotIncludedSemantic,
          excludeSemantics: true,
          child: Icon(
            included ? Icons.check_circle_outline : Icons.remove,
            size: 16,
            color: included
                ? colors?.success ?? theme.colorScheme.primary
                : theme.colorScheme.outlineVariant,
          ),
        ),
        const SizedBox(width: HoomiSpacing.xs),
        Expanded(child: Text(label, style: theme.textTheme.labelLarge)),
      ],
    );
  }
}
