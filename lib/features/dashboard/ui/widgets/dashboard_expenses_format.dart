import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../expenses/models/expenses_money.dart';

// Formatting shared by the expenses dashboard widgets. The row models carry
// pre-built labels for backwards compatibility, plus optional raw values;
// when a raw value is present it wins, so amounts and dates follow the
// current locale and the account currency instead of a fixed en-US format.

/// Placeholder shown for a missing amount.
const String dashboardMissingValue = '—';

/// Locale-aware money for [amount] in [currency], else [fallback].
String dashboardMoneyLabel(
  BuildContext context, {
  required double? amount,
  required String? currency,
  required String fallback,
}) {
  if (amount == null || !amount.isFinite) {
    return fallback.trim().isEmpty ? dashboardMissingValue : fallback;
  }
  return formatExpensesMoney(context, amount, currency: currency);
}

/// "Today" / "Yesterday" / "3 days ago" / localized short date, else
/// [fallback] when [date] is null.
String dashboardRelativeDayLabel(
  BuildContext context, {
  required DateTime? date,
  required String fallback,
}) {
  if (date == null) return fallback;
  final l10n = AppLocalizations.of(context)!;
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(date.year, date.month, date.day);
  final diff = today.difference(day).inDays;
  if (diff == 0) return l10n.expensesTransactionToday;
  if (diff == 1) return l10n.expensesTransactionYesterday;
  if (diff > 1 && diff < 7) return l10n.dashboardDaysAgo(diff);
  final locale = Localizations.localeOf(context).toString();
  return day.year == today.year
      ? DateFormat.MMMd(locale).format(date)
      : DateFormat.yMMMd(locale).format(date);
}

/// A one-line amount that scales down rather than wrapping or clipping, so a
/// long currency string never breaks digit by digit at large text sizes.
class DashboardAmountText extends StatelessWidget {
  const DashboardAmountText(
    this.text, {
    super.key,
    this.style,
    this.alignment = AlignmentDirectional.centerEnd,
  });

  final String text;
  final TextStyle? style;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: alignment,
      child: Text(text, maxLines: 1, softWrap: false, style: style),
    );
  }
}
