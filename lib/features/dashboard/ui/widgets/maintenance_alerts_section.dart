import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/dashboard_controller.dart';
import '../../models/dashboard_models.dart';
import 'dashboard_inline_error.dart';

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

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.dashboardMaintenanceDue,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: HoomiSpacing.md),
          if (section.status == DashboardSectionStatus.empty)
            EmptyStateView(
              icon: Icons.event_available_outlined,
              title: l10n.dashboardMaintenanceEmptyTitle,
              subtitle: l10n.dashboardMaintenanceEmptyBody,
            )
          else if (section.isFailure && !section.hasData)
            DashboardInlineError(
              message: l10n.dashboardMaintenanceError,
              retryLabel: l10n.dashboardMaintenanceRetry,
              onRetry: onRetry,
            )
          else if (section.data != null)
            _MaintenanceAlertsList(alerts: section.data!)
          else
            Text(
              l10n.dashboardLoading,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          if (section.isFailure && section.hasData) ...[
            const SizedBox(height: HoomiSpacing.md),
            DashboardInlineError(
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

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.yMMMd(locale);
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;

    return Column(
      children: [
        for (var index = 0; index < alerts.length; index++) ...[
          if (index > 0) const Divider(height: HoomiSpacing.lg),
          Column(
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
                          alerts[index].name,
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: HoomiSpacing.xs),
                        Text(
                          alerts[index].itemName,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _DueChip(
                    dateText: alerts[index].scheduledDate == null
                        ? '--'
                        : dateFormat.format(alerts[index].scheduledDate!),
                    isOverdue:
                        alerts[index].scheduledDate?.isBefore(DateTime.now()) ??
                        false,
                    warningColor: colors.warning,
                    warningBackground: colors.warningContainer,
                  ),
                ],
              ),
              if ((alerts[index].description ?? '').isNotEmpty) ...[
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  alerts[index].description!,
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ],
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
    required this.warningColor,
    required this.warningBackground,
  });

  final String dateText;
  final bool isOverdue;
  final Color warningColor;
  final Color warningBackground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: warningBackground,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isOverdue ? Icons.warning_amber_rounded : Icons.event_outlined,
            size: 16,
            color: warningColor,
          ),
          const SizedBox(width: HoomiSpacing.xs),
          Text(dateText),
        ],
      ),
    );
  }
}
