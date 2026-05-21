import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../models/shopping_models.dart';

enum _AisleAction { edit, delete }

class ShoppingAisleRow extends StatelessWidget {
  const ShoppingAisleRow({
    super.key,
    required this.aisle,
    required this.onEdit,
    required this.onDelete,
  });

  final AisleOut aisle;
  final VoidCallback onEdit;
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
        'Order: ${aisle.order}',
        style: theme.textTheme.bodySmall?.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: colors.inkMuted,
        ),
      ),
      trailing: PopupMenuButton<_AisleAction>(
        itemBuilder: (_) => [
          const PopupMenuItem(
            value: _AisleAction.edit,
            child: Text('Edit'),
          ),
          PopupMenuItem(
            value: _AisleAction.delete,
            child: Text(
              'Delete',
              style: TextStyle(color: colors.danger),
            ),
          ),
        ],
        onSelected: (action) {
          if (action == _AisleAction.edit) onEdit();
          if (action == _AisleAction.delete) onDelete();
        },
      ),
    );
  }
}
