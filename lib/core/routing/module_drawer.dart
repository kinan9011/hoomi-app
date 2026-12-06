import 'package:flutter/material.dart';

import '../../features/_shared/module_definitions.dart';
import '../../l10n/app_localizations.dart';
import 'auth_redirect.dart' show isManifestModuleAllowed;
import 'generated/manifest.dart';

/// Drawer entries — sourced from the manifest, filtering on [showInDrawer].
///
/// When [enabled] is non-null, also drops entries whose module isn't enabled
/// (non-gateable modules are always visible).
List<RouteSpec> drawerEntries({Set<String>? enabled}) {
  final base = routeManifest.where((r) => r.showInDrawer);
  if (enabled == null) return base.toList(growable: false);
  return base
      .where((r) => isManifestModuleAllowed(r.module, enabled))
      .toList(growable: false);
}

/// Icon for a manifest menu entry; global search's "Screens" section and the
/// shell's module sub-page rows (`module_nav_tree.dart`) use it.
IconData drawerIcon(String id) {
  switch (id) {
    case 'dashboard':
      return Icons.dashboard_outlined;
    case 'pantryRoot':
      return Icons.kitchen_outlined;
    case 'pantryFood':
      return Icons.restaurant_outlined;
    case 'pantrySupplies':
      return Icons.inventory_2_outlined;
    case 'shoppingRoot':
      return Icons.shopping_cart_outlined;
    case 'shoppingStores':
      return Icons.store_outlined;
    case 'recipesRoot':
      return Icons.menu_book_outlined;
    case 'printingRoot':
      return Icons.precision_manufacturing_outlined;
    case 'printingPrinters':
      return Icons.print_outlined;
    case 'printingSettings':
      return Icons.tune_outlined;
    case 'printingInventory':
      return Icons.layers_outlined;
    case 'utilitiesRoot':
      return Icons.electrical_services_outlined;
    case 'subscriptionTrackerRoot':
      return Icons.receipt_long_outlined;
    case 'expensesRoot':
      return Icons.account_balance_wallet_outlined;
    case 'expensesWallets':
      return Icons.account_balance_wallet_outlined;
    case 'expensesTransactionsList':
      return Icons.swap_horiz_outlined;
    case 'expensesCategories':
      return Icons.category_outlined;
    case 'expensesBudgets':
      return Icons.savings_outlined;
    case 'expensesTags':
      return Icons.local_offer_outlined;
    case 'expensesTemplates':
      return Icons.description_outlined;
    case 'expensesFormat':
      return Icons.tune_outlined;
    case 'expensesSettings':
      return Icons.settings_outlined;
    case 'expensesStatistics':
      return Icons.bar_chart_outlined;
    case 'expensesMap':
      return Icons.map_outlined;
    case 'expensesClusters':
      return Icons.hub_outlined;
    case 'expensesEnvelopes':
      return Icons.mail_outline;
    case 'expensesMcp':
      return Icons.smart_toy_outlined;
    case 'settings':
      return Icons.settings_outlined;
    case 'wardrobeRoot':
      return Icons.checkroom_outlined;
    case 'tags':
      return Icons.label_outline;
    case 'maintenance':
      return Icons.build_outlined;
    case 'calendar':
      return Icons.calendar_month_outlined;
    case 'reports':
      return Icons.assessment_outlined;
    case 'templatesRoot':
      return Icons.dashboard_customize_outlined;
    default:
      return Icons.circle_outlined;
  }
}

/// Public (Wave 4): see [drawerIcon].
String drawerLabel(String id, AppLocalizations l10n) {
  switch (id) {
    case 'dashboard':
      return l10n.dashboardTitle;
    case 'items':
      return l10n.moduleShortItems;
    case 'locations':
      return l10n.moduleShortRooms;
    case 'more':
      return l10n.more;
    case 'pantryRoot':
      return HoomiModule.food.shortLabel(l10n);
    case 'pantryFood':
      return l10n.foodModule;
    case 'pantrySupplies':
      return HoomiModule.supplies.shortLabel(l10n);
    case 'shoppingRoot':
      return HoomiModule.shopping.shortLabel(l10n);
    case 'shoppingStores':
      return l10n.shoppingStoresTitle;
    case 'recipesRoot':
      return HoomiModule.recipes.shortLabel(l10n);
    case 'printingRoot':
      return HoomiModule.printing.shortLabel(l10n);
    case 'printingPrinters':
      return l10n.drawerSubPrinters;
    case 'printingSettings':
      return l10n.printingSettingsTitle;
    case 'printingInventory':
      return l10n.printingInventoryTitle;
    case 'utilitiesRoot':
      return HoomiModule.utilities.shortLabel(l10n);
    case 'subscriptionTrackerRoot':
      return HoomiModule.subscriptionTracker.shortLabel(l10n);
    case 'expensesRoot':
      return HoomiModule.expenses.shortLabel(l10n);
    case 'expensesWallets':
      return l10n.drawerSubAccounts;
    case 'expensesTransactionsList':
      return l10n.drawerSubTransactions;
    case 'expensesCategories':
      return l10n.drawerSubCategories;
    case 'expensesBudgets':
      return l10n.drawerSubBudgets;
    case 'expensesTags':
      return l10n.drawerSubTags;
    case 'expensesTemplates':
      return l10n.drawerSubTemplates;
    case 'expensesFormat':
      return l10n.drawerSubFormat;
    case 'expensesSettings':
      return l10n.expensesSettingsTitle;
    case 'expensesStatistics':
      return l10n.expensesStatisticsTitle;
    case 'expensesMap':
      return l10n.expensesMapTitle;
    case 'expensesClusters':
      return l10n.expensesClustersTitle;
    case 'expensesEnvelopes':
      return l10n.expensesEnvelopesTitle;
    case 'expensesMcp':
      return l10n.expensesMcpTitle;
    case 'wardrobeRoot':
      return HoomiModule.wardrobe.shortLabel(l10n);
    case 'tags':
      return HoomiModule.tags.shortLabel(l10n);
    case 'maintenance':
      return HoomiModule.maintenance.shortLabel(l10n);
    case 'calendar':
      return HoomiModule.calendar.shortLabel(l10n);
    case 'reports':
      return HoomiModule.reports.shortLabel(l10n);
    case 'templatesRoot':
      return HoomiModule.templates.shortLabel(l10n);
    case 'settings':
      return l10n.settingsTitle;
    default:
      return id;
  }
}
