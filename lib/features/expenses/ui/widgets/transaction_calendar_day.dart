import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';

/// One UI compliant day cell widget for calendar view.
class TransactionCalendarDay extends StatelessWidget {
  const TransactionCalendarDay({
    super.key,
    required this.day,
    required this.count,
    required this.income,
    required this.expense,
    required this.onTap,
    this.isSelected = false,
    this.isToday = false,
  });

  final DateTime day;
  final int count;
  final double income;
  final double expense;
  final VoidCallback onTap;
  final bool isSelected;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
    final compact = NumberFormat.compact(
      locale: Localizations.localeOf(context).toString(),
    );

    return Material(
      color: isSelected
          ? colors.accent.withValues(alpha: 0.12)
          : Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(HoomiOneUi.compactThumbnailRadius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(HoomiOneUi.compactThumbnailRadius),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: isToday
                  ? colors.accent
                  : Theme.of(
                      context,
                    ).colorScheme.outlineVariant.withValues(alpha: 0.5),
              width: isToday ? 1.5 : 0.5,
            ),
            borderRadius: BorderRadius.circular(
              HoomiOneUi.compactThumbnailRadius,
            ),
          ),
          padding: const EdgeInsets.all(HoomiSpacing.xs),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${day.day}',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: isToday || count > 0
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: isToday ? colors.accent : colors.ink,
                    ),
                  ),
                  if (count > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: colors.accent.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '$count',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: colors.accent,
                        ),
                      ),
                    ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (income > 0)
                    Text(
                      '+${compact.format(income)}',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: colors.success,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  if (expense > 0)
                    Text(
                      '-${compact.format(expense)}',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: colors.danger,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
