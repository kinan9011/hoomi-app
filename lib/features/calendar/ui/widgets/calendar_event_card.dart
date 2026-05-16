import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../items/models/item_models.dart';

class CalendarEventCard extends StatelessWidget {
  const CalendarEventCard({
    super.key,
    required this.entry,
    this.onTap,
  });

  final MaintenanceEntrySummary entry;
  final VoidCallback? onTap;

  bool get _isScheduled => entry.completedDate == null;

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
    final textTheme = Theme.of(context).textTheme;

    // Determine display date: prefer completedDate, fall back to scheduledDate.
    final displayDate = entry.completedDate ?? entry.scheduledDate;
    final dateText = displayDate != null
        ? DateFormat('MMM d, y').format(displayDate)
        : '';

    return Card(
      color: colors.surfaceVariant,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: InkWell(
        onTap: () => onTap?.call(),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Row 1: name + status badge
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      entry.name,
                      style: textTheme.titleMedium?.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  _StatusBadge(isScheduled: _isScheduled),
                ],
              ),
              const SizedBox(height: HoomiSpacing.xs),
              // Row 2: item name + date
              Row(
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    size: 16,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  Flexible(
                    child: Text(
                      entry.itemName ?? entry.itemId,
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 16,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  Text(
                    dateText,
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.isScheduled});

  final bool isScheduled;

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
    final textTheme = Theme.of(context).textTheme;

    return Chip(
      label: Text(
        isScheduled ? 'Scheduled' : 'Completed',
        style: textTheme.labelSmall?.copyWith(
          color: isScheduled ? colors.warning : colors.success,
        ),
      ),
      backgroundColor:
          isScheduled ? colors.warningContainer : colors.successContainer,
      visualDensity: VisualDensity.compact,
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.xs,
        vertical: 0,
      ),
    );
  }
}
