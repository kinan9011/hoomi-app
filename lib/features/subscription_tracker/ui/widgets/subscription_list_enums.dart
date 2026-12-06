import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/subscription_tracker_models.dart';

enum SubscriptionViewMode { list, grid, table }

enum SubscriptionSortKey { name, category, amount, nextBilling, status }

enum SubscriptionTableColumn { name, category, amount, nextBilling, status }

/// Shared-preferences key for the list sort (`<key>:asc|desc`).
const String kSubscriptionSortPrefKey = 'subscription_sort';

/// Lifecycle state shown on cards, grid tiles and table rows.
enum SubscriptionLifecycle { active, paused, cancelled }

SubscriptionLifecycle subscriptionLifecycle(TrackedSubscriptionOut sub) {
  if (sub.cancelledAt != null) return SubscriptionLifecycle.cancelled;
  if (sub.isPaused) return SubscriptionLifecycle.paused;
  return SubscriptionLifecycle.active;
}

String subscriptionLifecycleLabel(
  AppLocalizations l10n,
  SubscriptionLifecycle lifecycle,
) {
  return switch (lifecycle) {
    SubscriptionLifecycle.active => l10n.subTrackerStatusActive,
    SubscriptionLifecycle.paused => l10n.subTrackerStatusPaused,
    SubscriptionLifecycle.cancelled => l10n.subTrackerStatusCancelled,
  };
}

/// Locale string understood by `intl` (`de`, `ar`, `en_US`, ...).
String subscriptionIntlLocale(BuildContext context) =>
    Localizations.localeOf(context).toString();

/// Formats [amount] in [currency] for the current locale ("12,50 €", "US$ 3").
///
/// Falls back to "CODE amount" when the code is unknown to `intl`.
String formatSubscriptionMoney(
  BuildContext context,
  num amount,
  String currency,
) {
  final locale = subscriptionIntlLocale(context);
  final code = currency.trim().toUpperCase();
  try {
    return NumberFormat.simpleCurrency(
      locale: locale,
      name: code,
    ).format(amount);
  } catch (_) {
    final number = NumberFormat.decimalPatternDigits(
      locale: locale,
      decimalDigits: 2,
    ).format(amount);
    return code.isEmpty ? number : '$code $number';
  }
}

/// Plain localized number for totals that mix currencies.
String formatSubscriptionNumber(BuildContext context, num amount) {
  return NumberFormat.decimalPatternDigits(
    locale: subscriptionIntlLocale(context),
    decimalDigits: 2,
  ).format(amount);
}

/// Text for a failed subscription write: no permission, one of the
/// server's 409 state-conflict codes (the subscription changed on another
/// device), else [fallback].
String subscriptionWriteErrorMessage(
  AppLocalizations l10n,
  Object? error,
  String fallback,
) {
  if (error is ForbiddenException) return l10n.stFormNoPermission;
  if (error is! ConflictException) return fallback;
  return switch (error.code) {
    'subscription_already_cancelled' => l10n.subTrackerConflictAlreadyCancelled,
    'subscription_not_cancelled' => l10n.subTrackerConflictNotCancelled,
    'subscription_cancelled' => l10n.subTrackerConflictPauseCancelled,
    'subscription_already_paused' => l10n.subTrackerConflictAlreadyPaused,
    'subscription_not_paused' => l10n.subTrackerConflictNotPaused,
    _ => l10n.subTrackerConflictChanged,
  };
}

/// Localized medium date ("Oct 12, 2026", "12.10.2026", "١٢‏/١٠‏/٢٠٢٦").
String formatSubscriptionDate(BuildContext context, DateTime date) {
  return DateFormat.yMMMd(subscriptionIntlLocale(context)).format(date);
}

/// Sorts a copy of [items]. Ties keep a stable, name-based order.
List<TrackedSubscriptionOut> sortSubscriptions(
  List<TrackedSubscriptionOut> items,
  SubscriptionSortKey key, {
  required bool ascending,
}) {
  int byName(TrackedSubscriptionOut a, TrackedSubscriptionOut b) =>
      a.name.toLowerCase().compareTo(b.name.toLowerCase());

  final list = List<TrackedSubscriptionOut>.of(items);
  list.sort((a, b) {
    final cmp = switch (key) {
      SubscriptionSortKey.name => byName(a, b),
      SubscriptionSortKey.category => a.category.toLowerCase().compareTo(
        b.category.toLowerCase(),
      ),
      SubscriptionSortKey.amount => a.amount.compareTo(b.amount),
      SubscriptionSortKey.nextBilling => a.nextBilling.compareTo(b.nextBilling),
      SubscriptionSortKey.status => subscriptionLifecycle(
        a,
      ).index.compareTo(subscriptionLifecycle(b).index),
    };
    final directed = ascending ? cmp : -cmp;
    return directed != 0 ? directed : byName(a, b);
  });
  return list;
}

String encodeSubscriptionSort(SubscriptionSortKey key, bool ascending) =>
    '${key.name}:${ascending ? 'asc' : 'desc'}';

({SubscriptionSortKey key, bool asc})? decodeSubscriptionSort(String? raw) {
  if (raw == null) return null;
  final parts = raw.split(':');
  final key = SubscriptionSortKey.values.asNameMap()[parts.first];
  if (key == null) return null;
  return (key: key, asc: parts.length < 2 || parts[1] != 'desc');
}

String subscriptionSortLabel(AppLocalizations l10n, SubscriptionSortKey key) {
  return switch (key) {
    SubscriptionSortKey.name => l10n.subTrackerSortName,
    SubscriptionSortKey.category => l10n.subTrackerCategory,
    SubscriptionSortKey.amount => l10n.subTrackerSortAmount,
    SubscriptionSortKey.nextBilling => l10n.subTrackerSortNextBilling,
    SubscriptionSortKey.status => l10n.subTrackerColumnStatus,
  };
}

String subscriptionColumnLabel(
  AppLocalizations l10n,
  SubscriptionTableColumn column,
) {
  return switch (column) {
    SubscriptionTableColumn.name => l10n.subTrackerColumnName,
    SubscriptionTableColumn.category => l10n.subTrackerColumnCategory,
    SubscriptionTableColumn.amount => l10n.subTrackerColumnAmount,
    SubscriptionTableColumn.nextBilling => l10n.subTrackerColumnNextBilling,
    SubscriptionTableColumn.status => l10n.subTrackerColumnStatus,
  };
}

IconData subscriptionColumnIcon(SubscriptionTableColumn column) {
  return switch (column) {
    SubscriptionTableColumn.name => Icons.badge_outlined,
    SubscriptionTableColumn.category => Icons.category_outlined,
    SubscriptionTableColumn.amount => Icons.payments_outlined,
    SubscriptionTableColumn.nextBilling => Icons.calendar_today_outlined,
    SubscriptionTableColumn.status => Icons.info_outline,
  };
}
