import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({
    super.key,
    this.firstName,
    this.trailing, // NEW: Optional trailing widget for future-proofing
  });

  final String? firstName;

  /// An optional widget to display on the right side (e.g., an Avatar or Notification Bell).
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    // Improved safety: Check for empty strings as well as nulls
    final bool hasName = firstName != null && firstName!.trim().isNotEmpty;
    final greeting = hasName
        ? l10n.dashboardGreetingWithUser(firstName!)
        : l10n.dashboardGreetingWithoutUser;

    // Grouping the texts into one cohesive semantic label for screen readers
    final semanticLabel = '${l10n.dashboardWelcomeBack}. $greeting. ${l10n.dashboardHomeInventory}.';

    return Semantics(
      container: true,
      label: semanticLabel,
      excludeSemantics: true, // Prevents reading children individually
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Expanded ensures the text doesn't push the trailing widget off-screen
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.dashboardWelcomeBack,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  greeting,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    // Optional UI tweak: Greetings often look better slightly bolder
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2, // Allow wrapping for long names, but cap at 2 lines
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  l10n.dashboardHomeInventory,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // Render the trailing widget if provided (e.g., Profile Picture)
          if (trailing != null) ...[
            // Using a fallback spacing just in case HoomiSpacing.md isn't defined,
            // adjust the spacing constant as needed for your design system.
            const SizedBox(width: 16.0),
            trailing!,
          ],
        ],
      ),
    );
  }
}