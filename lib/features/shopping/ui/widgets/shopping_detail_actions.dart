import 'package:flutter/material.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';

/// List-level actions offered on the shopping list detail screen.
enum ShoppingDetailAction {
  complete,
  edit,
  archive,
  restore,
  saveAsTemplate,
  syncNewItems,
  share,
  delete,
}

/// The actions that make sense for [list] in its current lifecycle state.
List<ShoppingDetailAction> shoppingDetailActionsFor(ShoppingListOut? list) {
  if (list == null) return const [];
  final isActive = list.status == ShoppingListStatus.active;
  final isCompleted = list.status == ShoppingListStatus.completed;
  return [
    if (isActive) ShoppingDetailAction.complete,
    if (isActive) ShoppingDetailAction.edit,
    if (isActive) ShoppingDetailAction.saveAsTemplate,
    if (list.sourceTemplateId != null && (isActive || isCompleted))
      ShoppingDetailAction.syncNewItems,
    ShoppingDetailAction.share,
    if (isActive || isCompleted)
      ShoppingDetailAction.archive
    else
      ShoppingDetailAction.restore,
    ShoppingDetailAction.delete,
  ];
}

String shoppingDetailActionLabel(
  AppLocalizations l10n,
  ShoppingDetailAction action,
) {
  return switch (action) {
    ShoppingDetailAction.complete => l10n.shoppingCompleteListAction,
    ShoppingDetailAction.edit => l10n.shoppingEditListAction,
    ShoppingDetailAction.archive => l10n.shoppingArchiveAction,
    ShoppingDetailAction.restore => l10n.shoppingRestoreListAction,
    ShoppingDetailAction.saveAsTemplate => l10n.shoppingSaveAsTemplate,
    ShoppingDetailAction.syncNewItems => l10n.shoppingSyncToTemplate,
    ShoppingDetailAction.share => l10n.shoppingShareHeading,
    ShoppingDetailAction.delete => l10n.shoppingDeleteListAction,
  };
}

IconData shoppingDetailActionIcon(ShoppingDetailAction action) {
  return switch (action) {
    ShoppingDetailAction.complete => Icons.task_alt_outlined,
    ShoppingDetailAction.edit => Icons.edit_outlined,
    ShoppingDetailAction.archive => Icons.archive_outlined,
    ShoppingDetailAction.restore => Icons.unarchive_outlined,
    ShoppingDetailAction.saveAsTemplate => Icons.bookmark_add_outlined,
    ShoppingDetailAction.syncNewItems => Icons.sync,
    ShoppingDetailAction.share => Icons.share_outlined,
    ShoppingDetailAction.delete => Icons.delete_outline,
  };
}

/// Overflow menu ("more actions") used in the compact AppBar.
class ShoppingDetailActionsMenu extends StatelessWidget {
  const ShoppingDetailActionsMenu({
    super.key,
    required this.actions,
    required this.enabled,
    required this.onSelected,
  });

  final List<ShoppingDetailAction> actions;
  final bool enabled;
  final ValueChanged<ShoppingDetailAction> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final error = Theme.of(context).colorScheme.error;
    return PopupMenuButton<ShoppingDetailAction>(
      tooltip: l10n.shoppingMoreActions,
      enabled: enabled && actions.isNotEmpty,
      onSelected: onSelected,
      itemBuilder: (_) => [
        for (final action in actions) ...[
          if (action == ShoppingDetailAction.delete) const PopupMenuDivider(),
          PopupMenuItem(
            value: action,
            child: Row(
              children: [
                Icon(
                  shoppingDetailActionIcon(action),
                  color: action == ShoppingDetailAction.delete ? error : null,
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: Text(
                    shoppingDetailActionLabel(l10n, action),
                    style: action == ShoppingDetailAction.delete
                        ? TextStyle(color: error)
                        : null,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Full-width action button used by the overview pane on wide layouts.
class ShoppingDetailActionButton extends StatelessWidget {
  const ShoppingDetailActionButton({
    super.key,
    required this.action,
    required this.busy,
    required this.enabled,
    required this.onPressed,
  });

  final ShoppingDetailAction action;
  final bool busy;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final icon = busy
        ? const SizedBox.square(
            dimension: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : Icon(shoppingDetailActionIcon(action));
    final label = Text(shoppingDetailActionLabel(l10n, action));
    final onTap = enabled ? onPressed : null;

    if (action == ShoppingDetailAction.complete) {
      return FilledButton.tonalIcon(onPressed: onTap, icon: icon, label: label);
    }
    return OutlinedButton.icon(
      style: action == ShoppingDetailAction.delete
          ? OutlinedButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            )
          : null,
      onPressed: onTap,
      icon: icon,
      label: label,
    );
  }
}
