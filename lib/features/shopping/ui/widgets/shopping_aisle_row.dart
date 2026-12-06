import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';

class ShoppingAisleRow extends StatelessWidget {
  const ShoppingAisleRow({
    super.key,
    required this.aisle,
    required this.onDelete,
    this.reorderIndex,
    this.reorderEnabled = true,
    this.deleteEnabled = true,
  });

  final StoreAisle aisle;
  final VoidCallback onDelete;
  final int? reorderIndex;
  final bool reorderEnabled;
  final bool deleteEnabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final index = reorderIndex ?? aisle.position;

    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: HoomiSpacing.xs),
      child: Material(
        color: colors.surfaceAlt.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 64),
          child: Row(
            children: [
              ReorderableDragStartListener(
                index: index,
                enabled: reorderEnabled,
                child: Semantics(
                  label: l10n.shoppingAisleReorderHandle(aisle.name),
                  enabled: reorderEnabled,
                  child: SizedBox(
                    width: 48,
                    height: 48,
                    child: Icon(
                      Icons.drag_indicator,
                      color: reorderEnabled ? colors.inkMuted : colors.inkSoft,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    vertical: HoomiSpacing.sm,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        aisle.name,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.shoppingAislePositionLabel(index + 1),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              IconButton(
                icon: Icon(
                  Icons.delete_outline,
                  color: deleteEnabled ? colors.danger : colors.inkSoft,
                ),
                tooltip: l10n.shoppingDelete,
                onPressed: deleteEnabled ? onDelete : null,
              ),
              const SizedBox(width: HoomiSpacing.xs),
            ],
          ),
        ),
      ),
    );
  }
}
