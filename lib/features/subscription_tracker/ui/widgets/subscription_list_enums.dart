import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';

enum SubscriptionViewMode { list, grid, table }

enum SubscriptionSortKey { name, category, amount, nextBilling, status }

enum SubscriptionTableColumn { name, category, amount, nextBilling, status }

String subscriptionSortLabel(AppLocalizations l10n, SubscriptionSortKey key) {
  switch (key) {
    case SubscriptionSortKey.name:
      return l10n.subTrackerSortName;
    case SubscriptionSortKey.category:
      return l10n.subTrackerCategory;
    case SubscriptionSortKey.amount:
      return l10n.subTrackerSortAmount;
    case SubscriptionSortKey.nextBilling:
      return l10n.subTrackerSortNextBilling;
    case SubscriptionSortKey.status:
      return l10n.subTrackerColumnStatus;
  }
}

String subscriptionColumnLabel(
  AppLocalizations l10n,
  SubscriptionTableColumn column,
) {
  switch (column) {
    case SubscriptionTableColumn.name:
      return l10n.subTrackerColumnName;
    case SubscriptionTableColumn.category:
      return l10n.subTrackerColumnCategory;
    case SubscriptionTableColumn.amount:
      return l10n.subTrackerColumnAmount;
    case SubscriptionTableColumn.nextBilling:
      return l10n.subTrackerColumnNextBilling;
    case SubscriptionTableColumn.status:
      return l10n.subTrackerColumnStatus;
  }
}

IconData subscriptionColumnIcon(SubscriptionTableColumn column) {
  switch (column) {
    case SubscriptionTableColumn.name:
      return Icons.badge_outlined;
    case SubscriptionTableColumn.category:
      return Icons.category_outlined;
    case SubscriptionTableColumn.amount:
      return Icons.attach_money;
    case SubscriptionTableColumn.nextBilling:
      return Icons.calendar_today_outlined;
    case SubscriptionTableColumn.status:
      return Icons.info_outline;
  }
}
