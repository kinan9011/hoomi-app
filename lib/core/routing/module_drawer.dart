import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/auth_controller.dart';
import '../../features/payments/models/subscription_models.dart';
import '../../features/payments/ui/widgets/subscription_guard.dart';
import '../../l10n/app_localizations.dart';
import '../theme/hoomi_spacing.dart';
import 'navigation_destinations.dart';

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
        child: ModuleNavigationSections(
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

class ModuleNavigationSections extends StatelessWidget {
  const ModuleNavigationSections({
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
    final l10n = AppLocalizations.of(context)!;

    return ListView(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      children: [
        if (showHeader) ...[
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.sm,
              vertical: HoomiSpacing.xs,
            ),
            child: Text(
              l10n.appTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
        ],
        _DestinationSection(
          title: l10n.pinnedModules,
          destinations: pinnedModuleDestinations,
          selectedRoute: selectedRoute,
          onTap: _handleTap,
        ),
        const SizedBox(height: HoomiSpacing.md),
        _DestinationSection(
          title: l10n.allModules,
          destinations: allModuleDestinations,
          selectedRoute: selectedRoute,
          onTap: _handleTap,
        ),
        if (isSuperuser) ...[
          const SizedBox(height: HoomiSpacing.md),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
            child: Text(
              l10n.adminDrawerLabel,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            ),
            leading: const Icon(Icons.admin_panel_settings_outlined),
            title: Text(l10n.adminPanelTitle),
            selected: selectedRoute?.startsWith('/admin') ?? false,
            onTap: () => _handleTap('/admin/users'),
          ),
        ],
        const SizedBox(height: HoomiSpacing.lg),
        const Divider(),
        ...footerDestinations.map(
          (destination) => _DestinationTile(
            destination: destination,
            label: destination.labelBuilder(l10n),
            selected: destination.route == selectedRoute,
            onTap: () {
              if (destination.route == signOutRoute) {
                onSignOut?.call();
              } else {
                _handleTap(destination.route);
              }
            },
          ),
        ),
      ],
    );
  }

  void _handleTap(String route) {
    onNavigate?.call(route);
  }
}

class _DestinationSection extends StatelessWidget {
  const _DestinationSection({
    required this.title,
    required this.destinations,
    required this.selectedRoute,
    required this.onTap,
  });

  final String title;
  final List<HoomiNavigationDestination> destinations;
  final String? selectedRoute;
  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
          child: Text(title, style: Theme.of(context).textTheme.titleSmall),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        ...destinations.map(
          (destination) => _DestinationTile(
            destination: destination,
            label: destination.labelBuilder(l10n),
            selected: destination.route == selectedRoute,
            onTap: () => onTap(destination.route),
          ),
        ),
      ],
    );
  }
}

class _DestinationTile extends StatelessWidget {
  const _DestinationTile({
    required this.destination,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final HoomiNavigationDestination destination;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tile = ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      leading: Icon(destination.icon),
      title: Text(label),
      selected: selected,
      onTap: onTap,
    );

    if (!destination.requiresPremium) {
      return tile;
    }

    return SubscriptionGuard(
      requiredTier: SubscriptionTier.premium,
      featureName: l10n.payFeatureModules,
      child: tile,
    );
  }
}
