import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/dashboard_controller.dart';
import '../../models/dashboard_models.dart';

class RecentItemsSection extends StatelessWidget {
  const RecentItemsSection({
    super.key,
    required this.section,
    required this.onRetry,
    this.onOpenItem,
    this.onSeeAll,
    this.onAddItem,
  });

  final DashboardSection<List<RecentDashboardItem>> section;
  final VoidCallback onRetry;
  final ValueChanged<String>? onOpenItem;
  final VoidCallback? onSeeAll;

  /// First-run shortcut shown in the empty state.
  final VoidCallback? onAddItem;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final isTrulyEmpty =
        section.status == DashboardSectionStatus.empty ||
        (section.data != null && section.data!.isEmpty);

    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiOneUi.internalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            label: l10n.dashboardRecentItems,
            actionLabel: onSeeAll != null ? l10n.dashboardSeeAll : null,
            onAction: onSeeAll,
          ),

          if (isTrulyEmpty)
            EmptyStateView(
              icon: Icons.inventory_2_outlined,
              title: l10n.dashboardRecentEmptyTitle,
              subtitle: l10n.dashboardRecentEmptyBody,
              action: onAddItem == null
                  ? null
                  : FilledButton.icon(
                      onPressed: onAddItem,
                      icon: const Icon(Icons.add),
                      label: Text(l10n.quickCreateItem),
                    ),
            )
          else if (section.isFailure && !section.hasData)
            HoomiInlineErrorBanner(
              message: l10n.dashboardRecentError,
              retryLabel: l10n.dashboardRecentRetry,
              onRetry: onRetry,
            )
          else if (section.hasData && section.data != null)
            _RecentItemsList(
              // The dashboard shows a glimpse; "See all" opens the list.
              items: section.data!.take(5).toList(),
              onOpenItem: onOpenItem,
            )
          else
            const Padding(
              padding: EdgeInsets.symmetric(vertical: HoomiSpacing.xl),
              child: LoadingView(),
            ),

          // If we have cached data but the background refresh failed
          if (section.isFailure && section.hasData) ...[
            const SizedBox(height: HoomiSpacing.md),
            HoomiInlineErrorBanner(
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
          if (index > 0) const Divider(height: 1, thickness: 1),

          MergeSemantics(
            child: Semantics(
              hint: l10n.semanticsOpenRecentItem,
              child: Material(
                type: MaterialType.transparency,
                child: InkWell(
                  borderRadius: BorderRadius.circular(
                    HoomiOneUi.compactThumbnailRadius,
                  ),
                  onTap: onOpenItem == null
                      ? null
                      : () => onOpenItem!(items[index].id),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: HoomiSpacing.md,
                      horizontal: HoomiSpacing.xs,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(
                              HoomiOneUi.compactThumbnailRadius,
                            ),
                          ),
                          child: Icon(
                            Icons.inventory_2_outlined,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                items[index].name,
                                style: theme.textTheme.titleMedium,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: HoomiSpacing.xs),
                              if (items[index].location?.name
                                  case final location?)
                                Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: HoomiSpacing.xs,
                                  ),
                                  child: Text(
                                    location,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              Text(
                                dateFormat.format(
                                  items[index].createdAt.toLocal(),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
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
              ),
            ),
          ),
        ],
      ],
    );
  }
}
