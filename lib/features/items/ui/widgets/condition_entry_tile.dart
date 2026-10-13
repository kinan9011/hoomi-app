import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class ConditionEntryTile extends StatelessWidget {
  const ConditionEntryTile({super.key, required this.entry});

  final ConditionEntry entry;

  /// Localized label for the backend `condition` enum (new/good/fair/poor);
  /// unknown values are shown as-is.
  static String conditionLabel(AppLocalizations l10n, String condition) {
    return switch (condition) {
      'new' => l10n.conditionNew,
      'good' => l10n.conditionGood,
      'fair' => l10n.conditionFair,
      'poor' => l10n.conditionPoor,
      _ => condition,
    };
  }

  static Color _conditionColor(BuildContext context, String condition) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return switch (condition) {
      'new' => colors.success,
      'good' => colors.accent,
      'fair' => colors.warning,
      'poor' => colors.danger,
      _ => colors.inkMuted,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final dateFormat = DateFormat.yMMMd(
      Localizations.localeOf(context).toLanguageTag(),
    ).add_jm();
    final notes = entry.notes?.trim() ?? '';
    final userName = entry.userName?.trim() ?? '';
    final meta = [
      if (entry.createdAt != null)
        dateFormat.format(entry.createdAt!.toLocal()),
      if (userName.isNotEmpty) userName,
    ].join(' · ');

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: HoomiSpacing.sm,
        horizontal: HoomiSpacing.md,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 12,
            height: 12,
            margin: const EdgeInsetsDirectional.only(top: 4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _conditionColor(context, entry.condition),
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  conditionLabel(l10n, entry.condition),
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (notes.isNotEmpty)
                  Text(notes, style: theme.textTheme.bodyMedium),
                if (meta.isNotEmpty)
                  Text(
                    meta,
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
