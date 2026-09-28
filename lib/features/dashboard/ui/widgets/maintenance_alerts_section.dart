import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/dashboard_controller.dart';
import '../../models/dashboard_models.dart';

class MaintenanceAlertsSection extends StatelessWidget {
  const MaintenanceAlertsSection({
    super.key,
    required this.section,
    required this.onRetry,
  });

  final DashboardSection<List<MaintenanceAlert>> section;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiOneUi.internalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(label: l10n.dashboardMaintenanceTitle),
          if (section.status == DashboardSectionStatus.empty)
            EmptyStateView(
              icon: Icons.event_available_outlined,
              title: l10n.dashboardMaintenanceEmptyTitle,
              subtitle: l10n.dashboardMaintenanceEmptyBody,
            )
          else if (section.isFailure && !section.hasData)
            HoomiInlineErrorBanner(
              message: l10n.dashboardMaintenanceError,
              retryLabel: l10n.dashboardMaintenanceRetry,
              onRetry: onRetry,
            )
          else if (section.data != null)
            _MaintenanceAlertsList(alerts: section.data!)
          else
            const Padding(
              padding: EdgeInsets.symmetric(vertical: HoomiSpacing.md),
              child: LoadingView(),
            ),
          if (section.isFailure && section.hasData) ...[
            const SizedBox(height: HoomiSpacing.md),
            HoomiInlineErrorBanner(
              message: l10n.dashboardMaintenanceError,
              retryLabel: l10n.dashboardMaintenanceRetry,
              onRetry: onRetry,
            ),
          ],
        ],
      ),
    );
  }
}

class _MaintenanceAlertsList extends StatelessWidget {
  const _MaintenanceAlertsList({required this.alerts});

  final List<MaintenanceAlert> alerts;

  // Helper method to strip time for accurate date-only comparison
  bool _checkIsOverdue(DateTime? date) {
    if (date == null) return false;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final scheduledDate = DateTime(date.year, date.month, date.day);
    return scheduledDate.isBefore(today);
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.yMMMd(locale);
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        for (var index = 0; index < alerts.length; index++) ...[
          if (index > 0) const Divider(height: HoomiSpacing.lg),

          Builder(
            builder: (context) {
              final alert = alerts[index];
              final isOverdue = _checkIsOverdue(alert.scheduledDate);

              // Dynamic colors based on status
              final chipForeground = isOverdue
                  ? colors.warning
                  : theme.colorScheme.onSurfaceVariant;
              final chipBackground = isOverdue
                  ? colors.warningContainer
                  : theme.colorScheme.surfaceContainerHighest;

              final statusStr = isOverdue
                  ? l10n.dashboardMaintenanceStatusOverdue
                  : l10n.dashboardMaintenanceStatusUpcoming;

              return Semantics(
                label: l10n.dashboardMaintenanceAlertSemantics(
                  alert.itemName,
                  statusStr,
                ),
                button: true,
                child: InkWell(
                  onTap: () =>
                      context.push(Routes.itemsDetail_(id: alert.itemId)),
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  alert.name,
                                  style: theme.textTheme.titleMedium,
                                ),
                                const SizedBox(height: HoomiSpacing.xs),
                                Text(
                                  alert.itemName,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Flexible(
                            child: _DueChip(
                              dateText: alert.scheduledDate == null
                                  ? '--'
                                  : dateFormat.format(alert.scheduledDate!),
                              isOverdue: isOverdue,
                              foregroundColor: chipForeground,
                              backgroundColor: chipBackground,
                            ),
                          ),
                        ],
                      ),
                      if ((alert.description ?? '').isNotEmpty) ...[
                        const SizedBox(height: HoomiSpacing.sm),
                        Text(
                          alert.description!,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ],
    );
  }
}

class _DueChip extends StatelessWidget {
  const _DueChip({
    required this.dateText,
    required this.isOverdue,
    required this.foregroundColor,
    required this.backgroundColor,
  });

  final String dateText;
  final bool isOverdue;
  final Color foregroundColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isOverdue ? Icons.warning_amber_rounded : Icons.event_outlined,
            size: 16,
            color: foregroundColor,
          ),
          const SizedBox(width: HoomiSpacing.xs),
          Flexible(
            child: Text(
              dateText,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: foregroundColor,
                fontWeight: isOverdue ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
