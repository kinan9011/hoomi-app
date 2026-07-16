import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../models/shopping_models.dart';

class ShoppingAisleRow extends StatelessWidget {
  const ShoppingAisleRow({
    super.key,
    required this.aisle,
    required this.onMoveUp,
    required this.onMoveDown,
    required this.onDelete,
  });

  final StoreAisle aisle;
  final VoidCallback onMoveUp;
  final VoidCallback onMoveDown;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);

    return ListTile(
      leading: Container(
        width: 4,
        height: 40,
        color: colors.accent,
      ),
      title: Text(
        aisle.name,
        style: theme.textTheme.titleLarge?.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        'Position ${aisle.position + 1}',
        style: theme.textTheme.bodySmall?.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: colors.inkMuted,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_upward),
            tooltip: 'Move up',
            onPressed: onMoveUp,
          ),
          IconButton(
            icon: const Icon(Icons.arrow_downward),
            tooltip: 'Move down',
            onPressed: onMoveDown,
          ),
          IconButton(
            icon: Icon(Icons.delete_outline, color: colors.danger),
            tooltip: 'Delete',
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}