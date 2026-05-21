import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../models/shopping_models.dart';

class ShoppingStoreCard extends StatelessWidget {
  const ShoppingStoreCard({
    super.key,
    required this.store,
    required this.onTap,
  });

  final StoreOut store;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);

    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        radius: 22,
        backgroundColor: colors.surfaceAlt,
        child: Text(
          store.name.isNotEmpty ? store.name[0].toUpperCase() : '?',
          style: theme.textTheme.titleLarge?.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: colors.accentInk,
          ),
        ),
      ),
      title: Text(
        store.name,
        style: theme.textTheme.titleLarge?.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        '${store.aisleCount ?? 0} aisles',
        style: theme.textTheme.bodySmall?.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w400,
        ),
      ),
      trailing: Icon(Icons.chevron_right, color: colors.inkMuted),
    );
  }
}
