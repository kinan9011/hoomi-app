import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/dashboard_controller.dart';
import '../../models/dashboard_models.dart';
import 'dashboard_inline_error.dart';

class RecentItemsSection extends StatelessWidget {
  const RecentItemsSection({
    super.key,
    required this.section,
    required this.onRetry,
    this.onOpenItem,
    this.onSeeAll,
  });

  final DashboardSection<List<RecentDashboardItem>> section;
  final VoidCallback onRetry;
  final ValueChanged<String>? onOpenItem;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            label: 'Recent Items',
            actionLabel: onSeeAll != null ? 'See All' : null,
            onAction: onSeeAll,
          ),
          if (section.status == DashboardSectionStatus.empty)
            EmptyStateView(
              icon: Icons.inventory_2_outlined,
              title: l10n.dashboardRecentEmptyTitle,
              subtitle: l10n.dashboardRecentEmptyBody,
            )
          else if (section.isFailure && !section.hasData)
            DashboardInlineError(
              message: l10n.dashboardRecentError,
              retryLabel: l10n.dashboardRecentRetry,
              onRetry: onRetry,
            )
          else if (section.data != null)
            _RecentItemsList(items: section.data!, onOpenItem: onOpenItem)
          else
            Text(
              l10n.dashboardLoading,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          if (section.isFailure && section.hasData) ...[
            const SizedBox(height: HoomiSpacing.md),
            DashboardInlineError(
              message: l10n.dashboardRecentError,
              retryLabel: l10n.dashboardRecentRetry,
              onRetry: onRetry,
            ),
          ],
        ],
      ),
    );
  }
}

class _RecentItemsList extends StatelessWidget {
  const _RecentItemsList({required this.items, this.onOpenItem});

  final List<RecentDashboardItem> items;
  final ValueChanged<String>? onOpenItem;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.yMMMd(locale);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        for (var index = 0; index < items.length; index++) ...[
          if (index > 0) const Divider(height: HoomiSpacing.lg),
          Semantics(
            label: l10n.semanticsOpenRecentItem,
            button: true,
            child: InkWell(
              onTap: onOpenItem == null ? null : () => onOpenItem!(items[index].id),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                    ),
                    child: const Icon(Icons.inventory_2_outlined),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(items[index].name, style: theme.textTheme.titleMedium),
                        const SizedBox(height: HoomiSpacing.xs),
                        if (items[index].location?.name case final location?)
                          Text(
                            location,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        const SizedBox(height: HoomiSpacing.xs),
                        Text(
                          dateFormat.format(items[index].createdAt),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
