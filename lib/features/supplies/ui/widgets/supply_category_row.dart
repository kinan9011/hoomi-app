import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/supplies_models.dart';

class SupplyCategoryRow extends StatelessWidget {
  const SupplyCategoryRow({
    super.key,
    required this.category,
    required this.onEdit,
    required this.onDelete,
    this.onTap,
  });

  final SupplyCategoryOut category;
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

    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth > 600;

        return Card(
          elevation: 0,
          margin: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.xs,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
            side: BorderSide(
              color: colorScheme.outlineVariant.withOpacity(0.5),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          color: colorScheme.surface,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: colorScheme.primaryContainer,
                  foregroundColor: colorScheme.onPrimaryContainer,
                  child: const Icon(Icons.category_outlined),
                ),
                title: Text(
                  category.name,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: category.description.isNotEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(top: HoomiSpacing.xs),
                        child: Text(
                          category.description,
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.inkSoft,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      )
                    : null,
                trailing: isDesktop
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit_outlined),
                            tooltip: l10n.pantryCategoryEdit,
                            onPressed: onEdit,
                            style: IconButton.styleFrom(
                              foregroundColor: colorScheme.primary,
                            ),
                          ),
                          const SizedBox(width: HoomiSpacing.sm),
                          IconButton(
                            icon: const Icon(Icons.delete_outline),
                            tooltip: l10n.pantryCategoryDeleteTitle,
                            onPressed: onDelete,
                            style: IconButton.styleFrom(
                              foregroundColor: colors.danger,
                            ),
                          ),
                        ],
                      )
                    : PopupMenuButton<_CategoryAction>(
                        icon: const Icon(Icons.more_vert),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            HoomiSpacing.radiusMd,
                          ),
                        ),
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
                            child: Row(
                              children: [
                                Icon(
                                  Icons.edit_outlined,
                                  size: 20,
                                  color: colorScheme.onSurface,
                                ),
                                const SizedBox(width: HoomiSpacing.sm),
                                Text(l10n.pantryCategoryEdit),
                              ],
                            ),
                          ),
                          PopupMenuItem(
                            value: _CategoryAction.delete,
                            child: Row(
                              children: [
                                Icon(
                                  Icons.delete_outline,
                                  size: 20,
                                  color: colors.danger,
                                ),
                                const SizedBox(width: HoomiSpacing.sm),
                                Text(
                                  l10n.pantryCategoryDeleteTitle,
                                  style: TextStyle(color: colors.danger),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        );
      },
    );
  }
}

enum _CategoryAction { edit, delete }
