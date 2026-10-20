import 'package:flutter/material.dart';

import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../l10n/app_localizations.dart';

/// Confirmation sheet for deleting an item. The backend soft-deletes into the
/// trash (`DELETE /items/{id}` → `SoftDelete`), so the copy says so and the
/// caller offers Undo.
class ItemDeleteDialog {
  const ItemDeleteDialog._();

  static Future<void> show(
    BuildContext context, {
    required String itemName,
    required VoidCallback onConfirm,
  }) {
    final l10n = AppLocalizations.of(context)!;
    // Glass sheet colour + radius come from the theme's bottomSheetTheme.
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.deleteItemTitle(itemName),
        description: l10n.itemDetailDeleteBody,
        onConfirm: onConfirm,
        destructiveLabel: l10n.itemDetailDeleteConfirm,
        keepLabel: l10n.itemDetailDeleteKeep,
      ),
    );
  }
}
