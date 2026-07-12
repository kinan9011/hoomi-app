import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

enum HoomiDestinationSection { primary, pinnedModules, allModules, footer }

class HoomiNavigationDestination {
  const HoomiNavigationDestination({
    required this.id,
    required this.route,
    required this.icon,
    required this.section,
    required this.labelBuilder,
    this.placeholderTitleBuilder,
    this.placeholderBodyBuilder,
    this.requiresPremium = false,
    this.children = const <HoomiNavigationDestination>[],
  });

  final String id;
  final String route;
  final IconData icon;
  final HoomiDestinationSection section;
  final String Function(AppLocalizations l10n) labelBuilder;
  final String Function(AppLocalizations l10n)? placeholderTitleBuilder;
  final String Function(AppLocalizations l10n)? placeholderBodyBuilder;
  final bool requiresPremium;
  // ponytail: kept flat-by-default; only multi-page modules populate children
  final List<HoomiNavigationDestination> children;
}

const signOutRoute = 'sign-out';

// Order MUST match the StatefulShellBranch indices in app_router.dart:
// 0=dashboard, 1=items, 2=locations, 3=more.
const primaryDestinations = <HoomiNavigationDestination>[
  HoomiNavigationDestination(
    id: 'dashboard',
    route: '/dashboard',
    icon: Icons.home_outlined,
    section: HoomiDestinationSection.primary,
    labelBuilder: _dashboardLabel,
    placeholderTitleBuilder: _dashboardPlaceholderTitle,
    placeholderBodyBuilder: _dashboardPlaceholderBody,
  ),
  HoomiNavigationDestination(
    id: 'items',
    route: '/items',
    icon: Icons.inventory_2_outlined,
    section: HoomiDestinationSection.primary,
    labelBuilder: _itemsLabel,
    placeholderTitleBuilder: _itemsPlaceholderTitle,
    placeholderBodyBuilder: _itemsPlaceholderBody,
  ),
  HoomiNavigationDestination(
    id: 'locations',
    route: '/locations',
    icon: Icons.account_tree_outlined,
    section: HoomiDestinationSection.primary,
    labelBuilder: _locationsModuleLabel,
  ),
  HoomiNavigationDestination(
    id: 'more',
    route: '/more',
    icon: Icons.more_horiz_outlined,
    section: HoomiDestinationSection.primary,
    labelBuilder: _moreLabel,
  ),
];

const moduleDestinations = <HoomiNavigationDestination>[
  HoomiNavigationDestination(
    id: 'inventory',
    route: '/items',
    icon: Icons.inventory_2_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _inventoryModuleLabel,
  ),
  HoomiNavigationDestination(
    id: 'locations',
    route: '/locations',
    icon: Icons.account_tree_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _locationsModuleLabel,
  ),
  HoomiNavigationDestination(
    id: 'tags',
    route: '/locations/tags',
    icon: Icons.sell_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _tagsModuleLabel,
  ),
  HoomiNavigationDestination(
    id: 'maintenance',
    route: '/maintenance',
    icon: Icons.build_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _maintenanceModuleLabel,
  ),
  HoomiNavigationDestination(
    id: 'templates',
    route: '/templates',
    icon: Icons.copy_all_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _templatesModuleLabel,
  ),
  HoomiNavigationDestination(
    id: 'calendar',
    route: '/calendar',
    icon: Icons.calendar_today_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _calendarModuleLabel,
  ),
  HoomiNavigationDestination(
    id: 'reports',
    route: '/reports',
    icon: Icons.summarize_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _reportsModuleLabel,
  ),
  HoomiNavigationDestination(
    id: 'pantry',
    route: '/pantry',
    icon: Icons.kitchen_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _pantryModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
    requiresPremium: true,
  ),
  HoomiNavigationDestination(
    id: 'shopping',
    route: '/shopping',
    icon: Icons.shopping_cart_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _shoppingModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
    requiresPremium: true,
  ),
  HoomiNavigationDestination(
    id: 'recipes',
    route: '/recipes',
    icon: Icons.menu_book_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _recipesModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
    requiresPremium: true,
  ),
  HoomiNavigationDestination(
    id: 'threeDPrinting',
    route: '/3d-printing',
    icon: Icons.precision_manufacturing_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _threeDPrintingModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
    requiresPremium: true,
    children: <HoomiNavigationDestination>[
      HoomiNavigationDestination(
        id: 'threeDPrinting.overview',
        route: '/3d-printing',
        icon: Icons.dashboard_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubOverview,
      ),
      HoomiNavigationDestination(
        id: 'threeDPrinting.spools',
        route: '/3d-printing/inventory',
        icon: Icons.inventory_2_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubSpools,
      ),
      HoomiNavigationDestination(
        id: 'threeDPrinting.printers',
        route: '/3d-printing/printers',
        icon: Icons.print_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubPrinters,
      ),
      HoomiNavigationDestination(
        id: 'threeDPrinting.locations',
        route: '/3d-printing/locations',
        icon: Icons.location_on_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubLocations,
      ),
      HoomiNavigationDestination(
        id: 'threeDPrinting.materials',
        route: '/3d-printing/materials',
        icon: Icons.science_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubMaterials,
      ),
      HoomiNavigationDestination(
        id: 'threeDPrinting.manufacturers',
        route: '/3d-printing/manufacturers',
        icon: Icons.factory_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubManufacturers,
      ),
      HoomiNavigationDestination(
        id: 'threeDPrinting.settings',
        route: '/3d-printing/settings',
        icon: Icons.settings_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubSettings,
      ),
    ],
  ),
  HoomiNavigationDestination(
    id: 'subscriptions',
    route: '/subscriptions',
    icon: Icons.receipt_long_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _subscriptionsModuleLabel,
    requiresPremium: true,
    children: <HoomiNavigationDestination>[
      HoomiNavigationDestination(
        id: 'subscriptions.statistics',
        route: '/subscriptions',
        icon: Icons.bar_chart_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubStatistics,
      ),
      HoomiNavigationDestination(
        id: 'subscriptions.subscriptions',
        route: '/subscriptions/all',
        icon: Icons.list_alt_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubSubscriptions,
      ),
      HoomiNavigationDestination(
        id: 'subscriptions.expenses',
        route: '/subscriptions/expenses',
        icon: Icons.attach_money_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubExpensesSub,
      ),
    ],
  ),
  HoomiNavigationDestination(
    id: 'expenses',
    route: '/expenses',
    icon: Icons.account_balance_wallet_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _expensesModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
    requiresPremium: true,
    children: <HoomiNavigationDestination>[
      HoomiNavigationDestination(
        id: 'expenses.overview',
        route: '/expenses',
        icon: Icons.dashboard_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubOverview,
      ),
      HoomiNavigationDestination(
        id: 'expenses.transactions',
        route: '/expenses/wallets/transactions',
        icon: Icons.swap_horiz_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubTransactions,
      ),
      HoomiNavigationDestination(
        id: 'expenses.accounts',
        route: '/expenses/wallets',
        icon: Icons.account_balance_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubAccounts,
      ),
      HoomiNavigationDestination(
        id: 'expenses.categories',
        route: '/expenses/categories',
        icon: Icons.category_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubCategories,
      ),
      HoomiNavigationDestination(
        id: 'expenses.statistics',
        route: '/expenses/statistics',
        icon: Icons.bar_chart_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubStatistics,
      ),
      HoomiNavigationDestination(
        id: 'expenses.map',
        route: '/expenses/map',
        icon: Icons.map_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubMap,
      ),
      HoomiNavigationDestination(
        id: 'expenses.settings',
        route: '/expenses/format',
        icon: Icons.settings_outlined,
        section: HoomiDestinationSection.allModules,
        labelBuilder: _drawerSubSettings,
      ),
    ],
  ),
  HoomiNavigationDestination(
    id: 'utilities',
    route: '/utilities',
    icon: Icons.electrical_services_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _utilitiesModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
    requiresPremium: true,
  ),
  HoomiNavigationDestination(
    id: 'chores',
    route: '/chores',
    icon: Icons.checklist_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _choresModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
    requiresPremium: true,
  ),
  HoomiNavigationDestination(
    id: 'equipment',
    route: '/equipment',
    icon: Icons.handyman_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _equipmentModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
    requiresPremium: true,
  ),
  HoomiNavigationDestination(
    id: 'backups',
    route: '/backups',
    icon: Icons.backup_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _backupsModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
    requiresPremium: true,
  ),
  HoomiNavigationDestination(
    id: 'notifications',
    route: '/notifications',
    icon: Icons.notifications_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _notificationsModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
  ),
  HoomiNavigationDestination(
    id: 'collections',
    route: '/collections',
    icon: Icons.collections_bookmark_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _collectionsModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
    requiresPremium: true,
  ),
];

const footerDestinations = <HoomiNavigationDestination>[
  HoomiNavigationDestination(
    id: 'settings',
    route: '/settings',
    icon: Icons.settings_outlined,
    section: HoomiDestinationSection.footer,
    labelBuilder: _settingsLabel,
    placeholderTitleBuilder: _settingsPlaceholderTitle,
    placeholderBodyBuilder: _settingsPlaceholderBody,
  ),
  HoomiNavigationDestination(
    id: 'signOut',
    route: signOutRoute,
    icon: Icons.logout_outlined,
    section: HoomiDestinationSection.footer,
    labelBuilder: _signOutLabel,
  ),
];

const allNavigationDestinations = <HoomiNavigationDestination>[
  ...primaryDestinations,
  ...moduleDestinations,
  ...footerDestinations,
];

HoomiNavigationDestination? destinationByRoute(String route) {
  for (final destination in allNavigationDestinations) {
    if (destination.route == route) {
      return destination;
    }
  }
  return null;
}

String _dashboardLabel(AppLocalizations l10n) => l10n.home;
String _itemsLabel(AppLocalizations l10n) => l10n.items;
String _moreLabel(AppLocalizations l10n) => l10n.more;
String _settingsLabel(AppLocalizations l10n) => l10n.settings;
String _signOutLabel(AppLocalizations l10n) => l10n.signOut;
String _dashboardPlaceholderTitle(AppLocalizations l10n) =>
    l10n.dashboardPlaceholderTitle;
String _dashboardPlaceholderBody(AppLocalizations l10n) =>
    l10n.dashboardPlaceholderBody;
String _itemsPlaceholderTitle(AppLocalizations l10n) =>
    l10n.itemsPlaceholderTitle;
String _itemsPlaceholderBody(AppLocalizations l10n) =>
    l10n.itemsPlaceholderBody;
String _settingsPlaceholderTitle(AppLocalizations l10n) =>
    l10n.settingsPlaceholderTitle;
String _settingsPlaceholderBody(AppLocalizations l10n) =>
    l10n.settingsPlaceholderBody;
String _modulePlaceholderTitle(AppLocalizations l10n) =>
    l10n.modulePlaceholderTitle;
String _modulePlaceholderBody(AppLocalizations l10n) =>
    l10n.modulePlaceholderBody;
String _inventoryModuleLabel(AppLocalizations l10n) => l10n.inventoryModule;
String _locationsModuleLabel(AppLocalizations l10n) => l10n.locationsModule;
String _tagsModuleLabel(AppLocalizations l10n) => 'Tags';
String _pantryModuleLabel(AppLocalizations l10n) => l10n.pantryModule;
String _shoppingModuleLabel(AppLocalizations l10n) => l10n.shoppingModule;
String _recipesModuleLabel(AppLocalizations l10n) => l10n.recipesModule;
String _threeDPrintingModuleLabel(AppLocalizations l10n) =>
    l10n.threeDPrintingModule;
String _subscriptionsModuleLabel(AppLocalizations l10n) =>
    l10n.subscriptionsModule;
String _choresModuleLabel(AppLocalizations l10n) => l10n.choresModule;
String _equipmentModuleLabel(AppLocalizations l10n) => l10n.equipmentModule;
String _backupsModuleLabel(AppLocalizations l10n) => l10n.backupsModule;
String _notificationsModuleLabel(AppLocalizations l10n) =>
    l10n.notificationsModule;
String _collectionsModuleLabel(AppLocalizations l10n) => l10n.collectionsModule;
String _utilitiesModuleLabel(AppLocalizations l10n) => l10n.utilities;
String _maintenanceModuleLabel(AppLocalizations l10n) => l10n.maintenanceModule;
String _templatesModuleLabel(AppLocalizations l10n) => l10n.templatesModule;
String _calendarModuleLabel(AppLocalizations l10n) => l10n.calendarModule;
String _reportsModuleLabel(AppLocalizations l10n) => l10n.reportsModule;
String _expensesModuleLabel(AppLocalizations l10n) => l10n.expensesModule;
String _drawerSubOverview(AppLocalizations l10n) => l10n.drawerSubOverview;
String _drawerSubTransactions(AppLocalizations l10n) =>
    l10n.drawerSubTransactions;
String _drawerSubAccounts(AppLocalizations l10n) => l10n.drawerSubAccounts;
String _drawerSubCategories(AppLocalizations l10n) => l10n.drawerSubCategories;
String _drawerSubStatistics(AppLocalizations l10n) => l10n.drawerSubStatistics;
String _drawerSubMap(AppLocalizations l10n) => l10n.drawerSubMap;
String _drawerSubSettings(AppLocalizations l10n) => l10n.drawerSubSettings;
String _drawerSubSpools(AppLocalizations l10n) => l10n.drawerSubSpools;
String _drawerSubPrinters(AppLocalizations l10n) => l10n.drawerSubPrinters;
String _drawerSubLocations(AppLocalizations l10n) => l10n.drawerSubLocations;
String _drawerSubMaterials(AppLocalizations l10n) => l10n.drawerSubMaterials;
String _drawerSubManufacturers(AppLocalizations l10n) =>
    l10n.drawerSubManufacturers;
String _drawerSubSubscriptions(AppLocalizations l10n) =>
    l10n.drawerSubSubscriptions;
String _drawerSubExpensesSub(AppLocalizations l10n) =>
    l10n.drawerSubExpensesSub;
