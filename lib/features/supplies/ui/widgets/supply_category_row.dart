import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../models/supplies_models.dart';
import 'supplies_one_ui.dart';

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
    final colorScheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final showInlineActions =
            constraints.maxWidth >= 720 && !SuppliesOneUi.isLargeText(context);

        return Material(
          color: colorScheme.surface,
          child: InkWell(
            onTap: onTap,
            child: Column(
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 80),
                  child: Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      SuppliesOneUi.internalPadding,
                      12,
                      8,
                      12,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(
                              SuppliesOneUi.compactThumbnailRadius,
                            ),
                          ),
                          child: Icon(
                            Icons.category_outlined,
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                category.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: SuppliesOneUi.mainList(context),
                              ),
                              if (category.description.isNotEmpty) ...[
                                const SizedBox(height: 4),
                                Text(
                                  category.description,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: SuppliesOneUi.subList(context)
                                      ?.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (showInlineActions) ...[
                          IconButton(
                            tooltip: l10n.pantryCategoryEdit,
                            onPressed: onEdit,
                            icon: const Icon(Icons.edit_outlined),
                          ),
                          IconButton(
                            tooltip: l10n.pantryCategoryDeleteTitle,
                            onPressed: onDelete,
                            color: colorScheme.error,
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ] else
                          PopupMenuButton<_CategoryAction>(
                            tooltip: l10n.actions,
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
                                  color: colorScheme.error,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
                Divider(
                  height: 1,
                  indent: 80,
                  color: colorScheme.outlineVariant,
                ),
              ],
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
      constraints: const BoxConstraints(
        minHeight: SuppliesOneUi.minimumTouchTarget,
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: foreground),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: SuppliesOneUi.body(context)?.copyWith(color: foreground),
            ),
          ),
        ],
      ),
    );
  }
}

enum _CategoryAction { edit, delete }
