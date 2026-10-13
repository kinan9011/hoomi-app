import 'package:flutter/material.dart';

import '../../core/routing/generated/manifest.dart';
import '../../l10n/app_localizations.dart';
import '../../core/env.dart';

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
  templates,
  wardrobe;

  String get id => name;

  bool get isCore => const <HoomiModule>{
    HoomiModule.inventory,
    HoomiModule.locations,
    HoomiModule.tags,
    HoomiModule.scanner,
  }.contains(this);

  /// Permission the backend requires for the whole module; without it the
  /// module is hidden (drawer, More, dashboard) and its routes redirect.
  String? get requiredPermission => switch (this) {
    HoomiModule.reports => 'reports:view',
    _ => null,
  };

  /// Whether this module's root route requires a paid tier.
  ///
  /// Derived from the generated manifest instead of hardcoded so it can
  /// never drift from `manifest.yaml`.
  bool get isPremium =>
      Env.paymentsEnabled &&
      routeManifest.any((s) => s.path == rootRoute && s.premium);

  /// Landing route for the module.
  String get rootRoute => switch (this) {
    HoomiModule.inventory => Routes.items_,
    HoomiModule.locations => Routes.locations_,
    HoomiModule.tags => Routes.tags_,
    HoomiModule.scanner => Routes.scan_,
    HoomiModule.maintenance => Routes.maintenance_,
    HoomiModule.calendar => Routes.calendar_,
    HoomiModule.reports => Routes.reports_,
    HoomiModule.utilities => Routes.utilitiesRoot_,
    HoomiModule.expenses => Routes.expensesRoot_,
    HoomiModule.printing => Routes.printingRoot_,
    HoomiModule.recipes => Routes.recipesRoot_,
    HoomiModule.food => Routes.pantryFood_,
    HoomiModule.supplies => Routes.pantrySupplies_,
    HoomiModule.shopping => Routes.shoppingRoot_,
    HoomiModule.subscriptionTracker => Routes.subscriptionTrackerRoot_,
    HoomiModule.templates => Routes.templatesRoot_,
    HoomiModule.wardrobe => Routes.wardrobeRoot_,
  };

  String label(AppLocalizations l10n) => switch (this) {
    HoomiModule.inventory => l10n.inventoryModule,
    HoomiModule.locations => l10n.locationsModule,
    HoomiModule.tags => l10n.navTags,
    HoomiModule.scanner => l10n.scanTitle,
    HoomiModule.maintenance => l10n.maintenanceModule,
    HoomiModule.calendar => l10n.calendarModule,
    HoomiModule.reports => l10n.reportsModule,
    HoomiModule.utilities => l10n.utilitiesTitle,
    HoomiModule.expenses => l10n.expensesModule,
    HoomiModule.printing => l10n.threeDPrintingModule,
    HoomiModule.recipes => l10n.recipesModule,
    HoomiModule.food => l10n.foodModule,
    HoomiModule.supplies => l10n.suppliesModule,
    HoomiModule.shopping => l10n.shoppingModule,
    HoomiModule.subscriptionTracker => l10n.subTrackerModule,
    HoomiModule.templates => l10n.templatesModule,
    HoomiModule.wardrobe => l10n.wardrobeModule,
  };

  /// One-line blurb shown in the onboarding module picker and Settings.
  String description(AppLocalizations l10n) => switch (this) {
    HoomiModule.inventory => l10n.inventoryModuleDescription,
    HoomiModule.locations => l10n.locationsModuleDescription,
    HoomiModule.tags => l10n.tagsModuleDescription,
    HoomiModule.scanner => l10n.scannerModuleDescription,
    HoomiModule.maintenance => l10n.maintenanceModuleDescription,
    HoomiModule.calendar => l10n.calendarModuleDescription,
    HoomiModule.reports => l10n.reportsModuleDescription,
    HoomiModule.utilities => l10n.utilitiesModuleDescription,
    HoomiModule.expenses => l10n.expensesModuleDescription,
    HoomiModule.printing => l10n.printingModuleDescription,
    HoomiModule.recipes => l10n.recipesModuleDescription,
    HoomiModule.food => l10n.foodModuleDescription,
    HoomiModule.supplies => l10n.suppliesModuleDescription,
    HoomiModule.shopping => l10n.shoppingModuleDescription,
    HoomiModule.subscriptionTracker =>
      l10n.subscriptionTrackerModuleDescription,
    HoomiModule.templates => l10n.templatesModuleDescription,
    HoomiModule.wardrobe => l10n.wardrobeModuleDescription,
  };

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
    HoomiModule.wardrobe => Icons.checkroom_outlined,
  };
}

/// Modules always available regardless of the user's `enabled_modules` list.
const Set<HoomiModule> coreModules = <HoomiModule>{
  HoomiModule.inventory,
  HoomiModule.locations,
  HoomiModule.tags,
  HoomiModule.scanner,
};
