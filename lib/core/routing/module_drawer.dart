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
    final isSuperuser = ref.watch(authControllerProvider).user?.isSuperuser ?? false;

    return Drawer(
      child: SafeArea(
        bottom: false,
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
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return const SizedBox.shrink();

    return ListView(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      children: [
        if (showHeader) _DrawerHeader(title: l10n.appTitle),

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
          _AdminSection(
            selectedRoute: selectedRoute,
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
        const SizedBox(height: HoomiSpacing.xl),
      ],
    );
  }

  void _handleTap(String route) {
    onNavigate?.call(route);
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
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.sm,
            vertical: HoomiSpacing.xs,
          ),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            semanticsLabel: 'Section: $title',
          ),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        ...destinations.map(
              (destination) => Padding(
            padding: const EdgeInsets.only(bottom: 2.0),
            child: _DestinationTile(
              destination: destination,
              label: destination.labelBuilder(l10n),
              selected: destination.route == selectedRoute,
              onTap: () => onTap(destination.route),
            ),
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
    final theme = Theme.of(context);

    final tile = ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      leading: Icon(destination.icon),
      title: Text(
        label,
        style: TextStyle(
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: destination.requiresPremium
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