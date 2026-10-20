import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_glass.dart';

/// Day cell of the transaction calendar (glass tokens).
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
    final g = context.glass;
    final radius = BorderRadius.circular(g.radius * 0.5);
    final compact = NumberFormat.compact(
      locale: Localizations.localeOf(context).toString(),
    );

    return Material(
      color: isSelected ? g.accentSoft : g.field,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: isToday ? g.accent : g.hair,
              width: isToday ? 1.5 : 1,
            ),
            borderRadius: radius,
          ),
          padding: const EdgeInsets.all(4),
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
                      color: isToday ? g.accentText : g.ink,
                    ),
                  ),
                  if (count > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: g.accentSoft,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '$count',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: g.accentText,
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
                        color: g.ok.fg,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  if (expense > 0)
                    Text(
                      '\u2212${compact.format(expense)}',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: g.danger.fg,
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
