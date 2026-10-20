import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/transaction_calendar_controller.dart';
import '../../models/expenses_models.dart';
import 'transaction_calendar_day.dart';

/// Glass month calendar of transaction totals by day.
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final now = DateTime.now();
    final first = DateTime(state.year, state.month, 1);
    final daysInMonth = DateTime(state.year, state.month + 1, 0).day;
    final leadingBlanks = first.weekday % 7;

    // Weekday names (Sunday first, matching [leadingBlanks]).
    final weekdays = DateFormat.EEEE(locale).dateSymbols.NARROWWEEKDAYS;

    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Month navigation bar
          Row(
            children: [
              HIconButton(
                icon: Icons.chevron_left_rounded,
                label: l10n.expensesCalendarPreviousMonth,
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
                    style: hText(context, 17, weight: FontWeight.w800),
                  ),
                ),
              ),
              if (state.year != now.year || state.month != now.month)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 6),
                  child: HButton.ghost(
                    small: true,
                    label: l10n.expensesTransactionToday,
                    onPressed: () => onMonthChange(now.year, now.month),
                  ),
                ),
              HIconButton(
                icon: Icons.chevron_right_rounded,
                label: l10n.expensesCalendarNextMonth,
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
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: LinearProgressIndicator(
                backgroundColor: g.field,
                color: g.accent,
              ),
            )
          else
            const SizedBox(height: 4),
          if (!state.loading && state.error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                children: [
                  Icon(Icons.error_rounded, size: 18, color: g.danger.fg),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      l10n.expensesTransactionListLoadError,
                      style: hText(
                        context,
                        14,
                        weight: FontWeight.w700,
                        color: g.danger.fg,
                      ),
                    ),
                  ),
                  if (onRetry != null)
                    HButton.ghost(
                      small: true,
                      label: l10n.commonRetry,
                      onPressed: onRetry,
                    ),
                ],
              ),
            ),

          // Weekdays header
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: weekdays
                  .map(
                    (w) => Expanded(
                      child: Center(
                        child: Text(
                          w,
                          style: hText(
                            context,
                            12,
                            weight: FontWeight.w700,
                            color: g.inkMuted,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 4),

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
