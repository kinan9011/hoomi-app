import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../data/transaction_calendar_controller.dart';
import '../../models/expenses_models.dart';
import 'transaction_calendar_day.dart';

/// One UI compliant calendar view for transaction totals by day.
class TransactionCalendarView extends StatelessWidget {
  const TransactionCalendarView({
    super.key,
    required this.state,
    required this.onDayTap,
    required this.onMonthChange,
  });

  final TransactionCalendarState state;
  final void Function(DateTime day) onDayTap;
  final void Function(int year, int month) onMonthChange;

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
    final now = DateTime.now();
    final first = DateTime(state.year, state.month, 1);
    final daysInMonth = DateTime(state.year, state.month + 1, 0).day;
    final leadingBlanks = first.weekday % 7;

    // Weekday names
    final weekdays = DateFormat.EEEE().dateSymbols.NARROWWEEKDAYS;

    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        children: [
          // Month navigation bar
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: () {
                  final prev = state.month == 1
                      ? DateTime(state.year - 1, 12, 1)
                      : DateTime(state.year, state.month - 1, 1);
                  onMonthChange(prev.year, prev.month);
                },
              ),
              Expanded(
                child: Center(
                  child: Text(
                    DateFormat.yMMMM().format(first),
                    style: HoomiOneUi.title(
                      context,
                    )?.copyWith(fontWeight: FontWeight.bold, color: colors.ink),
                  ),
                ),
              ),
              if (state.year != now.year || state.month != now.month)
                TextButton(
                  onPressed: () => onMonthChange(now.year, now.month),
                  child: Text(
                    'Today',
                    style: TextStyle(color: colors.accent, fontSize: 13),
                  ),
                ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () {
                  final next = state.month == 12
                      ? DateTime(state.year + 1, 1, 1)
                      : DateTime(state.year, state.month + 1, 1);
                  onMonthChange(next.year, next.month);
                },
              ),
            ],
          ),
          if (state.loading)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
              child: LinearProgressIndicator(
                backgroundColor: colors.surfaceAlt,
                color: colors.accent,
              ),
            )
          else
            const SizedBox(height: HoomiSpacing.xs),

          // Weekdays header
          Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
            child: Row(
              children: weekdays
                  .map(
                    (w) => Expanded(
                      child: Center(
                        child: Text(
                          w,
                          style: HoomiOneUi.subList(context)?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: colors.inkMuted,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),

          // Calendar days grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 0.85,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemCount: leadingBlanks + daysInMonth,
            itemBuilder: (context, i) {
              if (i < leadingBlanks) return const SizedBox.shrink();
              final day = DateTime(
                state.year,
                state.month,
                i - leadingBlanks + 1,
              );
              final isToday =
                  day.year == now.year &&
                  day.month == now.month &&
                  day.day == now.day;
              final list = state.days[day] ?? const <TransactionOut>[];
              final income = list
                  .where((t) => t.type == TransactionType.income)
                  .fold<double>(
                    0,
                    (s, t) => s + (double.tryParse(t.amount) ?? 0),
                  );
              final expense = list
                  .where((t) => t.type == TransactionType.expense)
                  .fold<double>(
                    0,
                    (s, t) => s + (double.tryParse(t.amount) ?? 0),
                  );

              return TransactionCalendarDay(
                day: day,
                count: list.length,
                income: income,
                expense: expense,
                isToday: isToday,
                onTap: () => onDayTap(day),
              );
            },
          ),
        ],
      ),
    );
  }
}
