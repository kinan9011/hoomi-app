import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../theme/hoomi_spacing.dart';

/// A widget that displays maintenance alerts and upcoming tasks.
///
/// Currently uses placeholder data as the Maintenance API is not yet fully integrated.
class MaintenanceAlerts extends ConsumerWidget {
  const MaintenanceAlerts({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    // Placeholder data - to be replaced with real data from maintenanceApiProvider
    final alerts = [
      _Alert(
        title: 'HVAC Filter Replacement',
        dueDate: 'Overdue',
        isOverdue: true,
        location: 'Main House',
      ),
      _Alert(
        title: 'Smoke Detector Battery',
        dueDate: 'In 2 days',
        isOverdue: false,
        location: 'Kitchen',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Maintenance Alerts',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              if (alerts.isNotEmpty)
                TextButton(
                  onPressed: () {
                    // TODO: Navigate to full maintenance list
                  },
                  child: const Text('View All'),
                ),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        Card(
          margin: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            side: BorderSide(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
            ),
          ),
          child: alerts.isEmpty
              ? _buildEmptyState(context)
              : ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: alerts.length,
                  separatorBuilder: (context, index) => Divider(
                    height: 1,
                    color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
                  ),
                  itemBuilder: (context, index) {
                    final alert = alerts[index];
                    return ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(HoomiSpacing.sm),
                        decoration: BoxDecoration(
                          color: (alert.isOverdue
                                  ? theme.colorScheme.error
                                  : theme.colorScheme.primary)
                              .withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          alert.isOverdue
                              ? Icons.priority_high_rounded
                              : Icons.upcoming_rounded,
                          color: alert.isOverdue
                              ? theme.colorScheme.error
                              : theme.colorScheme.primary,
                          size: 20,
                        ),
                      ),
                      title: Text(
                        alert.title,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      subtitle: Text(
                        alert.location,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            alert.dueDate,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: alert.isOverdue
                                  ? theme.colorScheme.error
                                  : theme.colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      onTap: () {
                        // TODO: Navigate to maintenance details
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.check_circle_outline_rounded,
              color: theme.colorScheme.primary.withValues(alpha: 0.5),
              size: 48,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              'All caught up!',
              style: theme.textTheme.titleSmall,
            ),
            Text(
              'No maintenance alerts currently.',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _Alert {
  final String title;
  final String dueDate;
  final bool isOverdue;
  final String location;

  _Alert({
    required this.title,
    required this.dueDate,
    required this.isOverdue,
    required this.location,
  });
}
