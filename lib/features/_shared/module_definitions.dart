import 'package:flutter/material.dart';

/// Canonical module taxonomy for the Hoomi Go app.
///
/// `id` strings are stable identifiers persisted by the backend and must not
/// change across app versions — the backend stores them opaquely. Append new
/// modules to the end of the enum; never reorder.
enum HoomiModule {
  inventory,
  locations,
  tags,
  scanner, // core
  maintenance,
  calendar,
  reports,
  utilities,
  expenses,
  printing,
  recipes,
  food,
  supplies,
  shopping,
  subscriptionTracker,
  templates;

  String get id => name;

  bool get isCore => const <HoomiModule>{
        HoomiModule.inventory,
        HoomiModule.locations,
        HoomiModule.tags,
        HoomiModule.scanner,
      }.contains(this);

  String get labelKey => 'module.${name}';

  IconData get icon => switch (this) {
        HoomiModule.inventory => Icons.inventory_2_outlined,
        HoomiModule.locations => Icons.location_on_outlined,
        HoomiModule.tags => Icons.label_outline,
        HoomiModule.scanner => Icons.qr_code_scanner_outlined,
        HoomiModule.maintenance => Icons.build_outlined,
        HoomiModule.calendar => Icons.calendar_month_outlined,
        HoomiModule.reports => Icons.assessment_outlined,
        HoomiModule.utilities => Icons.bolt_outlined,
        HoomiModule.expenses => Icons.account_balance_wallet_outlined,
        HoomiModule.printing => Icons.print_outlined,
        HoomiModule.recipes => Icons.menu_book_outlined,
        HoomiModule.food => Icons.kitchen_outlined,
        HoomiModule.supplies => Icons.shopping_basket_outlined,
        HoomiModule.shopping => Icons.shopping_cart_outlined,
        HoomiModule.subscriptionTracker => Icons.subscriptions_outlined,
        HoomiModule.templates => Icons.dashboard_customize_outlined,
      };
}

/// Modules always available regardless of the user's `enabled_modules` list.
const Set<HoomiModule> coreModules = <HoomiModule>{
  HoomiModule.inventory,
  HoomiModule.locations,
  HoomiModule.tags,
  HoomiModule.scanner,
};