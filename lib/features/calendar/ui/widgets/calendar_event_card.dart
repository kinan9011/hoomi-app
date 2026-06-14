import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_models.dart';

class CalendarEventCard extends StatelessWidget {
  const CalendarEventCard({
    super.key,
    required this.entry,
    this.onTap,
  });

  final MaintenanceEntrySummary entry;
  final VoidCallback? onTap;

  Color _dotColor(HoomiColors colors) {
    if (entry.completedDate != null) {
      return colors.inkMuted;
    } else if (entry.scheduledDate != null &&
        entry.scheduledDate!.isBefore(DateTime.now())) {
      return colors.danger;
    }
    return colors.accent;
  }

  String _statusLabel() {
    if (entry.completedDate != null) {
      return 'Completed';
    } else if (entry.scheduledDate != null &&
        entry.scheduledDate!.isBefore(DateTime.now())) {
      return 'Overdue';
    }
    return 'Scheduled';
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    // Determine display date: prefer completedDate, fall back to scheduledDate.
    final displayDate = entry.completedDate ?? entry.scheduledDate;
    final dateText = displayDate != null
        ? DateFormat('MMM d, y').format(displayDate)
        : '';

    return Semantics(
      label: l10n.semanticsOpenCalendarEvent,
      button: true,
      child: Material(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: InkWell(
          onTap: () => onTap?.call(),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Row 1: title + dot + status label
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        entry.name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: colors.ink,
                        ),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _dotColor(colors),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Text(
                      _statusLabel(),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: colors.inkMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.xs),
                // Row 2: item name + date
                Row(
                  children: [
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 16,
                      color: colors.inkMuted,
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Flexible(
                      child: Text(
                        entry.itemName ?? entry.itemId,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: colors.inkMuted,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.md),
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 16,
                      color: colors.inkMuted,
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Text(
                      dateText,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: colors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
