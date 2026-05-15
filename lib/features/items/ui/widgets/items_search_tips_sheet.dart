import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

class ItemsSearchTipsSheet extends StatelessWidget {
  const ItemsSearchTipsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        0,
        HoomiSpacing.sm,
        0,
        MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 32,
              height: 4,
              margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurfaceVariant.withAlpha(80),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.itemsSearchTipsTitle,
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: HoomiSpacing.md),
                _TipRow(
                  icon: Icons.search,
                  label: l10n.itemsSearchTipsKeyword,
                ),
                _TipRow(
                  icon: Icons.filter_list,
                  label: l10n.itemsSearchTipsFilter,
                ),
                _TipRow(
                  icon: Icons.tag,
                  label: l10n.itemsSearchTipsAssetId,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TipRow extends StatelessWidget {
  const _TipRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
      child: Row(
        children: [
          Icon(icon, size: 18, color: theme.colorScheme.primary),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(label, style: theme.textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}
