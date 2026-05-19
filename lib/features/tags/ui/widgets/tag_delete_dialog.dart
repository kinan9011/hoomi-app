import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';

/// Thin callsite helper for tag deletion confirmation.
///
/// Replaces the old AlertDialog-based StatelessWidget with a Material 3
/// bottom sheet using [ConfirmDeleteSheet].
class TagDeleteDialog {
  const TagDeleteDialog._();

  static Future<void> show(
    BuildContext context, {
    required String tagName,
    int? itemCount,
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
        title: 'Delete tag?',
        description:
            'This will remove the tag from all items it has been applied to.',
        onConfirm: onConfirm,
        destructiveLabel: 'Delete',
        keepLabel: 'Keep tag',
      ),
    );
  }
}
