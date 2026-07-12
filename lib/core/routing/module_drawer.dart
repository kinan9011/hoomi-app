import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/auth_controller.dart';
import '../../features/payments/models/subscription_models.dart';
import '../../features/payments/ui/widgets/subscription_guard.dart';
import '../../l10n/app_localizations.dart';
import '../theme/hoomi_spacing.dart';
import 'generated/manifest.dart';

const String _signOutRouteId = 'signOut';
const String _signOutPath = 'sign-out';

final RouteSpec _signOutDestination = RouteSpec(
  id: _signOutRouteId,
  path: _signOutPath,
  module: 'footer',
  screenFactory: (_, _) => const SizedBox.shrink(),
  fullscreen: false,
  showInDrawer: false,
  primary: false,
  premium: false,
);

/// Drawer entries — sourced from the manifest, filtering on [showInDrawer].
List<RouteSpec> drawerEntries() =>
    routeManifest.where((r) => r.showInDrawer).toList(growable: false);

/// Footer entries — settings (real route) plus a synthetic sign-out action.
/// Sign-out is not a route, so it lives outside the manifest.
List<RouteSpec> footerEntries() {
  final settings = routeManifest.where((r) => r.id == 'settings').firstOrNull;
  return [
    if (settings != null) settings,
    _signOutDestination,
  ];
}

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}

class ModuleDrawer extends ConsumerWidget {
  const ModuleDrawer({super.key, this.selectedRoute, this.onNavigate});

  final String? selectedRoute;
  final void Function(String route)? onNavigate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSuperuser =
        ref.watch(authControllerProvider).user?.isSuperuser ?? false;

    return Drawer(
      child: SafeArea(
        bottom: false,
        child: ModuleNavigationTree(
          selectedRoute: selectedRoute,
          onNavigate: onNavigate,
          isSuperuser: isSuperuser,
          onSignOut: () {
            ref.read(authControllerProvider.notifier).logout();
          },
        ),
      ),
    );
  }
}

class ModuleNavigationTree extends StatelessWidget {
  const ModuleNavigationTree({
    super.key,
    this.selectedRoute,
    this.onNavigate,
    this.onSignOut,
    this.showHeader = true,
    this.isSuperuser = false,
  });

  final String? selectedRoute;
  final void Function(String route)? onNavigate;
  final VoidCallback? onSignOut;
  final bool showHeader;
  final bool isSuperuser;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return const SizedBox.shrink();

    return ListView(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      children: [
        if (showHeader) _DrawerHeader(title: l10n.appTitle),
        ...drawerEntries().map(
          (spec) => _DestinationTile(
            spec: spec,
            selected: spec.path == selectedRoute,
            onTap: () => onNavigate?.call(spec.path),
          ),
        ),
        if (isSuperuser) ...[
          const SizedBox(height: HoomiSpacing.md),
          const Divider(),
          _AdminSection(
            selectedRoute: selectedRoute,
            onTap: () => onNavigate?.call('/admin/users'),
          ),
        ],
        const SizedBox(height: HoomiSpacing.lg),
        const Divider(),
        ...footerEntries().map(
          (spec) => _FooterTile(
            spec: spec,
            selected: spec.path == selectedRoute,
            onTap: spec.id == _signOutRouteId
                ? () => onSignOut?.call()
                : () => onNavigate?.call(spec.path),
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
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
            semanticsLabel: 'Application title: $title',
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
      ],
    );
  }
}

class _AdminSection extends StatelessWidget {
  const _AdminSection({
    required this.selectedRoute,
    required this.onTap,
  });

  final String? selectedRoute;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isSelected = selectedRoute?.startsWith('/admin') ?? false;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.sm,
            vertical: HoomiSpacing.xs,
          ),
          child: Text(
            l10n.adminDrawerLabel,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.error,
            ),
          ),
        ),
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          leading: Icon(
            Icons.admin_panel_settings_outlined,
            color: theme.colorScheme.error,
          ),
          title: Text(l10n.adminPanelTitle),
          selected: isSelected,
          selectedTileColor: theme.colorScheme.errorContainer.withOpacity(0.3),
          onTap: onTap,
        ),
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
    final label = _drawerLabel(spec.id, l10n);

    final tile = ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      leading: Icon(_drawerIcon(spec.id)),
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
              color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5),
              semanticLabel: 'Requires Premium Subscription',
            )
          : null,
      selected: selected,
      selectedColor: theme.colorScheme.primary,
      selectedTileColor: theme.colorScheme.primaryContainer.withOpacity(0.4),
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
    final l10n = AppLocalizations.of(context)!;
    final label = spec.id == _signOutRouteId
        ? l10n.signOut
        : l10n.settings;
    final theme = Theme.of(context);

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      leading: Icon(_drawerIcon(spec.id)),
      title: Text(
        label,
        style: TextStyle(
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: selected,
      selectedColor: theme.colorScheme.primary,
      selectedTileColor: theme.colorScheme.primaryContainer.withOpacity(0.4),
      onTap: onTap,
    );
  }
}

IconData _drawerIcon(String id) {
  switch (id) {
    case 'pantryRoot':
      return Icons.kitchen_outlined;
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
    case 'utilitiesRoot':
      return Icons.electrical_services_outlined;
    case 'subscriptionTrackerRoot':
      return Icons.receipt_long_outlined;
    case 'settings':
      return Icons.settings_outlined;
    case _signOutRouteId:
      return Icons.logout_outlined;
    default:
      return Icons.circle_outlined;
  }
}

String _drawerLabel(String id, AppLocalizations l10n) {
  switch (id) {
    case 'pantryRoot':
      return l10n.pantryModule;
    case 'shoppingRoot':
      return l10n.shoppingModule;
    case 'shoppingStores':
      return l10n.shoppingStoresTitle;
    case 'recipesRoot':
      return l10n.recipesModule;
    case 'printingRoot':
      return l10n.threeDPrintingModule;
    case 'printingPrinters':
      return l10n.drawerSubPrinters;
    case 'utilitiesRoot':
      return l10n.utilities;
    case 'subscriptionTrackerRoot':
      return l10n.subscriptionsModule;
    default:
      return id;
  }
}
