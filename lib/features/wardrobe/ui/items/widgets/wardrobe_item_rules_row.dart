// Item-rule visibility (Phase 4, task 5) — read-only chips for the outfit
// rules that mention this item (`GET /items/{id}/rules`). Editing rules
// happens on the dedicated Rules screen reachable from the Looks list, not
// here — this is visibility only.

import 'package:flutter/material.dart';

import '../../../../../core/widgets/glass/glass.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../models/wardrobe_planning_models.dart';
import '../wardrobe_item_format.dart';

class WardrobeItemRulesRow extends StatelessWidget {
  const WardrobeItemRulesRow({super.key, required this.rules});

  final List<WardrobeRule> rules;

  @override
  Widget build(BuildContext context) {
    if (rules.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;

    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final rule in rules)
          Tooltip(
            message: rule.reason,
            child: HPill(
              tone: rule.severity == 'block' ? HTone.danger : HTone.warn,
              icon: rule.severity == 'block'
                  ? Icons.block_rounded
                  : Icons.info_outline_rounded,
              label: l10n.wardrobeItemRuleChipLabel(
                wardrobeRuleKindLabel(l10n, rule.kind),
              ),
            ),
          ),
      ],
    );
  }
}
