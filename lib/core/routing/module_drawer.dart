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

class ModuleNavigationTree extends StatefulWidget {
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
  State<ModuleNavigationTree> createState() => _ModuleNavigationTreeState();
}

class _ModuleNavigationTreeState extends State<ModuleNavigationTree> {
  final Set<String> _expandedIds = <String>{};

  @override
  void initState() {
    super.initState();
    _autoExpandFromSelection();
  }

  @override
  void didUpdateWidget(covariant ModuleNavigationTree oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedRoute != widget.selectedRoute) {
      _autoExpandFromSelection();
    }
  }

  void _autoExpandFromSelection() {
    final selected = widget.selectedRoute;
    if (selected == null) return;
    for (final destination in moduleDestinations) {
      if (destination.children.isEmpty) continue;
      if (selected == destination.route ||
          selected.startsWith('${destination.route}/')) {
        _expandedIds.add(destination.id);
      }
    }
  }

  void _handleTap(String route) {
    widget.onNavigate?.call(route);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return const SizedBox.shrink();

    return ListView(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      children: [
        if (widget.showHeader) _DrawerHeader(title: l10n.appTitle),
        ...moduleDestinations.map(
          (destination) => _ModuleEntry(
            destination: destination,
            selectedRoute: widget.selectedRoute,
            expandedIds: _expandedIds,
            onTap: _handleTap,
            onExpansionChanged: (expanded) {
              setState(() {
                if (expanded) {
                  _expandedIds.add(destination.id);
                } else {
                  _expandedIds.remove(destination.id);
                }
              });
            },
          ),
        ),
        if (widget.isSuperuser) ...[
          const SizedBox(height: HoomiSpacing.md),
          const Divider(),
          _AdminSection(
            selectedRoute: widget.selectedRoute,
            onTap: () => _handleTap('/admin/users'),
          ),
        ],
        const SizedBox(height: HoomiSpacing.lg),
        const Divider(),
        ...footerDestinations.map(
          (destination) => _DestinationTile(
            destination: destination,
            label: destination.labelBuilder(l10n),
            selected: destination.route == widget.selectedRoute,
            onTap: () {
              if (destination.route == signOutRoute) {
                widget.onSignOut?.call();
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
}

class _ModuleEntry extends StatelessWidget {
  const _ModuleEntry({
    required this.destination,
    required this.selectedRoute,
    required this.expandedIds,
    required this.onTap,
    required this.onExpansionChanged,
  });

  final HoomiNavigationDestination destination;
  final String? selectedRoute;
  final Set<String> expandedIds;
  final ValueChanged<String> onTap;
  final ValueChanged<bool> onExpansionChanged;

  bool get _hasChildren => destination.children.isNotEmpty;

  bool _isParentSelected() {
    final selected = selectedRoute;
    if (selected == null) return false;
    if (selected == destination.route) return true;
    return selected.startsWith('${destination.route}/');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (!_hasChildren) {
      return _DestinationTile(
        destination: destination,
        label: destination.labelBuilder(l10n),
        selected: destination.route == selectedRoute,
        onTap: () => onTap(destination.route),
      );
    }
    return _ExpandableModuleTile(
      destination: destination,
      selectedRoute: selectedRoute,
      isParentSelected: _isParentSelected(),
      initiallyExpanded: expandedIds.contains(destination.id),
      onTap: onTap,
      onExpansionChanged: onExpansionChanged,
    );
  }
}

class _ExpandableModuleTile extends StatelessWidget {
  const _ExpandableModuleTile({
    required this.destination,
    required this.selectedRoute,
    required this.isParentSelected,
    required this.initiallyExpanded,
    required this.onTap,
    required this.onExpansionChanged,
  });

  final HoomiNavigationDestination destination;
  final String? selectedRoute;
  final bool isParentSelected;
  final bool initiallyExpanded;
  final ValueChanged<String> onTap;
  final ValueChanged<bool> onExpansionChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        key: ValueKey('module-${destination.id}'),
        leading: Icon(destination.icon),
        title: Text(
          destination.labelBuilder(l10n),
          style: TextStyle(
            fontWeight: isParentSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        initiallyExpanded: initiallyExpanded,
        onExpansionChanged: onExpansionChanged,
        tilePadding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.sm,
        ),
        childrenPadding: const EdgeInsets.only(left: HoomiSpacing.lg),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        children: [
          ...destination.children.map(
            (child) => _DestinationTile(
              destination: child,
              label: child.labelBuilder(l10n),
              selected: child.route == selectedRoute,
              onTap: () => onTap(child.route),
            ),
          ),
        ],
      ),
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
      leading: destination.children.isEmpty
          ? Icon(destination.icon)
          : null,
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
