import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({
    super.key,
    this.firstName,
    required this.onRefresh,
    required this.isRefreshing,
  });

  final String? firstName;
  final Future<void> Function() onRefresh;
  final bool isRefreshing;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final greeting = firstName == null
        ? l10n.dashboardGreetingWithoutUser
        : l10n.dashboardGreetingWithUser(firstName!);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.dashboardWelcomeBack,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(greeting, style: theme.textTheme.headlineMedium),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                l10n.dashboardHomeInventory,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: isRefreshing
              ? l10n.dashboardRefreshing
              : l10n.dashboardRefresh,
          onPressed: isRefreshing ? null : onRefresh,
          icon: const Icon(Icons.refresh),
        ),
      ],
    );
  }
}
