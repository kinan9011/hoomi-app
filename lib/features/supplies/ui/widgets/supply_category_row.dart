import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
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

    return LayoutBuilder(
      builder: (context, constraints) {
        final showInlineActions = constraints.maxWidth >= 720;

        return Material(
          color: colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
            side: BorderSide(color: colorScheme.outlineVariant),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 76),
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  HoomiSpacing.md,
                  HoomiSpacing.sm,
                  HoomiSpacing.sm,
                  HoomiSpacing.sm,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusMd,
                        ),
                      ),
                      child: Icon(
                        Icons.category_outlined,
                        color: colorScheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            category.name,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (category.description.isNotEmpty) ...[
                            const SizedBox(height: HoomiSpacing.xs),
                            Text(
                              category.description,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.inkSoft,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    if (showInlineActions) ...[
                      IconButton(
                        icon: const Icon(Icons.edit_outlined),
                        tooltip: l10n.pantryCategoryEdit,
                        onPressed: onEdit,
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        tooltip: l10n.pantryCategoryDeleteTitle,
                        color: colors.danger,
                        onPressed: onDelete,
                      ),
                    ] else
                      PopupMenuButton<_CategoryAction>(
                        tooltip: l10n.actions,
                        icon: const Icon(Icons.more_vert),
                        onSelected: (action) {
                          switch (action) {
                            case _CategoryAction.edit:
                              onEdit();
                              break;
                            case _CategoryAction.delete:
                              onDelete();
                              break;
                          }
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            value: _CategoryAction.edit,
                            child: _MenuRow(
                              icon: Icons.edit_outlined,
                              label: l10n.pantryCategoryEdit,
                            ),
                          ),
                          PopupMenuItem(
                            value: _CategoryAction.delete,
                            child: _MenuRow(
                              icon: Icons.delete_outline,
                              label: l10n.pantryCategoryDeleteTitle,
                              color: colors.danger,
                            ),
                          ),
                        ],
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

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.icon, required this.label, this.color});

  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final foreground = color ?? Theme.of(context).colorScheme.onSurface;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Row(
        children: [
          Icon(icon, size: 20, color: foreground),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(label, style: TextStyle(color: foreground)),
          ),
        ],
      ),
    );
  }
}

enum _CategoryAction { edit, delete }
