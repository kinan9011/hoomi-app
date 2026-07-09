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
  });

  final String id;
  final String route;
  final IconData icon;
  final HoomiDestinationSection section;
  final String Function(AppLocalizations l10n) labelBuilder;
  final String Function(AppLocalizations l10n)? placeholderTitleBuilder;
  final String Function(AppLocalizations l10n)? placeholderBodyBuilder;
  final bool requiresPremium;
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

const pinnedModuleDestinations = <HoomiNavigationDestination>[
  HoomiNavigationDestination(
    id: 'inventory',
    route: '/items',
    icon: Icons.inventory_2_outlined,
    section: HoomiDestinationSection.pinnedModules,
    labelBuilder: _inventoryModuleLabel,
  ),
  HoomiNavigationDestination(
    id: 'locations',
    route: '/locations',
    icon: Icons.account_tree_outlined,
    section: HoomiDestinationSection.pinnedModules,
    labelBuilder: _locationsModuleLabel,
  ),
  HoomiNavigationDestination(
    id: 'tags',
    route: '/locations/tags',
    icon: Icons.sell_outlined,
    section: HoomiDestinationSection.pinnedModules,
    labelBuilder: _tagsModuleLabel,
  ),
  HoomiNavigationDestination(
    id: 'maintenance',
    route: '/maintenance',
    icon: Icons.build_outlined,
    section: HoomiDestinationSection.pinnedModules,
    labelBuilder: _maintenanceModuleLabel,
  ),
  HoomiNavigationDestination(
    id: 'templates',
    route: '/templates',
    icon: Icons.copy_all_outlined,
    section: HoomiDestinationSection.pinnedModules,
    labelBuilder: _templatesModuleLabel,
  ),
  HoomiNavigationDestination(
    id: 'calendar',
    route: '/calendar',
    icon: Icons.calendar_today_outlined,
    section: HoomiDestinationSection.pinnedModules,
    labelBuilder: _calendarModuleLabel,
  ),
  HoomiNavigationDestination(
    id: 'reports',
    route: '/reports',
    icon: Icons.summarize_outlined,
    section: HoomiDestinationSection.pinnedModules,
    labelBuilder: _reportsModuleLabel,
  ),
  HoomiNavigationDestination(
    id: 'pantry',
    route: '/pantry',
    icon: Icons.kitchen_outlined,
    section: HoomiDestinationSection.pinnedModules,
    labelBuilder: _pantryModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
    requiresPremium: true,
  ),
  HoomiNavigationDestination(
    id: 'shopping',
    route: '/shopping',
    icon: Icons.shopping_cart_outlined,
    section: HoomiDestinationSection.pinnedModules,
    labelBuilder: _shoppingModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
    requiresPremium: true,
  ),
  HoomiNavigationDestination(
    id: 'recipes',
    route: '/recipes',
    icon: Icons.menu_book_outlined,
    section: HoomiDestinationSection.pinnedModules,
    labelBuilder: _recipesModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
    requiresPremium: true,
  ),
];

const allModuleDestinations = <HoomiNavigationDestination>[
  HoomiNavigationDestination(
    id: 'threeDPrinting',
    route: '/3d-printing',
    icon: Icons.precision_manufacturing_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _threeDPrintingModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
    requiresPremium: true,
  ),
  HoomiNavigationDestination(
    id: 'subscriptionTracker',
    route: '/subscription-tracker',
    icon: Icons.receipt_long_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _subscriptionTrackerModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
    requiresPremium: true,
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

const moduleDestinations = <HoomiNavigationDestination>[
  ...pinnedModuleDestinations,
  ...allModuleDestinations,
];

const allNavigationDestinations = <HoomiNavigationDestination>[
  ...primaryDestinations,
  ...pinnedModuleDestinations,
  ...allModuleDestinations,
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
String _subscriptionTrackerModuleLabel(AppLocalizations l10n) =>
    l10n.subTrackerModule;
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
