import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';

class ShoppingTemplateCard extends ConsumerWidget {
  const ShoppingTemplateCard({
    super.key,
    required this.template,
    required this.onUse,
  });

  final ShoppingTemplateOut template;
  final VoidCallback onUse;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final density = ref.watch(appearanceNotifierProvider).density;
    final l10n = AppLocalizations.of(context)!;

    return Semantics(
      label: l10n.semanticsOpenShoppingTemplate,
      button: true,
      child: InkWell(
        onTap: onUse,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Card(
          color: colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          child: Padding(
            padding: EdgeInsets.all(density.cardPad),
            child: Row(
              children: [
                Icon(
                  Icons.receipt_long_outlined,
                  size: 32,
                  color: colors.info,
                ),
                SizedBox(width: density.gap),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        template.name,
                        style: theme.textTheme.titleLarge,
                      ),
                      Text(
                        '${template.itemCount} items',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                FilledButton.tonal(
                  onPressed: onUse,
                  child: const Text('Use template'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
