import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/meta_chip.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

/// Not completed and scheduled before today's local calendar date. Scheduled
/// dates are date-only (UTC midnight on the wire), so their own y/m/d is the
/// calendar day.
bool isMaintenanceOverdue(MaintenanceEntrySummary entry, {DateTime? now}) {
  final scheduled = entry.scheduledDate;
  if (entry.completedDate != null || scheduled == null) return false;
  final today = now ?? DateTime.now();
  return DateTime(
    scheduled.year,
    scheduled.month,
    scheduled.day,
  ).isBefore(DateTime(today.year, today.month, today.day));
}

/// Pending entries first (soonest scheduled first), then completed ones
/// (most recently completed first).
List<MaintenanceEntrySummary> sortMaintenanceEntries(
  Iterable<MaintenanceEntrySummary> entries,
) {
  int compare(DateTime? a, DateTime? b, {required bool ascending}) {
    if (a == null && b == null) return 0;
    if (a == null) return 1;
    if (b == null) return -1;
    return ascending ? a.compareTo(b) : b.compareTo(a);
  }

  final pending = entries.where((e) => e.completedDate == null).toList()
    ..sort(
      (a, b) => compare(a.scheduledDate, b.scheduledDate, ascending: true),
    );
  final done = entries.where((e) => e.completedDate != null).toList()
    ..sort(
      (a, b) => compare(a.completedDate, b.completedDate, ascending: false),
    );
  return [...pending, ...done];
}

enum _MaintenanceAction { complete, edit, delete }

class MaintenanceEntryTile extends StatelessWidget {
  const MaintenanceEntryTile({
    super.key,
    required this.entry,
    this.onEdit,
    this.onDelete,
    this.onMarkComplete,
  });

  final MaintenanceEntrySummary entry;

  /// A null action is hidden (no `maintenance:edit` / `:delete`).
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onMarkComplete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.yMMMd(locale);
    final currency = NumberFormat.simpleCurrency(locale: locale);
    final isCompleted = entry.completedDate != null;
    final overdue = isMaintenanceOverdue(entry);
    final description = entry.description?.trim() ?? '';
    final canComplete = !isCompleted && onMarkComplete != null;

    final (statusLabel, statusColor, statusIcon) = isCompleted
        ? (
            l10n.maintenanceStatusCompleted,
            colors.success,
            Icons.check_circle_outline,
          )
        : overdue
        ? (l10n.itemDetailOverdue, colors.danger, Icons.schedule)
        : (
            l10n.maintenanceStatusScheduled,
            colors.accent,
            Icons.event_outlined,
          );

    // Everything secondary wraps under the title and the actions collapse
    // into one overflow button, so the entry name keeps the row width at
    // 320dp / large text instead of wrapping one letter per line.
    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: onEdit,
      title: Text(entry.name),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: HoomiSpacing.xs),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: HoomiSpacing.xs,
              runSpacing: HoomiSpacing.xs,
              children: [
                HoomiStatusPill(
                  label: statusLabel,
                  icon: statusIcon,
                  color: statusColor,
                ),
                if (entry.scheduledDate != null)
                  HoomiMetaChip(
                    icon: Icons.event_outlined,
                    color: overdue ? colors.danger : null,
                    label: dateFormat.format(entry.scheduledDate!),
                  ),
                if (entry.completedDate != null)
                  HoomiMetaChip(
                    icon: Icons.done_all,
                    label: dateFormat.format(entry.completedDate!),
                  ),
                if (entry.cost > 0)
                  HoomiMetaChip(
                    icon: Icons.payments_outlined,
                    label: currency.format(entry.cost),
                  ),
                if (entry.recurringIntervalDays > 0)
                  HoomiMetaChip(
                    icon: Icons.repeat,
                    label: l10n.itemDetailMaintenanceEveryDays(
                      entry.recurringIntervalDays,
                    ),
                  ),
              ],
            ),
            if (description.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.xs),
              Text(description, maxLines: 2, overflow: TextOverflow.ellipsis),
            ],
          ],
        ),
      ),
      trailing: !canComplete && onEdit == null && onDelete == null
          ? null
          : PopupMenuButton<_MaintenanceAction>(
              tooltip: l10n.itemDetailMoreActions,
              onSelected: (action) => switch (action) {
                _MaintenanceAction.complete => onMarkComplete?.call(),
                _MaintenanceAction.edit => onEdit?.call(),
                _MaintenanceAction.delete => onDelete?.call(),
              },
              itemBuilder: (context) => [
                if (canComplete)
                  PopupMenuItem(
                    value: _MaintenanceAction.complete,
                    child: _MenuRow(
                      icon: Icons.check_circle_outline,
                      label: l10n.maintenanceMarkCompleteAction,
                    ),
                  ),
                if (onEdit != null)
                  PopupMenuItem(
                    value: _MaintenanceAction.edit,
                    child: _MenuRow(
                      icon: Icons.edit_outlined,
                      label: l10n.maintenanceEditAction,
                    ),
                  ),
                if (onDelete != null)
                  PopupMenuItem(
                    value: _MaintenanceAction.delete,
                    child: _MenuRow(
                      icon: Icons.delete_outline,
                      label: l10n.maintenanceDeleteAction,
                      color: theme.colorScheme.error,
                    ),
                  ),
              ],
            ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.icon, required this.label, this.color});

  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: HoomiSpacing.sm),
        Flexible(
          child: Text(label, style: TextStyle(color: color)),
        ),
      ],
    );
  }
}
