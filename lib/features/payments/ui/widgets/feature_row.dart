import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

class FeatureRow extends StatelessWidget {
  const FeatureRow({super.key, required this.label, required this.included});

  final String label;
  final bool included;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;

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
              included ? Icons.check_circle_rounded : Icons.remove_rounded,
              size: 20,
              color: included ? g.ok.fg : g.inkMuted,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: hText(
                context,
                14.5,
                color: included ? g.ink : g.inkSoft,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
