import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';

class ShoppingAisleRow extends StatelessWidget {
  const ShoppingAisleRow({
    super.key,
    required this.aisle,
    required this.onDelete,
  });

  final StoreAisle aisle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
      leading: ReorderableDragStartListener(
        index: aisle.position,
        child: Container(
          padding: const EdgeInsets.only(right: 8.0),
          child: Icon(Icons.drag_indicator, color: colors.inkMuted),
        ),
      ),
      title: Text(
        aisle.name,
        style: theme.textTheme.titleLarge?.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        l10n.shoppingAislePositionLabel(aisle.position + 1),
        style: theme.textTheme.bodySmall?.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: colors.inkMuted,
        ),
      ),
      trailing: IconButton(
        icon: Icon(Icons.delete_outline, color: colors.danger),
        tooltip: l10n.shoppingDelete,
        onPressed: onDelete,
      ),
    );
  }
}
