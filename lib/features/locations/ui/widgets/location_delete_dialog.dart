import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';

/// Thin callsite helper for location deletion confirmation.
///
/// Replaces the old AlertDialog-based StatelessWidget with a Material 3
/// bottom sheet using [ConfirmDeleteSheet].
class LocationDeleteDialog {
  const LocationDeleteDialog._();

  static Future<void> show(
    BuildContext context, {
    required String locationName,
    required int childCount,
    required int itemCount,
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
        title: 'Delete location?',
        description:
            'This will permanently remove the location. Items inside will not be deleted.',
        onConfirm: onConfirm,
        destructiveLabel: 'Delete',
        keepLabel: 'Keep location',
      ),
    );
  }
}
