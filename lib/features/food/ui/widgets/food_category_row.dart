import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/food_models.dart';

class FoodCategoryRow extends StatelessWidget {
  const FoodCategoryRow({
    super.key,
    required this.category,
    required this.onEdit,
    required this.onDelete,
  });

  final FoodCategoryOut category;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return ListTile(
      title: Text(category.name, style: textTheme.titleMedium),
      subtitle: category.description.isNotEmpty
          ? Text(
              category.description,
              style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            )
          : null,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 6,
              vertical: 2,
            ),
            decoration: BoxDecoration(
              color: colors.surfaceAlt,
              borderRadius:
                  BorderRadius.circular(HoomiSpacing.radiusFull),
            ),
            child: Text(
              '${category.itemCount}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          PopupMenuButton<_CategoryAction>(
            onSelected: (action) {
              switch (action) {
                case _CategoryAction.edit:
                  onEdit();
                case _CategoryAction.delete:
                  onDelete();
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: _CategoryAction.edit,
                child: ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  title: Text(l10n.foodCategoryEdit),
                  dense: true,
                ),
              ),
              PopupMenuItem(
                value: _CategoryAction.delete,
                child: ListTile(
                  leading: Icon(Icons.delete_outline, color: colors.danger),
                  title: Text(
                    l10n.foodCategoryDelete,
                    style: TextStyle(color: colors.danger),
                  ),
                  dense: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

enum _CategoryAction { edit, delete }
