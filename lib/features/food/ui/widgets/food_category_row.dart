import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/food_models.dart';

/// One category in the categories list: icon, name, description, item
/// count and edit/delete actions (inline on wide rows, a menu on phones).
///
/// Built from a plain Row rather than a ListTile so the name always keeps
/// the remaining width and wraps by word, never letter by letter.
class FoodCategoryRow extends StatelessWidget {
  const FoodCategoryRow({
    super.key,
    required this.category,
    required this.onEdit,
    required this.onDelete,
    this.onTap,
  });

  final FoodCategoryOut category;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0);
    final hasDescription = category.description.trim().isNotEmpty;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      color: colorScheme.surface,
      child: InkWell(
        onTap: onTap,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final inlineActions = constraints.maxWidth > 600 * scale;
            return Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.xs,
                HoomiSpacing.sm,
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: colorScheme.primaryContainer,
                    foregroundColor: colorScheme.onPrimaryContainer,
                    child: const Icon(Icons.category_outlined),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          category.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (hasDescription) ...[
                          const SizedBox(height: 2),
                          Text(
                            category.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodySmall?.copyWith(
                              color: colors.inkSoft,
                            ),
                          ),
                        ],
                        const SizedBox(height: 2),
                        Text(
                          l10n.foodByLocationItemCount(category.itemCount),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelSmall?.copyWith(
                            color: colors.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (inlineActions) ...[
                    IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      tooltip: l10n.foodCategoryEdit,
                      onPressed: onEdit,
                      color: colorScheme.primary,
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: l10n.foodCategoryDelete,
                      onPressed: onDelete,
                      color: colors.danger,
                    ),
                  ] else
                    PopupMenuButton<_CategoryAction>(
                      tooltip: l10n.actions,
                      icon: const Icon(Icons.more_vert),
                      onSelected: (action) => switch (action) {
                        _CategoryAction.edit => onEdit(),
                        _CategoryAction.delete => onDelete(),
                      },
                      itemBuilder: (_) => [
                        PopupMenuItem(
                          value: _CategoryAction.edit,
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.edit_outlined),
                            title: Text(l10n.foodCategoryEdit),
                          ),
                        ),
                        PopupMenuItem(
                          value: _CategoryAction.delete,
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              Icons.delete_outline,
                              color: colors.danger,
                            ),
                            title: Text(
                              l10n.foodCategoryDelete,
                              style: TextStyle(color: colors.danger),
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

enum _CategoryAction { edit, delete }
