// Building blocks of the Wardrobe home screen (`wardrobe_home_screen.dart`):
// the overview card, the module's quick-action grid (the one place every
// Wardrobe destination is linked from), the unknown-location banner, and the
// search/filter/sort toolbar. Split out so the screen file only holds the
// stateful list/selection logic.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/quick_action_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_dashboard_controller.dart';
import '../../controllers/wardrobe_items_controller.dart';
import '../../controllers/wardrobe_unknown_locations_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../items/wardrobe_item_format.dart';
import '../items/widgets/wardrobe_unknown_locations_sheet.dart';

/// Overview card: item count (live from the item list once it has loaded,
/// so it follows creates/deletes) and today's worn count.
class WardrobeHomeStatusCard extends ConsumerWidget {
  const WardrobeHomeStatusCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final canManage = ref.watch(
      wardrobeCapabilitiesProvider.select((c) => c.canManageItems),
    );
    final dashboard = ref.watch(wardrobeDashboardControllerProvider);
    final listCount = ref.watch(
      wardrobeItemsControllerProvider.select(
        (s) =>
            s.status == WardrobeItemsStatus.loaded ||
                s.status == WardrobeItemsStatus.empty
            ? s.items.length
            : null,
      ),
    );
    final dashboardLoaded = dashboard.status == WardrobeDashboardStatus.loaded;
    final itemCount =
        listCount ?? (dashboardLoaded ? dashboard.itemCount : null);

    final Widget stats;
    if (itemCount == null &&
        dashboard.status == WardrobeDashboardStatus.failure) {
      stats = Text(
        l10n.wardrobeDashboardLoadError,
        style: theme.textTheme.bodyMedium?.copyWith(color: colors.danger),
      );
    } else if (itemCount == null) {
      stats = Semantics(
        label: l10n.wardrobeHomeLoadingItems,
        child: const SizedBox.square(
          dimension: 20,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    } else if (itemCount == 0) {
      // The empty state below already says there are no items.
      stats = const SizedBox.shrink();
    } else {
      stats = Wrap(
        spacing: HoomiSpacing.sm,
        runSpacing: HoomiSpacing.xs,
        children: [
          _StatPill(
            icon: Icons.checkroom_outlined,
            label: l10n.wardrobeHomeItemCount(itemCount),
          ),
          if (dashboardLoaded)
            _StatPill(
              icon: Icons.today_outlined,
              label: l10n.wardrobeTodayWornCountLabel(dashboard.todayWornCount),
            ),
        ],
      );
    }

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
          const SizedBox(height: HoomiSpacing.md),
          stats,
          if (!canManage) ...[
            const SizedBox(height: HoomiSpacing.md),
            DecoratedBox(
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
          ],
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.xs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: theme.colorScheme.onSurfaceVariant),
            const SizedBox(width: HoomiSpacing.xs),
            Flexible(
              child: Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The module's destinations. Adding an item lives on the FAB / empty state;
/// care search, import/export, shared links and settings live in the app
/// bar's tools menu.
class WardrobeHomeQuickActions extends ConsumerWidget {
  const WardrobeHomeQuickActions({super.key});

  /// Narrowest a quick-action tile gets before the grid drops a column.
  static const double _minTileWidth = 104;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    // The AI area is owner-only (WR52).
    final canManageAI = ref.watch(wardrobeCapabilitiesProvider).canManageAI;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final actions = <({IconData icon, String label, Color color, String path})>[
      (
        icon: Icons.today_outlined,
        label: l10n.wardrobeTodayAction,
        color: colors.info,
        path: Routes.wardrobeToday_,
      ),
      (
        icon: Icons.style_outlined,
        label: l10n.wardrobeLooksAction,
        color: colors.success,
        path: Routes.wardrobeLooks_,
      ),
      (
        icon: Icons.calendar_month_outlined,
        label: l10n.wardrobeCalendarAction,
        color: colors.warning,
        path: Routes.wardrobeCalendar_,
      ),
      (
        icon: Icons.swap_horiz_outlined,
        label: l10n.wardrobeLendingAction,
        color: colors.accent,
        path: Routes.wardrobeLending_,
      ),
      (
        icon: Icons.luggage_outlined,
        label: l10n.wardrobeTripsAction,
        color: colors.primary,
        path: Routes.wardrobeTrips_,
      ),
      (
        icon: Icons.favorite_border_rounded,
        label: l10n.wardrobeWishlistAction,
        color: colors.danger,
        path: Routes.wardrobeWishlist_,
      ),
      (
        icon: Icons.summarize_outlined,
        label: l10n.wardrobeReportsAction,
        color: colors.info,
        path: Routes.wardrobeReports_,
      ),
      if (canManageAI)
        (
          icon: Icons.auto_awesome_outlined,
          label: l10n.wardrobeAiTitle,
          color: colors.success,
          path: Routes.wardrobeAi_,
        ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = HoomiSpacing.md;
        final fit =
            ((constraints.maxWidth + spacing) / (_minTileWidth + spacing))
                .floor();
        final columns = fit.clamp(3, actions.length);
        final itemWidth =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final action in actions)
              SizedBox(
                width: itemWidth,
                child: QuickActionCard(
                  icon: action.icon,
                  label: action.label,
                  color: action.color,
                  onTap: () => context.push(action.path),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Shown only while some items have no location; opens the queue sheet.
class WardrobeUnknownLocationBanner extends ConsumerWidget {
  const WardrobeUnknownLocationBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final count = ref.watch(wardrobeUnknownLocationCountProvider).valueOrNull;
    if (count == null || count <= 0) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: HoomiSpacing.lg),
      child: Semantics(
        button: true,
        child: HoomiCard(
          onTap: () => showWardrobeUnknownLocationsSheet(context, ref),
          child: Row(
            children: [
              Icon(Icons.wrong_location_outlined, color: colors.warning),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.wardrobeHomeUnknownCount(count),
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.wardrobeUnknownLocationBannerBody,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Icon(
                Icons.chevron_right,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Opens the unknown-location queue; refreshes the banner count afterwards.
Future<void> showWardrobeUnknownLocationsSheet(
  BuildContext context,
  WidgetRef ref,
) async {
  final canManage = ref.read(wardrobeCapabilitiesProvider).canManageItems;
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => WardrobeUnknownLocationsSheet(canManage: canManage),
  );
  ref.invalidate(wardrobeUnknownLocationCountProvider);
}

enum WardrobeItemsViewMode { list, grid }

/// Search field, type-filter chips, sort menu and list/grid toggle.
class WardrobeItemsToolbar extends ConsumerWidget {
  const WardrobeItemsToolbar({
    super.key,
    required this.searchController,
    required this.viewMode,
    required this.onViewModeChanged,
  });

  final TextEditingController searchController;
  final WardrobeItemsViewMode viewMode;
  final ValueChanged<WardrobeItemsViewMode> onViewModeChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(wardrobeItemsControllerProvider.notifier);
    final itemsState = ref.watch(wardrobeItemsControllerProvider);
    final appliedViewId = itemsState.appliedSavedViewId;
    String? appliedViewName;
    var appliedViewPinned = false;
    if (appliedViewId != null) {
      for (final view in itemsState.savedViews) {
        if (view.id != appliedViewId) continue;
        appliedViewName = view.name;
        appliedViewPinned = view.pinned;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: searchController,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            labelText: l10n.wardrobeSearchLabel,
            hintText: l10n.wardrobeHomeSearchHint,
            prefixIcon: const Icon(Icons.search_outlined),
            suffixIcon: searchController.text.isEmpty
                ? null
                : IconButton(
                    tooltip: l10n.wardrobeSearchClearTooltip,
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      searchController.clear();
                      controller.clearSearch();
                    },
                  ),
          ),
          onChanged: controller.setSearchQuery,
        ),
        // A pinned view already shows as the active chip in the bar above.
        if (appliedViewId != null && !appliedViewPinned) ...[
          const SizedBox(height: HoomiSpacing.sm),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: InputChip(
              avatar: const Icon(Icons.bookmark_outline, size: 18),
              label: Text(
                l10n.wardrobeHomeAppliedView(appliedViewName ?? ''),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              deleteButtonTooltipMessage: l10n.wardrobeSavedViewClearTooltip,
              onDeleted: controller.clearAppliedSavedView,
            ),
          ),
        ],
        const SizedBox(height: HoomiSpacing.sm),
        Row(
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ChoiceChip(
                      label: Text(l10n.wardrobeFilterAllTypes),
                      selected: itemsState.typeFilter == null,
                      onSelected: (_) => controller.setTypeFilter(null),
                    ),
                    for (final type in kWardrobeTypes) ...[
                      const SizedBox(width: HoomiSpacing.sm),
                      ChoiceChip(
                        label: Text(wardrobeTypeLabel(l10n, type)),
                        selected: itemsState.typeFilter == type,
                        onSelected: (_) => controller.setTypeFilter(
                          itemsState.typeFilter == type ? null : type,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(width: HoomiSpacing.xs),
            PopupMenuButton<WardrobeItemsSort>(
              tooltip: l10n.wardrobeHomeSortTooltip,
              icon: const Icon(Icons.sort),
              // Text search is sorted server-side; a saved view keeps the
              // order stored in its own spec.
              enabled: itemsState.appliedSavedViewId == null,
              initialValue: itemsState.sort,
              onSelected: controller.setSort,
              itemBuilder: (context) => [
                for (final (sort, label) in [
                  (WardrobeItemsSort.nameAsc, l10n.wardrobeHomeSortNameAsc),
                  (WardrobeItemsSort.nameDesc, l10n.wardrobeHomeSortNameDesc),
                  (WardrobeItemsSort.type, l10n.wardrobeHomeSortType),
                  (WardrobeItemsSort.newest, l10n.wardrobeHomeSortNewest),
                ])
                  CheckedPopupMenuItem(
                    value: sort,
                    checked: itemsState.sort == sort,
                    child: Text(label),
                  ),
              ],
            ),
            IconButton(
              tooltip: viewMode == WardrobeItemsViewMode.list
                  ? l10n.wardrobeViewGrid
                  : l10n.wardrobeViewList,
              icon: Icon(
                viewMode == WardrobeItemsViewMode.list
                    ? Icons.grid_view_outlined
                    : Icons.view_agenda_outlined,
              ),
              onPressed: () => onViewModeChanged(
                viewMode == WardrobeItemsViewMode.list
                    ? WardrobeItemsViewMode.grid
                    : WardrobeItemsViewMode.list,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
