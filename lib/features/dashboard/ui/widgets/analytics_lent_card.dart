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
import 'dashboard_inline_error.dart';

/// Standalone card (NOT using AnalyticsSectionShell) that shows the count of
/// currently lent items and a "View all" button.
class AnalyticsLentCard extends StatelessWidget {
  const AnalyticsLentCard({
    super.key,
    required this.section,
    required this.title,
    this.onRetry,
  });

  final DashboardSection<ActiveLendingResponse> section;
  final String title;

  /// Reloads the section after a failure. Without it the error has no action.
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final isLoading =
        !section.hasData &&
        (section.status == DashboardSectionStatus.initial ||
            section.status == DashboardSectionStatus.loading);
    final isFailure = section.isFailure && !section.hasData;
    final count = section.data?.count ?? 0;
    final items = section.data?.items ?? const <LendingSummary>[];

    final Widget body;
    if (isLoading) {
      body = ShimmerBox(
        baseColor: colorScheme.outlineVariant,
        highlightColor: colorScheme.surface,
        child: Container(
          width: 60,
          height: 40,
          decoration: BoxDecoration(
            color: colorScheme.outlineVariant,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
          ),
        ),
      );
    } else if (isFailure) {
      body = onRetry == null
          ? Semantics(
              label: l10n.analyticsSectionError,
              child: Icon(Icons.error_outline, color: colorScheme.error),
            )
          : DashboardInlineError(
              message: l10n.analyticsSectionError,
              retryLabel: l10n.analyticsSectionRetry,
              onRetry: onRetry!,
            );
    } else {
      body = Semantics(
        label: l10n.dashboardLentCountSemantics(count),
        excludeSemantics: true,
        child: Text(
          NumberFormat.decimalPattern(
            Localizations.localeOf(context).toString(),
          ).format(count),
          style: theme.textTheme.displaySmall,
        ),
      );
    }

    final showAction = !isLoading && !isFailure && items.isNotEmpty;

    return HoomiCard(
      style: HoomiCardStyle.elevated,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(title, style: theme.textTheme.titleMedium),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          // Wrap: the button drops below the count when the row is too
          // narrow, instead of squeezing the title into a sliver.
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: HoomiSpacing.md,
            runSpacing: HoomiSpacing.sm,
            children: [
              if (isFailure && onRetry != null)
                SizedBox(width: double.infinity, child: body)
              else
                body,
              if (showAction)
                FilledButton.tonal(
                  onPressed: () => _showLentSheet(context, items, l10n),
                  child: Text(l10n.analyticsViewAllLent),
                ),
            ],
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
      useSafeArea: true,
      showDragHandle: true,
      builder: (sheetContext) {
        final theme = Theme.of(sheetContext);
        final locale = Localizations.localeOf(sheetContext).toString();
        final dateFormat = DateFormat.yMMMd(locale);
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);

        return ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.8,
          ),
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.md,
              0,
              HoomiSpacing.md,
              HoomiSpacing.md,
            ),
            children: [
              Semantics(
                header: true,
                child: Text(title, style: theme.textTheme.titleLarge),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              for (final item in items)
                Builder(
                  builder: (_) {
                    final due = item.expectedReturnDate;
                    final overdue = due != null && due.isBefore(today);
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.person_outline),
                      title: Text(
                        item.borrowerName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: due == null
                          ? null
                          : Text(
                              l10n.dashboardLentDueBack(dateFormat.format(due)),
                              style: overdue
                                  ? TextStyle(color: theme.colorScheme.error)
                                  : null,
                            ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        Navigator.of(sheetContext).pop();
                        context.push(Routes.itemsLending_(id: item.itemId));
                      },
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}
