import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';

enum FoodViewMode { list, grid, table }

enum FoodTableColumn { name, category, quantity, price, expiry, location }

enum FoodSortKey { name, category, quantity, price, expiry, location }

enum FoodQuickFilter { all, expiring, expired, lowStock }

extension FoodTableColumnX on FoodTableColumn {
  String label(AppLocalizations l10n) => switch (this) {
    FoodTableColumn.name => l10n.name,
    FoodTableColumn.category => l10n.category,
    FoodTableColumn.quantity => l10n.quantity,
    FoodTableColumn.price => l10n.price,
    FoodTableColumn.expiry => l10n.expiry,
    FoodTableColumn.location => l10n.location,
  };

  IconData get icon => switch (this) {
    FoodTableColumn.name => Icons.label_outline,
    FoodTableColumn.category => Icons.category_outlined,
    FoodTableColumn.quantity => Icons.inventory_2_outlined,
    FoodTableColumn.price => Icons.payments_outlined,
    FoodTableColumn.expiry => Icons.event_outlined,
    FoodTableColumn.location => Icons.place_outlined,
  };
}

extension FoodSortKeyX on FoodSortKey {
  String label(AppLocalizations l10n) => switch (this) {
    FoodSortKey.name => l10n.name,
    FoodSortKey.category => l10n.category,
    FoodSortKey.quantity => l10n.quantity,
    FoodSortKey.price => l10n.price,
    FoodSortKey.expiry => l10n.expiry,
    FoodSortKey.location => l10n.location,
  };

  IconData get icon => switch (this) {
    FoodSortKey.name => Icons.sort_by_alpha,
    FoodSortKey.category => Icons.category_outlined,
    FoodSortKey.quantity => Icons.inventory_2_outlined,
    FoodSortKey.price => Icons.payments_outlined,
    FoodSortKey.expiry => Icons.event_outlined,
    FoodSortKey.location => Icons.place_outlined,
  };

  /// `sort` value of `GET /food/items`.
  String get wireSort =>
      this == FoodSortKey.expiry ? FoodItemQuery.sortByExpiryDate : name;

  /// The key [query] sorts by (name when unset or not a [FoodSortKey]).
  static FoodSortKey fromQuery(FoodItemQuery query) =>
      FoodSortKey.values.firstWhere(
        (k) => k.wireSort == query.sort,
        orElse: () => FoodSortKey.name,
      );
}
