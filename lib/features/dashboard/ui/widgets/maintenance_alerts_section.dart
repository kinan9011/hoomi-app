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
    this.onSeeAll,
  });

  final DashboardSection<List<MaintenanceAlert>> section;
  final VoidCallback onRetry;

  /// Opens the full maintenance list. Defaults to the maintenance module root.
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hasAlerts = section.data?.isNotEmpty ?? false;

    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiOneUi.internalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(
            label: l10n.dashboardMaintenanceTitle,
            actionLabel: hasAlerts ? l10n.dashboardSeeAll : null,
            onAction:
                onSeeAll ?? () => GoRouter.of(context).go(Routes.maintenance_),
          ),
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

  /// Date-only comparison so an alert due today is not "overdue".
  static bool _isOverdue(DateTime? date) {
    if (date == null) return false;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return DateTime(date.year, date.month, date.day).isBefore(today);
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final dateFormat = DateFormat.yMMMd(locale);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var index = 0; index < alerts.length; index++) ...[
          if (index > 0) const Divider(height: HoomiSpacing.md),
          _MaintenanceAlertTile(
            alert: alerts[index],
            isOverdue: _isOverdue(alerts[index].scheduledDate),
            dateFormat: dateFormat,
          ),
        ],
      ],
    );
  }
}

class _MaintenanceAlertTile extends StatelessWidget {
  const _MaintenanceAlertTile({
    required this.alert,
    required this.isOverdue,
    required this.dateFormat,
  });

  final MaintenanceAlert alert;
  final bool isOverdue;
  final DateFormat dateFormat;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;
    final l10n = AppLocalizations.of(context)!;

    final dateText = alert.scheduledDate == null
        ? l10n.dashboardMaintenanceNoDate
        : dateFormat.format(alert.scheduledDate!);
    final statusStr = isOverdue
        ? l10n.dashboardMaintenanceStatusOverdue
        : l10n.dashboardMaintenanceStatusUpcoming;

    final chip = _DueChip(
      dateText: dateText,
      isOverdue: isOverdue,
      iconColor: isOverdue ? colors.danger : theme.colorScheme.onSurfaceVariant,
      backgroundColor: isOverdue
          ? colors.danger.withValues(alpha: 0.15)
          : theme.colorScheme.surfaceContainerHighest,
    );

    final titles = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          alert.name,
          style: theme.textTheme.titleMedium,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: HoomiSpacing.xs),
        Text(
          alert.itemName,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );

    return Semantics(
      label:
          '${alert.name}. '
          '${l10n.dashboardMaintenanceAlertSemantics(alert.itemName, statusStr)} '
          '$dateText',
      button: true,
      excludeSemantics: true,
      child: InkWell(
        onTap: () => context.push(Routes.itemsDetail_(id: alert.itemId)),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
            child: LayoutBuilder(
              builder: (context, constraints) {
                // The date chip sits beside the titles only when there is
                // room for both; otherwise it drops below so neither the
                // name nor the date gets squeezed into a sliver.
                final inline =
                    constraints.maxWidth >=
                    MediaQuery.textScalerOf(context).scale(340);
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (inline)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: titles),
                          const SizedBox(width: HoomiSpacing.sm),
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: constraints.maxWidth * 0.45,
                            ),
                            child: chip,
                          ),
                        ],
                      )
                    else ...[
                      titles,
                      const SizedBox(height: HoomiSpacing.sm),
                      chip,
                    ],
                    if ((alert.description ?? '').isNotEmpty) ...[
                      const SizedBox(height: HoomiSpacing.sm),
                      Text(
                        alert.description!,
                        style: theme.textTheme.bodyMedium,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _DueChip extends StatelessWidget {
  const _DueChip({
    required this.dateText,
    required this.isOverdue,
    required this.iconColor,
    required this.backgroundColor,
  });

  final String dateText;
  final bool isOverdue;
  final Color iconColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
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
            color: iconColor,
          ),
          const SizedBox(width: HoomiSpacing.xs),
          Flexible(
            child: Text(
              dateText,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              // Ink text on the tint: warning/danger text on a 15% tint of
              // itself does not reach 4.5:1 in light mode.
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: isOverdue ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
