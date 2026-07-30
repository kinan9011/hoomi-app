import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../data/transaction_calendar_controller.dart';
import '../../models/expenses_models.dart';
import 'transaction_calendar_day.dart';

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
    final first = DateTime(state.year, state.month, 1);
    final daysInMonth = DateTime(state.year, state.month + 1, 0).day;
    final leadingBlanks = first.weekday % 7;
    return SingleChildScrollView(
      child: Column(
      children: [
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
                child: Text(DateFormat.yMMMM().format(first)),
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
        if (state.loading) const LinearProgressIndicator(),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            childAspectRatio: 0.9,
          ),
          itemCount: leadingBlanks + daysInMonth,
          itemBuilder: (context, i) {
            if (i < leadingBlanks) return const SizedBox.shrink();
            final day = DateTime(state.year, state.month, i - leadingBlanks + 1);
            final list = state.days[day] ?? const <TransactionOut>[];
            final income = list
                .where((t) => t.type == TransactionType.income)
                .fold<double>(0, (s, t) => s + (double.tryParse(t.amount) ?? 0));
            final expense = list
                .where((t) => t.type == TransactionType.expense)
                .fold<double>(0, (s, t) => s + (double.tryParse(t.amount) ?? 0));
            return TransactionCalendarDay(
              day: day,
              count: list.length,
              income: income,
              expense: expense,
              onTap: () => onDayTap(day),
            );
          },
        ),
      ],
      ),
    );
  }
}