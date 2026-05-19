import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';

/// Thin callsite helper for item deletion confirmation.
///
/// Replaces the old AlertDialog-based StatelessWidget with a Material 3
/// bottom sheet using [ConfirmDeleteSheet].
class ItemDeleteDialog {
  const ItemDeleteDialog._();

  static Future<void> show(
    BuildContext context, {
    required String itemName,
    required VoidCallback onConfirm,
  }) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: 'Delete item?',
        description:
            'This will permanently remove the item and all its data.',
        onConfirm: onConfirm,
        destructiveLabel: 'Delete',
        keepLabel: 'Keep item',
      ),
    );
  }
}
