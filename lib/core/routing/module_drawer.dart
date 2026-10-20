import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/_shared/module_definitions.dart';
import '../../features/_shared/providers.dart';
import '../../features/payments/models/subscription_models.dart';
import '../../features/payments/ui/widgets/subscription_guard.dart';
import '../../l10n/app_localizations.dart';
import '../theme/hoomi_spacing.dart';
import 'auth_redirect.dart' show isManifestModuleAllowed;
import 'generated/manifest.dart';
import '../env.dart';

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

bool _isUnder(String route, String path) =>
    route == path || route.startsWith('$path/');

/// The drawer entry path that owns [route]: the longest entry path that is
/// [route] itself or one of its ancestors, so `/expenses/wallets/42` keeps
/// "Accounts" highlighted.
String? _selectedEntryPath(String? route, Iterable<RouteSpec> entries) {
  if (route == null) return null;
  String? best;
  for (final e in entries) {
    if (_isUnder(route, e.path) &&
        (best == null || e.path.length > best.length)) {
      best = e.path;
    }
  }
  return best;
}

/// Build a tree of drawer entries from the flat manifest. Roots are entries
/// whose parent is null or whose parent isn't itself a drawer entry. Children
/// are drawer entries nested under those roots via [RouteSpec.parent].
List<_DrawerNode> _drawerTree(
  String? selectedRoute, {
  Set<String>? enabled,
  Set<String> skipRoutes = const {},
}) {
  final entries = drawerEntries(
    enabled: enabled,
  ).where((e) => !skipRoutes.contains(e.path)).toList();
  final selectedPath = _selectedEntryPath(selectedRoute, entries);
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
        selectedPath: selectedPath,
      ),
  ];
}

class _DrawerNode {
  const _DrawerNode({
    required this.spec,
    required this.children,
    required this.selectedPath,
  });

  final RouteSpec spec;
  final List<RouteSpec> children;

  /// Path of the highlighted drawer entry (see [_selectedEntryPath]).
  final String? selectedPath;

  bool get isLeaf => children.isEmpty;
  bool get isSelected =>
      selectedPath != null && _isUnder(selectedPath!, spec.path);
}

class ModuleDrawer extends ConsumerWidget {
  const ModuleDrawer({super.key, this.selectedRoute, this.onNavigate});

  final String? selectedRoute;
  final void Function(String route)? onNavigate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Drawer(
      child: SafeArea(
        bottom: false,
        child: ModuleNavigationTree(
          selectedRoute: selectedRoute,
          onNavigate: onNavigate,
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
    this.showHeader = true,
    this.enabledModules,
    this.leading = const [],
    this.skipRoutes = const {},
  });

  final String? selectedRoute;
  final void Function(String route)? onNavigate;
  final bool showHeader;
  final Set<String>? enabledModules;

  /// Widgets scrolled above the module entries (e.g. the desktop sidebar's
  /// primary destinations), so short windows scroll instead of overflowing.
  final List<Widget> leading;

  /// Entry paths already shown elsewhere (e.g. in [leading]).
  final Set<String> skipRoutes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return const SizedBox.shrink();

    // ponytail: default to the live provider when caller forgets to pass
    // enabledModules — otherwise drawerEntries() leaks every manifest entry.
    final enabled = enabledModules ?? ref.watch(permittedModulesProvider);

    return ListView(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      children: [
        if (showHeader) _DrawerHeader(title: l10n.appTitle),
        ...leading,
        for (final node in _drawerTree(
          selectedRoute,
          enabled: enabled,
          skipRoutes: skipRoutes,
        ))
          node.isLeaf
              ? _DestinationTile(
                  spec: node.spec,
                  selected: node.spec.path == node.selectedPath,
                  onTap: () => onNavigate?.call(node.spec.path),
                )
              : _ExpandableGroup(
                  key: ValueKey(node.spec.id),
                  node: node,
                  onNavigate: onNavigate,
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.sm,
        HoomiSpacing.md,
        HoomiSpacing.sm,
        HoomiSpacing.md,
      ),
      child: Semantics(
        header: true,
        child: Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

Widget? _premiumLock(BuildContext context, RouteSpec spec) {
  if (!Env.paymentsEnabled || !spec.premium) return null;
  return Icon(
    Icons.lock_outline,
    size: 18,
    color: Theme.of(
      context,
    ).colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
    semanticLabel: AppLocalizations.of(context)!.payTierPremium,
  );
}

Widget _premiumGuard(BuildContext context, RouteSpec spec, Widget child) {
  if (!spec.premium) return child;
  return SubscriptionGuard(
    requiredTier: SubscriptionTier.premium,
    featureName: AppLocalizations.of(context)!.payFeatureModules,
    child: child,
  );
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

    return _premiumGuard(
      context,
      spec,
      ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        leading: Icon(drawerIcon(spec.id)),
        title: Text(
          drawerLabel(spec.id, l10n),
          style: TextStyle(
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        trailing: _premiumLock(context, spec),
        selected: selected,
        selectedColor: theme.colorScheme.primary,
        selectedTileColor: theme.colorScheme.primaryContainer.withValues(
          alpha: 0.4,
        ),
        onTap: onTap,
      ),
    );
  }
}

/// A module with sub-pages. Tapping the row opens the module's own root page
/// (and reveals its sub-pages); the chevron only toggles the sub-pages.
class _ExpandableGroup extends StatefulWidget {
  const _ExpandableGroup({
    super.key,
    required this.node,
    required this.onNavigate,
  });

  final _DrawerNode node;
  final void Function(String route)? onNavigate;

  @override
  State<_ExpandableGroup> createState() => _ExpandableGroupState();
}

class _ExpandableGroupState extends State<_ExpandableGroup> {
  late bool _expanded = widget.node.isSelected;

  @override
  void didUpdateWidget(_ExpandableGroup old) {
    super.didUpdateWidget(old);
    // Follow navigation into the group (e.g. via search or a deep link).
    if (widget.node.isSelected && !old.node.isSelected) _expanded = true;
  }

  @override
  Widget build(BuildContext context) {
    final node = widget.node;
    final l10n = AppLocalizations.of(context)!;
    final materialL10n = MaterialLocalizations.of(context);
    final theme = Theme.of(context);
    final parentSelected = node.isSelected;
    final rootSelected = node.selectedPath == node.spec.path;
    final lock = _premiumLock(context, node.spec);

    final header = ListTile(
      contentPadding: const EdgeInsetsDirectional.only(start: HoomiSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      leading: Icon(drawerIcon(node.spec.id)),
      title: Text(
        drawerLabel(node.spec.id, l10n),
        style: TextStyle(
          fontWeight: parentSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      textColor: parentSelected ? theme.colorScheme.primary : null,
      iconColor: parentSelected ? theme.colorScheme.primary : null,
      selected: rootSelected,
      selectedColor: theme.colorScheme.primary,
      selectedTileColor: theme.colorScheme.primaryContainer.withValues(
        alpha: 0.4,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ?lock,
          IconButton(
            tooltip: _expanded
                ? materialL10n.expandedIconTapHint
                : materialL10n.collapsedIconTapHint,
            icon: AnimatedRotation(
              turns: _expanded ? 0.5 : 0,
              duration: const Duration(milliseconds: 200),
              child: const Icon(Icons.expand_more),
            ),
            onPressed: () => setState(() => _expanded = !_expanded),
          ),
        ],
      ),
      onTap: () {
        setState(() => _expanded = true);
        widget.onNavigate?.call(node.spec.path);
      },
    );

    return _premiumGuard(
      context,
      node.spec,
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          header,
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            alignment: AlignmentDirectional.topStart,
            child: _expanded
                ? Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: HoomiSpacing.md,
                      bottom: HoomiSpacing.xs,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final child in node.children)
                          _DestinationTile(
                            spec: child,
                            selected: child.path == node.selectedPath,
                            onTap: () => widget.onNavigate?.call(child.path),
                          ),
                      ],
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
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
