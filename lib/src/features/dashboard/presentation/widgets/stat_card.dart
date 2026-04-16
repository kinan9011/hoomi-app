import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../theme/hoomi_spacing.dart';

/// A card displaying a single statistic for the dashboard.
///
/// Designed with Material 3 principles and soft shadows.
class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.isCurrency = false,
    this.color,
  });

  /// The title/label of the statistic (e.g., "Total Items").
  final String label;

  /// The numerical value of the statistic.
  final num value;

  /// The icon representing the statistic.
  final IconData icon;

  /// Whether the value should be formatted as currency.
  final bool isCurrency;

  /// Optional override color for the icon. Defaults to theme primary.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final formattedValue = isCurrency
        ? NumberFormat.simpleCurrency(decimalDigits: 0).format(value)
        : NumberFormat.compact().format(value);

    return Card(
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      color: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        side: BorderSide(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          boxShadow: [
            BoxShadow(
              color: theme.shadowColor.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(HoomiSpacing.xs),
                  decoration: BoxDecoration(
                    color: (color ?? theme.colorScheme.primary).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
                  ),
                  child: Icon(
                    icon,
                    color: color ?? theme.colorScheme.primary,
                    size: 18,
                  ),
                ),
                Expanded(
                  child: Text(
                    label,
                    textAlign: TextAlign.right,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              formattedValue,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
