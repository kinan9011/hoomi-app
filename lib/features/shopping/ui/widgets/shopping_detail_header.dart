import 'package:flutter/material.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_sse_indicator.dart';

/// Summary block under the AppBar: description, lifecycle status, check
/// progress and the live-sync indicator. The list name lives in the AppBar.
class ShoppingDetailHeader extends StatelessWidget {
  const ShoppingDetailHeader({
    super.key,
    required this.list,
    required this.isSseConnected,
    required this.connectedUsers,
  });

  final ShoppingListOut? list;
  final bool isSseConnected;
  final int connectedUsers;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final list = this.list;
    final progress = list == null || list.itemCount == 0
        ? 0.0
        : (list.checkedCount / list.itemCount).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.sm,
        HoomiSpacing.md,
        HoomiSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (list != null && list.description.isNotEmpty) ...[
            Text(
              list.description,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
          ],
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (list != null)
                Chip(
                  avatar: Icon(_statusIcon(list.status), size: 18),
                  label: Text(_statusLabel(l10n, list.status)),
                  visualDensity: VisualDensity.compact,
                ),
              if (list != null)
                Chip(
                  avatar: const Icon(Icons.checklist_outlined, size: 18),
                  label: Text(
                    l10n.shoppingHeaderCheckedCount(
                      list.checkedCount,
                      list.itemCount,
                    ),
                  ),
                  visualDensity: VisualDensity.compact,
                ),
              ShoppingSSEIndicator(
                isSseConnected: isSseConnected,
                connectedUsers: connectedUsers,
              ),
            ],
          ),
          if (list != null && list.itemCount > 0) ...[
            const SizedBox(height: HoomiSpacing.sm),
            ExcludeSemantics(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: theme.colorScheme.surfaceContainerHighest,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  static IconData _statusIcon(ShoppingListStatus status) => switch (status) {
    ShoppingListStatus.active => Icons.radio_button_checked,
    ShoppingListStatus.completed => Icons.task_alt,
    ShoppingListStatus.archived => Icons.archive_outlined,
  };

  static String _statusLabel(
    AppLocalizations l10n,
    ShoppingListStatus status,
  ) => switch (status) {
    ShoppingListStatus.active => l10n.shoppingListTabActive,
    ShoppingListStatus.completed => l10n.shoppingListTabCompleted,
    ShoppingListStatus.archived => l10n.shoppingListTabArchived,
  };
}
