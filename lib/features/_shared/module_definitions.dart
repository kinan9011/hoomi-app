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
    // The Pantry screen (Food | Supplies switch), not the bare food list:
    // the tab, drawer row, All apps and search open the module's landing
    // page (W8). `/pantry/supplies` still wins as the longer prefix.
    HoomiModule.food => Routes.pantryRoot_,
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

  /// Design name (D6: Items, Rooms, Pantry, Money, Subscriptions …). Use
  /// this wherever a module is named to the user; scanner keeps [label].
  String shortLabel(AppLocalizations l10n) => switch (this) {
    HoomiModule.inventory => l10n.moduleShortItems,
    HoomiModule.locations => l10n.moduleShortRooms,
    HoomiModule.tags => l10n.moduleShortTags,
    HoomiModule.scanner => l10n.scanTitle,
    HoomiModule.maintenance => l10n.moduleShortMaintenance,
    HoomiModule.calendar => l10n.moduleShortCalendar,
    HoomiModule.reports => l10n.moduleShortReports,
    HoomiModule.utilities => l10n.moduleShortUtilities,
    HoomiModule.expenses => l10n.moduleShortMoney,
    HoomiModule.printing => l10n.moduleShortPrinting,
    HoomiModule.recipes => l10n.moduleShortRecipes,
    HoomiModule.food => l10n.moduleShortPantry,
    HoomiModule.supplies => l10n.moduleShortSupplies,
    HoomiModule.shopping => l10n.moduleShortShopping,
    HoomiModule.subscriptionTracker => l10n.moduleShortSubscriptions,
    HoomiModule.templates => l10n.moduleShortTemplates,
    HoomiModule.wardrobe => l10n.moduleShortWardrobe,
  };

  /// One-line blurb (design `desc`) shown in the module picker, All apps and
  /// Settings.
  String description(AppLocalizations l10n) => switch (this) {
    HoomiModule.inventory => l10n.moduleDescItems,
    HoomiModule.locations => l10n.moduleDescRooms,
    HoomiModule.tags => l10n.moduleDescTags,
    HoomiModule.scanner => l10n.scannerModuleDescription,
    HoomiModule.maintenance => l10n.moduleDescMaintenance,
    HoomiModule.calendar => l10n.moduleDescCalendar,
    HoomiModule.reports => l10n.moduleDescReports,
    HoomiModule.utilities => l10n.moduleDescUtilities,
    HoomiModule.expenses => l10n.moduleDescMoney,
    HoomiModule.printing => l10n.moduleDescPrinting,
    HoomiModule.recipes => l10n.moduleDescRecipes,
    HoomiModule.food => l10n.moduleDescPantry,
    HoomiModule.supplies => l10n.moduleDescSupplies,
    HoomiModule.shopping => l10n.moduleDescShopping,
    HoomiModule.subscriptionTracker => l10n.moduleDescSubscriptions,
    HoomiModule.templates => l10n.moduleDescTemplates,
    HoomiModule.wardrobe => l10n.moduleDescWardrobe,
  };

  /// Design hue (`hoomi-core.jsx:5`) for [ModIcon] and module accents.
  /// Scanner has none (it is the Scan button) and returns 0.
  double get hue => switch (this) {
    HoomiModule.inventory => 255,
    HoomiModule.locations => 175,
    HoomiModule.tags => 305,
    HoomiModule.scanner => 0,
    HoomiModule.maintenance => 45,
    HoomiModule.calendar => 10,
    HoomiModule.reports => 230,
    HoomiModule.utilities => 88,
    HoomiModule.expenses => 155,
    HoomiModule.printing => 270,
    HoomiModule.recipes => 60,
    HoomiModule.food => 135,
    HoomiModule.supplies => 205,
    HoomiModule.shopping => 25,
    HoomiModule.subscriptionTracker => 285,
    HoomiModule.templates => 215,
    HoomiModule.wardrobe => 335,
  };

  /// Filled design glyph (D9). [icon] stays the outlined variant.
  IconData get glyph => switch (this) {
    HoomiModule.inventory => Icons.inventory_2_rounded,
    HoomiModule.locations => Icons.meeting_room_rounded,
    HoomiModule.tags => Icons.sell_rounded,
    HoomiModule.scanner => Icons.qr_code_scanner_rounded,
    HoomiModule.maintenance => Icons.build_rounded,
    HoomiModule.calendar => Icons.calendar_month_rounded,
    HoomiModule.reports => Icons.bar_chart_rounded,
    HoomiModule.utilities => Icons.bolt_rounded,
    HoomiModule.expenses => Icons.account_balance_wallet_rounded,
    HoomiModule.printing => Icons.view_in_ar_rounded,
    HoomiModule.recipes => Icons.menu_book_rounded,
    HoomiModule.food => Icons.kitchen_rounded,
    HoomiModule.supplies => Icons.cleaning_services_rounded,
    HoomiModule.shopping => Icons.shopping_cart_rounded,
    HoomiModule.subscriptionTracker => Icons.autorenew_rounded,
    HoomiModule.templates => Icons.content_copy_rounded,
    HoomiModule.wardrobe => Icons.checkroom_rounded,
  };

  /// Design group (All apps / Your apps sections). Null for scanner.
  HoomiModuleGroup? get group => switch (this) {
    HoomiModule.inventory ||
    HoomiModule.locations ||
    HoomiModule.tags ||
    HoomiModule.maintenance ||
    HoomiModule.calendar => HoomiModuleGroup.home,
    HoomiModule.food ||
    HoomiModule.shopping ||
    HoomiModule.recipes ||
    HoomiModule.supplies => HoomiModuleGroup.foodShopping,
    HoomiModule.expenses ||
    HoomiModule.subscriptionTracker ||
    HoomiModule.utilities ||
    HoomiModule.reports => HoomiModuleGroup.money,
    HoomiModule.wardrobe ||
    HoomiModule.printing ||
    HoomiModule.templates => HoomiModuleGroup.hobbies,
    HoomiModule.scanner => null,
  };

  /// Module for a persisted id, or null (unknown / legacy widget id).
  static HoomiModule? fromId(String id) =>
      HoomiModule.values.where((m) => m.id == id).firstOrNull;

  IconData get icon => switch (this) {
    HoomiModule.inventory => Icons.inventory_2_outlined,
    HoomiModule.locations => Icons.meeting_room_outlined,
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

/// Design module groups, in display order (`hoomi-core.jsx:5`).
enum HoomiModuleGroup {
  home,
  foodShopping,
  money,
  hobbies;

  String label(AppLocalizations l10n) => switch (this) {
    HoomiModuleGroup.home => l10n.moduleGroupHome,
    HoomiModuleGroup.foodShopping => l10n.moduleGroupFoodShopping,
    HoomiModuleGroup.money => l10n.moduleGroupMoney,
    HoomiModuleGroup.hobbies => l10n.moduleGroupHobbies,
  };
}

/// Home pseudo-block "Today list" (`hoomi-home.jsx:23`). Not a module: it
/// has its own hue/glyph and can only be a widget.
const String kTodayBlockId = 'today';
const double kTodayBlockHue = 50;
const IconData kTodayBlockGlyph = Icons.wb_sunny_rounded;
