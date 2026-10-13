import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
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
    this.onRetry,
  });

  final TransactionCalendarState state;
  final void Function(DateTime day) onDayTap;
  final void Function(int year, int month) onMonthChange;

  /// Re-fetches the current month after a load error.
  final VoidCallback? onRetry;

  /// Day cells keep a bounded height so a month fits on wide screens instead
  /// of stretching each cell to the column width.
  static const double _minCellHeight = 56;
  static const double _maxCellHeight = 68;
  static const double _gridSpacing = 4;

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final now = DateTime.now();
    final first = DateTime(state.year, state.month, 1);
    final daysInMonth = DateTime(state.year, state.month + 1, 0).day;
    final leadingBlanks = first.weekday % 7;

    // Weekday names (Sunday first, matching [leadingBlanks]).
    final weekdays = DateFormat.EEEE(locale).dateSymbols.NARROWWEEKDAYS;

    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Month navigation bar
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                tooltip: l10n.expensesCalendarPreviousMonth,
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
                    DateFormat.yMMMM(locale).format(first),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
                    l10n.expensesTransactionToday,
                    style: TextStyle(color: colors.accent, fontSize: 13),
                  ),
                ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                tooltip: l10n.expensesCalendarNextMonth,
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
          if (!state.loading && state.error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.xs),
              child: Row(
                children: [
                  Icon(Icons.error_outline, size: 18, color: colors.danger),
                  const SizedBox(width: HoomiSpacing.xs),
                  Expanded(
                    child: Text(
                      l10n.expensesTransactionListLoadError,
                      style: HoomiOneUi.subList(
                        context,
                      )?.copyWith(color: colors.danger),
                    ),
                  ),
                  if (onRetry != null)
                    TextButton(
                      onPressed: onRetry,
                      child: Text(l10n.commonRetry),
                    ),
                ],
              ),
            ),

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
          LayoutBuilder(
            builder: (context, constraints) {
              final cellWidth = (constraints.maxWidth - 6 * _gridSpacing) / 7;
              final cellHeight = (cellWidth / 0.85).clamp(
                _minCellHeight,
                _maxCellHeight,
              );
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  childAspectRatio: cellWidth > 0 ? cellWidth / cellHeight : 1,
                  crossAxisSpacing: _gridSpacing,
                  mainAxisSpacing: _gridSpacing,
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
                      .fold<double>(0, (s, t) => s + t.displayAmount);
                  final expense = list
                      .where((t) => t.type == TransactionType.expense)
                      .fold<double>(0, (s, t) => s + t.displayAmount);

                  return TransactionCalendarDay(
                    day: day,
                    count: list.length,
                    income: income,
                    expense: expense,
                    isToday: isToday,
                    onTap: () => onDayTap(day),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
