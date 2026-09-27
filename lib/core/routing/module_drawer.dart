import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/_shared/providers.dart';
import '../../features/auth/auth_controller.dart';
import '../../features/payments/models/subscription_models.dart';
import '../../features/payments/ui/widgets/subscription_guard.dart';
import '../../l10n/app_localizations.dart';
import '../theme/hoomi_spacing.dart';
import 'generated/manifest.dart';

const String _signOutRouteId = 'signOut';

/// Drawer entries — sourced from the manifest, filtering on [showInDrawer].
///
/// When [enabled] is non-null, also drops entries whose module isn't enabled
/// (treats the synthetic 'footer' module and any non-gateable module as
/// always-visible).
List<RouteSpec> drawerEntries({Set<String>? enabled}) {
  final base = routeManifest.where((r) => r.showInDrawer);
  if (enabled == null) return base.toList(growable: false);
  return base
      .where((r) => _isModuleEnabled(r.module, enabled))
      .toList(growable: false);
}

/// True if a manifest module string is allowed through for the given enabled
/// set. Modules that aren't tracked per-user (sign-out footer, core app
/// sections, admin, standalone subroutes) are always allowed.
bool _isModuleEnabled(String manifestModule, Set<String> enabled) {
  switch (manifestModule) {
    case 'footer':
    case 'standalone':
    case 'dashboard':
    case 'items':
    case 'locations':
    case 'tags':
    case 'settings':
    case 'more':
    case 'profile':
    case 'appearance':
    case 'billing':
    case 'notifications':
    case 'apiKeys':
    case 'admin':
      return true;
    case 'threeDPrinting':
      return enabled.contains('printing');
    case 'pantry':
      // Pantry spans food/supplies/shopping/recipes — show if any is enabled.
      return enabled.contains('food') ||
          enabled.contains('supplies') ||
          enabled.contains('shopping') ||
          enabled.contains('recipes');
    default:
      return enabled.contains(manifestModule);
  }
}

/// Build a tree of drawer entries from the flat manifest. Roots are entries
/// whose parent is null or whose parent isn't itself a drawer entry. Children
/// are drawer entries nested under those roots via [RouteSpec.parent].
List<_DrawerNode> _drawerTree(String? selectedRoute, {Set<String>? enabled}) {
  final entries = drawerEntries(enabled: enabled);
  final byId = {for (final e in entries) e.id: e};
  final children = <String, List<RouteSpec>>{};
  final roots = <RouteSpec>[];
  for (final e in entries) {
    final p = e.parent;
    if (p != null && byId.containsKey(p)) {
      children.putIfAbsent(p, () => []).add(e);
    } else {
      roots.add(e);
    }
  }
  return [
    for (final r in roots)
      _DrawerNode(
        spec: r,
        children: children[r.id] ?? const [],
        selectedRoute: selectedRoute,
      ),
  ];
}

class _DrawerNode {
  const _DrawerNode({
    required this.spec,
    required this.children,
    required this.selectedRoute,
  });

  final RouteSpec spec;
  final List<RouteSpec> children;
  final String? selectedRoute;

  bool get isLeaf => children.isEmpty;
  bool get isSelected =>
      selectedRoute != null && selectedRoute!.startsWith(spec.path);
  bool get isInitiallyExpanded =>
      isSelected && children.any((c) => c.showInDrawer);
}

/// Footer entries — settings (real route) plus a synthetic sign-out action.
/// Sign-out is not a route, so it lives outside the manifest.
List<RouteSpec> footerEntries() {
  return [];
}

class ModuleDrawer extends ConsumerWidget {
  const ModuleDrawer({super.key, this.selectedRoute, this.onNavigate});

  final String? selectedRoute;
  final void Function(String route)? onNavigate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSuperuser =
        ref.watch(authControllerProvider).user?.isSuperuser ?? false;
    final enabled = ref.watch(enabledModulesProvider);

    return Drawer(
      child: SafeArea(
        bottom: false,
        child: ModuleNavigationTree(
          selectedRoute: selectedRoute,
          onNavigate: onNavigate,
          isSuperuser: isSuperuser,
          enabledModules: enabled,
          onSignOut: () {
            ref.read(authControllerProvider.notifier).logout();
          },
        ),
      ),
    );
  }
}

class ModuleNavigationTree extends ConsumerWidget {
  const ModuleNavigationTree({
    super.key,
    this.selectedRoute,
    this.onNavigate,
    this.onSignOut,
    this.showHeader = true,
    this.isSuperuser = false,
    this.enabledModules,
  });

  final String? selectedRoute;
  final void Function(String route)? onNavigate;
  final VoidCallback? onSignOut;
  final bool showHeader;
  final bool isSuperuser;
  final Set<String>? enabledModules;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return const SizedBox.shrink();

    // ponytail: default to the live provider when caller forgets to pass
    // enabledModules — otherwise drawerEntries() leaks every manifest entry.
    final enabled = enabledModules ?? ref.watch(enabledModulesProvider);

    return ListView(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      children: [
        if (showHeader) _DrawerHeader(title: l10n.appTitle),
        ..._drawerTree(selectedRoute, enabled: enabled).map(
          (node) => node.isLeaf
              ? _DestinationTile(
                  spec: node.spec,
                  selected: node.spec.path == selectedRoute,
                  onTap: () => onNavigate?.call(node.spec.path),
                )
              : _ExpandableGroup(node: node, onNavigate: onNavigate),
        ),
        const SizedBox(height: HoomiSpacing.lg),
        const Divider(),
        ...footerEntries().map(
          (spec) => _FooterTile(
            spec: spec,
            selected: spec.path == selectedRoute,
            onTap: () => onNavigate?.call(spec.path),
          ),
        ),
        const SizedBox(height: HoomiSpacing.xl),
      ],
    );
  }
}

class _DrawerHeader extends StatelessWidget {
  const _DrawerHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            left: HoomiSpacing.sm,
            right: HoomiSpacing.sm,
            top: HoomiSpacing.md,
            bottom: HoomiSpacing.sm,
          ),
          child: Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            semanticsLabel: 'Application title: $title',
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
      ],
    );
  }
}

class _DestinationTile extends StatelessWidget {
  const _DestinationTile({
    required this.spec,
    required this.selected,
    required this.onTap,
  });

  final RouteSpec spec;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final label = drawerLabel(spec.id, l10n);

    final tile = ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      leading: Icon(drawerIcon(spec.id)),
      title: Text(
        label,
        style: TextStyle(
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: spec.premium
          ? Icon(
              Icons.lock_outline,
              size: 18,
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
              semanticLabel: 'Requires Premium Subscription',
            )
          : null,
      selected: selected,
      selectedColor: theme.colorScheme.primary,
      selectedTileColor: theme.colorScheme.primaryContainer.withValues(
        alpha: 0.4,
      ),
      onTap: onTap,
    );

    if (!spec.premium) return tile;

    return SubscriptionGuard(
      requiredTier: SubscriptionTier.premium,
      featureName: l10n.payFeatureModules,
      child: tile,
    );
  }
}

class _ExpandableGroup extends StatelessWidget {
  const _ExpandableGroup({required this.node, required this.onNavigate});

  final _DrawerNode node;
  final void Function(String route)? onNavigate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final label = drawerLabel(node.spec.id, l10n);
    final parentSelected = node.isSelected;

    final children = <Widget>[
      for (final child in node.children)
        _DestinationTile(
          spec: child,
          selected: child.path == node.selectedRoute,
          onTap: () => onNavigate?.call(child.path),
        ),
    ];

    final tile = Theme(
      data: theme.copyWith(
        dividerColor: Colors.transparent,
        splashColor: theme.colorScheme.primary.withValues(alpha: 0.08),
        highlightColor: theme.colorScheme.primary.withValues(alpha: 0.05),
      ),
      child: ExpansionTile(
        initiallyExpanded: node.isInitiallyExpanded,
        tilePadding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
        childrenPadding: const EdgeInsets.only(
          left: HoomiSpacing.md,
          bottom: HoomiSpacing.xs,
        ),
        shape: const RoundedRectangleBorder(
          side: BorderSide(color: Colors.transparent),
        ),
        collapsedShape: const RoundedRectangleBorder(
          side: BorderSide(color: Colors.transparent),
        ),
        iconColor: theme.colorScheme.primary,
        collapsedIconColor: theme.colorScheme.onSurfaceVariant,
        title: Text(
          label,
          style: TextStyle(
            fontWeight: parentSelected ? FontWeight.bold : FontWeight.normal,
            color: parentSelected
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurface,
          ),
        ),
        leading: Icon(
          drawerIcon(node.spec.id),
          color: parentSelected
              ? theme.colorScheme.primary
              : theme.colorScheme.onSurface,
        ),
        trailing: node.spec.premium
            ? Icon(
                Icons.lock_outline,
                size: 18,
                color: theme.colorScheme.onSurfaceVariant.withValues(
                  alpha: 0.5,
                ),
                semanticLabel: 'Requires Premium Subscription',
              )
            : null,
        children: children,
      ),
    );

    if (!node.spec.premium) return tile;

    return SubscriptionGuard(
      requiredTier: SubscriptionTier.premium,
      featureName: l10n.payFeatureModules,
      child: tile,
    );
  }
}

class _FooterTile extends StatelessWidget {
  const _FooterTile({
    required this.spec,
    required this.selected,
    required this.onTap,
  });

  final RouteSpec spec;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = spec.id;
    final theme = Theme.of(context);

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      leading: Icon(drawerIcon(spec.id)),
      title: Text(
        label,
        style: TextStyle(
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: selected,
      selectedColor: theme.colorScheme.primary,
      selectedTileColor: theme.colorScheme.primaryContainer.withValues(
        alpha: 0.4,
      ),
      onTap: onTap,
    );
  }
}

/// Public (Wave 4): reused by global search's "Screens" section to render
/// each `drawerEntries()` result the same way the drawer does.
IconData drawerIcon(String id) {
  switch (id) {
    case 'dashboard':
      return Icons.dashboard_outlined;
    case 'pantryRoot':
      return Icons.kitchen_outlined;
    case 'pantryRootScreen':
      return Icons.kitchen_outlined;
    case 'pantryFood':
      return Icons.restaurant_outlined;
    case 'pantrySupplies':
      return Icons.inventory_2_outlined;
    case 'shoppingRoot':
    case 'shoppingRootScreen':
      return Icons.shopping_cart_outlined;
    case 'shoppingStores':
      return Icons.store_outlined;
    case 'recipesRoot':
    case 'recipesRootScreen':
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
    case _signOutRouteId:
      return Icons.logout_outlined;
    default:
      return Icons.circle_outlined;
  }
}

/// Public (Wave 4): see [drawerIcon].
String drawerLabel(String id, AppLocalizations l10n) {
  switch (id) {
    case 'dashboard':
      return l10n.dashboardTitle;
    case 'pantryRoot':
      return l10n.pantryModule;
    case 'pantryRootScreen':
      return l10n.pantryModule;
    case 'pantryFood':
      return l10n.foodModule;
    case 'pantrySupplies':
      return l10n.pantrySuppliesTitle;
    case 'shoppingRoot':
      return l10n.shoppingModule;
    case 'shoppingRootScreen':
      return l10n.shoppingModule;
    case 'shoppingStores':
      return l10n.shoppingStoresTitle;
    case 'recipesRoot':
      return l10n.recipesModule;
    case 'recipesRootScreen':
      return l10n.recipesModule;
    case 'printingRoot':
      return l10n.threeDPrintingModule;
    case 'printingPrinters':
      return l10n.drawerSubPrinters;
    case 'printingSettings':
      return l10n.printingSettingsTitle;
    case 'printingInventory':
      return l10n.printingInventoryTitle;
    case 'utilitiesRoot':
      return l10n.utilities;
    case 'subscriptionTrackerRoot':
      return l10n.subscriptionsModule;
    case 'expensesRoot':
      return l10n.expensesModule;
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
      return l10n.wardrobeModule;
    case 'tags':
      return l10n.navTags;
    case 'maintenance':
      return l10n.maintenanceModule;
    case 'calendar':
      return l10n.calendarModule;
    case 'reports':
      return l10n.reportsModule;
    case 'templatesRoot':
      return l10n.templatesModule;
    default:
      return id;
  }
}
