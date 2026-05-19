import 'package:flutter/material.dart';

import '../theme/hoomi_colors.dart';
import '../theme/hoomi_spacing.dart';

/// Reusable bottom sheet widget for destructive confirmation actions.
///
/// Usage:
/// ```dart
/// showModalBottomSheet<void>(
///   context: context,
///   shape: RoundedRectangleBorder(
///     borderRadius: BorderRadius.vertical(
///       top: Radius.circular(HoomiSpacing.radiusXl),
///     ),
///   ),
///   builder: (_) => ConfirmDeleteSheet(
///     icon: Icons.delete_outline,
///     title: 'Delete item?',
///     description: 'This will permanently remove the item.',
///     onConfirm: () => controller.delete(),
///   ),
/// );
/// ```
class ConfirmDeleteSheet extends StatelessWidget {
  const ConfirmDeleteSheet({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.onConfirm,
    this.destructiveLabel = 'Delete',
    this.keepLabel = 'Keep item',
  });

  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onConfirm;
  final String destructiveLabel;
  final String keepLabel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            width: 32,
            height: 4,
            margin: const EdgeInsets.only(bottom: HoomiSpacing.sm),
            decoration: BoxDecoration(
              color: colors.outlineVariant,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Icon container
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: colors.danger.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              size: 28,
              color: colors.danger,
            ),
          ),

          // Title
          Padding(
            padding: const EdgeInsets.only(top: HoomiSpacing.md),
            child: Text(
              title,
              style: textTheme.titleLarge?.copyWith(color: colors.onSurface),
              textAlign: TextAlign.center,
            ),
          ),

          // Description
          Padding(
            padding: const EdgeInsets.only(top: HoomiSpacing.sm),
            child: Text(
              description,
              style: textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          // Button column
          Padding(
            padding: const EdgeInsets.only(top: HoomiSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Destructive button
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.danger,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                      onConfirm();
                    },
                    child: Text(destructiveLabel),
                  ),
                ),

                const SizedBox(height: HoomiSpacing.sm),

                // Keep button
                SizedBox(
                  height: 48,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      foregroundColor: colors.onSurfaceVariant,
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(keepLabel),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
