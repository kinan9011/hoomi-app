import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';

class DashboardInlineError extends StatelessWidget {
  const DashboardInlineError({
    super.key,
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        // Added a subtle border for sharper UI definition
        border: Border.all(color: colorScheme.error.withOpacity(0.3), width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.error_outline,
            color: colorScheme
                .error, // Using pure error color for the icon to make it pop
            size:
                24, // Explicit size ensures consistency across different devices
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onErrorContainer,
                    height:
                        1.4, // Improved line height for multi-line backend errors
                  ),
                ),
                const SizedBox(
                  height: HoomiSpacing.xs,
                ), // Slightly tighter spacing here
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: onRetry,
                    icon: const Icon(
                      Icons.refresh,
                      size: 18,
                    ), // Scaled down the icon slightly
                    label: Text(retryLabel),
                    style: TextButton.styleFrom(
                      foregroundColor:
                          colorScheme.error, // Fixes contrast/clash issues
                      visualDensity: VisualDensity
                          .compact, // Removes bulky default button padding
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.sm,
                        vertical: 0,
                      ),
                    ),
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
