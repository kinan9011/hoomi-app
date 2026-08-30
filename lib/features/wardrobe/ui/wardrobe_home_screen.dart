// Wardrobe orientation shell (Phase 2). This is deliberately not the real
// item journey — it proves navigation, module gating, and localization for
// every Wardrobe destination the manifest now declares. Phase 3/4 replace
// the destination screens' bodies; this screen's own content (status
// summary + quick actions + grouped destinations) is the real Phase 2
// deliverable and stays.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/quick_action_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/wardrobe_capabilities_provider.dart';

class WardrobeHomeScreen extends ConsumerWidget {
  const WardrobeHomeScreen({super.key});

  static const double _maxContentWidth = 1440;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wardrobeModule)),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxContentWidth),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final breakpoint = constraints.breakpoint;
                final horizontalPadding = switch (breakpoint) {
                  LayoutBreakpoint.compact => HoomiSpacing.md,
                  LayoutBreakpoint.medium => HoomiSpacing.lg,
                  LayoutBreakpoint.expanded => HoomiSpacing.xl,
                };

                return SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    HoomiSpacing.md,
                    horizontalPadding,
                    HoomiSpacing.xl2,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _StatusCard(capabilities: capabilities, colors: colors),
                      SizedBox(height: HoomiSpacing.lg),
                      Text(
                        l10n.quickActionsTitle,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      _QuickActions(
                        breakpoint: breakpoint,
                        colors: colors,
                        canManageItems: capabilities.canManageItems,
                      ),
                      SizedBox(height: HoomiSpacing.lg),
                      SectionHeader(label: l10n.wardrobeDestinationsHeading),
                      _DestinationList(),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.capabilities, required this.colors});

  final WardrobeCapabilities capabilities;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.checkroom_outlined, color: colors.accent, size: 32),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Text(
                  l10n.wardrobeHomeStatusHeading,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.wardrobeHomeSubtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(l10n.wardrobeHomeStatusBody, style: theme.textTheme.bodyMedium),
          if (!capabilities.canManageItems) ...[
            const SizedBox(height: HoomiSpacing.md),
            Semantics(
              container: true,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.sm),
                  child: Row(
                    children: [
                      Icon(
                        Icons.visibility_outlined,
                        size: 18,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(
                        child: Text(
                          l10n.wardrobeReadOnlyNotice,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions({
    required this.breakpoint,
    required this.colors,
    required this.canManageItems,
  });

  final LayoutBreakpoint breakpoint;
  final HoomiColors colors;
  final bool canManageItems;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final actions = <_QuickAction>[
      if (canManageItems)
        _QuickAction(
          icon: Icons.add_circle_outline,
          label: l10n.wardrobeAddItemAction,
          color: colors.primary,
          onTap: () => context.push(Routes.wardrobeItemNew_),
        ),
      _QuickAction(
        icon: Icons.today_outlined,
        label: l10n.wardrobeTodayAction,
        color: colors.info,
        onTap: () => context.push(Routes.wardrobeToday_),
      ),
      _QuickAction(
        icon: Icons.style_outlined,
        label: l10n.wardrobeLooksAction,
        color: colors.success,
        onTap: () => context.push(Routes.wardrobeLooks_),
      ),
      _QuickAction(
        icon: Icons.calendar_month_outlined,
        label: l10n.wardrobeCalendarAction,
        color: colors.warning,
        onTap: () => context.push(Routes.wardrobeCalendar_),
      ),
      _QuickAction(
        icon: Icons.swap_horiz_outlined,
        label: l10n.wardrobeLendingAction,
        color: colors.accent,
        onTap: () => context.push(Routes.wardrobeLending_),
      ),
      _QuickAction(
        icon: Icons.summarize_outlined,
        label: l10n.wardrobeReportsAction,
        color: colors.info,
        onTap: () => context.push(Routes.wardrobeReports_),
      ),
    ];

    final columnCount = switch (breakpoint) {
      LayoutBreakpoint.compact => 2,
      LayoutBreakpoint.medium => 3,
      LayoutBreakpoint.expanded => actions.length,
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        final totalSpacing = HoomiSpacing.md * (columnCount - 1);
        final itemWidth = (constraints.maxWidth - totalSpacing) / columnCount;

        return Wrap(
          spacing: HoomiSpacing.md,
          runSpacing: HoomiSpacing.md,
          children: [
            for (final action in actions)
              SizedBox(
                width: itemWidth,
                child: QuickActionCard(
                  icon: action.icon,
                  label: action.label,
                  color: action.color,
                  onTap: action.onTap,
                ),
              ),
          ],
        );
      },
    );
  }
}

class _QuickAction {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
}

class _DestinationList extends StatelessWidget {
  const _DestinationList();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final destinations = [
      _Destination(
        icon: Icons.checkroom_outlined,
        label: l10n.wardrobeItemsDestinationLabel,
        subtitle: l10n.wardrobeItemsDestinationSubtitle,
        onTap: () => context.push(Routes.wardrobeItemNew_),
      ),
      _Destination(
        icon: Icons.style_outlined,
        label: l10n.wardrobeLooksAction,
        subtitle: l10n.wardrobeLooksDestinationSubtitle,
        onTap: () => context.push(Routes.wardrobeLooks_),
      ),
      _Destination(
        icon: Icons.calendar_month_outlined,
        label: l10n.wardrobeCalendarAction,
        subtitle: l10n.wardrobeCalendarDestinationSubtitle,
        onTap: () => context.push(Routes.wardrobeCalendar_),
      ),
      _Destination(
        icon: Icons.swap_horiz_outlined,
        label: l10n.wardrobeLendingAction,
        subtitle: l10n.wardrobeLendingDestinationSubtitle,
        onTap: () => context.push(Routes.wardrobeLending_),
      ),
      _Destination(
        icon: Icons.summarize_outlined,
        label: l10n.wardrobeReportsAction,
        subtitle: l10n.wardrobeReportsDestinationSubtitle,
        onTap: () => context.push(Routes.wardrobeReports_),
      ),
    ];

    return Column(
      children: [
        for (final destination in destinations) ...[
          _DestinationTile(destination: destination),
          const SizedBox(height: HoomiSpacing.sm),
        ],
      ],
    );
  }
}

class _Destination {
  const _Destination({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onTap;
}

class _DestinationTile extends StatelessWidget {
  const _DestinationTile({required this.destination});

  final _Destination destination;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return HoomiCard(
      onTap: destination.onTap,
      child: Row(
        children: [
          Icon(destination.icon, color: theme.colorScheme.primary),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  destination.label,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  destination.subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: theme.colorScheme.onSurfaceVariant),
        ],
      ),
    );
  }
}
