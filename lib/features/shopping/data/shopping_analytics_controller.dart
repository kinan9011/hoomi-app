import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/shopping_models.dart';
import 'shopping_analytics_repository.dart';

/// Spending grouping offered by the analytics screen. [months] is the history
/// window sent with it: wide enough that every grouping yields a readable
/// trend (~13 weeks, 12 months, 3 years) instead of one or two bars.
enum ShoppingSpendingPeriod {
  week('week', 3),
  month('month', 12),
  year('year', 36);

  const ShoppingSpendingPeriod(this.apiValue, this.months);

  final String apiValue;
  final int months;
}

final spendingProvider = FutureProvider.autoDispose
    .family<SpendingOverview, ({String? period, int? months})>((
      ref,
      args,
    ) async {
      final ct = CancelToken();
      ref.onDispose(ct.cancel);
      return ref
          .watch(shoppingAnalyticsRepositoryProvider)
          .fetchSpending(
            period: args.period,
            months: args.months,
            cancelToken: ct,
          );
    });

final frequencyProvider = FutureProvider.autoDispose
    .family<FrequencyResult, int?>((ref, limit) async {
      final ct = CancelToken();
      ref.onDispose(ct.cancel);
      return ref
          .watch(shoppingAnalyticsRepositoryProvider)
          .fetchFrequency(limit: limit, cancelToken: ct);
    });

final seasonalProvider = FutureProvider.autoDispose
    .family<SeasonalResult, int?>((ref, month) async {
      final ct = CancelToken();
      ref.onDispose(ct.cancel);
      return ref
          .watch(shoppingAnalyticsRepositoryProvider)
          .fetchSeasonal(month: month, cancelToken: ct);
    });

// ─── Spending period helpers ──────────────────────────────────────────────────

final _monthKey = RegExp(r'^(\d{4})-(\d{2})$');
final _weekKey = RegExp(r'^(\d{4})-W(\d{1,2})$');
final _yearKey = RegExp(r'^(\d{4})$');

/// Parsed backend period key: `2026-10` (month), `2026-W41` (ISO week) or
/// `2026` (year). [week] is only set for week keys.
typedef SpendingPeriodKey = ({int year, int? month, int? week});

SpendingPeriodKey? parseSpendingPeriod(String period) {
  final month = _monthKey.firstMatch(period);
  if (month != null) {
    return (
      year: int.parse(month.group(1)!),
      month: int.parse(month.group(2)!),
      week: null,
    );
  }
  final week = _weekKey.firstMatch(period);
  if (week != null) {
    return (
      year: int.parse(week.group(1)!),
      month: null,
      week: int.parse(week.group(2)!),
    );
  }
  final year = _yearKey.firstMatch(period);
  if (year != null) {
    return (year: int.parse(year.group(1)!), month: null, week: null);
  }
  return null;
}

/// The backend returns totals newest-first and omits periods without
/// purchases. Charts need them oldest-first with the gaps filled by zero
/// totals, otherwise a quiet month silently disappears from the trend.
List<SpendingPeriod> chronologicalSpending(List<SpendingPeriod> totals) {
  if (totals.isEmpty) return const <SpendingPeriod>[];
  final sorted = [...totals]..sort((a, b) => a.period.compareTo(b.period));
  final byKey = {for (final t in sorted) t.period: t};
  final first = parseSpendingPeriod(sorted.first.period);
  final last = parseSpendingPeriod(sorted.last.period);
  if (first == null || last == null) return sorted;

  final keys = <String>[];
  if (first.month != null && last.month != null) {
    var cursor = DateTime.utc(first.year, first.month!);
    final end = DateTime.utc(last.year, last.month!);
    while (!cursor.isAfter(end) && keys.length < 600) {
      keys.add(
        '${cursor.year.toString().padLeft(4, '0')}-'
        '${cursor.month.toString().padLeft(2, '0')}',
      );
      cursor = DateTime.utc(cursor.year, cursor.month + 1);
    }
  } else if (first.week != null && last.week != null) {
    var cursor = _isoWeekStart(first.year, first.week!);
    final end = _isoWeekStart(last.year, last.week!);
    while (!cursor.isAfter(end) && keys.length < 600) {
      final (isoYear, isoWeek) = _isoWeekOf(cursor);
      keys.add(
        '${isoYear.toString().padLeft(4, '0')}-W'
        '${isoWeek.toString().padLeft(2, '0')}',
      );
      cursor = cursor.add(const Duration(days: 7));
    }
  } else if (first.month == null &&
      first.week == null &&
      last.month == null &&
      last.week == null) {
    for (var y = first.year; y <= last.year && keys.length < 600; y++) {
      keys.add(y.toString().padLeft(4, '0'));
    }
  }
  // Unknown or mixed formats (or a key the fill could not reproduce): keep
  // the backend data untouched rather than invent periods.
  if (keys.isEmpty || !byKey.keys.every(keys.contains)) return sorted;
  return [
    for (final key in keys) byKey[key] ?? SpendingPeriod(period: key, total: 0),
  ];
}

/// Monday of ISO week [week] in ISO year [year] (UTC).
DateTime _isoWeekStart(int year, int week) {
  final jan4 = DateTime.utc(year, 1, 4);
  final week1Monday = jan4.subtract(Duration(days: jan4.weekday - 1));
  return week1Monday.add(Duration(days: (week - 1) * 7));
}

(int, int) _isoWeekOf(DateTime date) {
  final thursday = date.add(Duration(days: DateTime.thursday - date.weekday));
  final jan1 = DateTime.utc(thursday.year, 1, 1);
  final week = (thursday.difference(jan1).inDays ~/ 7) + 1;
  return (thursday.year, week);
}
