import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/item_models.dart';

class ConditionEntryTile extends StatelessWidget {
  const ConditionEntryTile({super.key, required this.entry});

  final ConditionEntry entry;

  /// Color-coded dot: green=new, blue=good, yellow=fair, red=poor.
  Color _conditionColor(BuildContext context, String condition) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return switch (condition) {
      'new' => isDark ? const Color(0xFF81C784) : const Color(0xFF2E7D32),
      'good' => isDark ? const Color(0xFF64B5F6) : const Color(0xFF1565C0),
      'fair' => isDark ? const Color(0xFFFFD54F) : const Color(0xFFF9A825),
      'poor' => isDark ? const Color(0xFFEF9A9A) : const Color(0xFFC62828),
      _ => Theme.of(context).colorScheme.outline,
    };
  }

  String _conditionLabel(BuildContext context, String condition) {
    final l10n = AppLocalizations.of(context)!;
    return switch (condition) {
      'new' => l10n.conditionNew,
      'good' => l10n.conditionGood,
      'fair' => l10n.conditionFair,
      'poor' => l10n.conditionPoor,
      _ => condition,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final color = _conditionColor(context, entry.condition);

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: HoomiSpacing.sm,
        horizontal: HoomiSpacing.md,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Colored dot — condition color only on this element, not full row background.
          Container(
            width: 12,
            height: 12,
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      _conditionLabel(context, entry.condition),
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (entry.notes != null) ...[
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(
                        child: Text(
                          entry.notes!,
                          style: theme.textTheme.bodyMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ],
                ),
                if (entry.createdAt != null)
                  Text(
                    DateFormat.yMMMd(locale).format(entry.createdAt!),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
