import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/generated/manifest.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/shimmer_box.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/dashboard_controller.dart'
    show DashboardSection, DashboardSectionStatus;
import '../../models/analytics_models.dart';

/// Standalone card (NOT using AnalyticsSectionShell) that shows the count of
/// currently lent items and a "View all" FilledButton.
class AnalyticsLentCard extends StatelessWidget {
  const AnalyticsLentCard({
    super.key,
    required this.section,
    required this.title,
  });

  final DashboardSection<ActiveLendingResponse> section;
  final String title;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final isLoading =
        section.status == DashboardSectionStatus.initial ||
        section.status == DashboardSectionStatus.loading;
    final isFailure = section.isFailure;
    final count = section.data?.count ?? 0;

    return HoomiCard(
      style: HoomiCardStyle.elevated,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleMedium),
                const SizedBox(height: HoomiSpacing.xs),
                if (isLoading)
                  ShimmerBox(
                    baseColor: colorScheme.outlineVariant,
                    highlightColor: colorScheme.surface,
                    child: Container(
                      width: 60,
                      height: 32,
                      decoration: BoxDecoration(
                        color: colorScheme.outlineVariant,
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusXs,
                        ),
                      ),
                    ),
                  )
                else if (isFailure)
                  Icon(Icons.error_outline, color: colorScheme.error)
                else
                  Text('$count', style: theme.textTheme.displayLarge),
              ],
            ),
          ),
          if (!isLoading && !isFailure && count > 0)
            FilledButton.tonal(
              onPressed: () =>
                  _showLentSheet(context, section.data!.items, l10n),
              child: Text(l10n.analyticsViewAllLent),
            ),
        ],
      ),
    );
  }

  /// The items list has no `lendingStatus` query param to filter by, so
  /// "view all" opens a sheet of the lent items themselves rather than a
  /// (non-existent) filtered items route.
  void _showLentSheet(
    BuildContext context,
    List<LendingSummary> items,
    AppLocalizations l10n,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        final locale = Localizations.localeOf(context).toString();
        final dateFormat = DateFormat.yMMMd(locale);
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.all(HoomiSpacing.md),
            children: [
              Text(
                l10n.analyticsViewAllLent,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              for (final item in items)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(item.borrowerName),
                  subtitle: item.expectedReturnDate != null
                      ? Text(dateFormat.format(item.expectedReturnDate!))
                      : null,
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).pop();
                    context.push(Routes.itemsLending_(id: item.itemId));
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}
