// Building blocks of the Wardrobe home screen (`wardrobe_home_screen.dart`):
// the read-only notice, the unknown-location banner, the search/filter/sort
// toolbar and the Outfits segment. Split out so the screen file only holds
// the stateful list/selection logic. Glass redesign: `hoomi-screens3.jsx:232`.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_items_controller.dart';
import '../../controllers/wardrobe_looks_controller.dart';
import '../../controllers/wardrobe_unknown_locations_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../items/wardrobe_item_format.dart';
import '../items/widgets/wardrobe_item_card.dart';
import '../items/widgets/wardrobe_unknown_locations_sheet.dart';
import '../home/wardrobe_home_today.dart';
import '../looks/wardrobe_planning_labels.dart';

/// Wardrobe module hue (`HoomiModule.wardrobe`).
const double _hue = 335;

/// Members see the list read-only.
class WardrobeReadOnlyNotice extends StatelessWidget {
  const WardrobeReadOnlyNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        padding: const EdgeInsets.all(12),
        flat: true,
        child: Row(
          children: [
            Icon(Icons.visibility_outlined, size: 20, color: g.inkSoft),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                AppLocalizations.of(context)!.wardrobeReadOnlyNotice,
                style: hText(context, 13.5, color: g.inkSoft),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shown only while some items have no location; opens the queue sheet.
class WardrobeUnknownLocationBanner extends ConsumerWidget {
  const WardrobeUnknownLocationBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final count = ref.watch(wardrobeUnknownLocationCountProvider).valueOrNull;
    if (count == null || count <= 0) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Semantics(
        button: true,
        child: GlassCard(
          padding: const EdgeInsetsDirectional.fromSTEB(14, 4, 10, 4),
          onTap: () => showWardrobeUnknownLocationsSheet(context, ref),
          child: HRow(
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: g.warn.bg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.wrong_location_outlined, color: g.warn.fg),
            ),
            title: Text(l10n.wardrobeHomeUnknownCount(count)),
            subtitle: Text(l10n.wardrobeUnknownLocationBannerBody),
            trailing: Icon(Icons.chevron_right, color: g.inkMuted),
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
    final g = context.glass;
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

    Widget typeChip(String? type) {
      final selected = itemsState.typeFilter == type;
      return Padding(
        padding: const EdgeInsetsDirectional.only(end: 8),
        child: HChip(
          label: type == null
              ? l10n.wardrobeFilterAllTypes
              : wardrobeTypeLabel(l10n, type),
          selected: selected,
          onTap: () =>
              controller.setTypeFilter(type == null || selected ? null : type),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          textField: true,
          label: l10n.wardrobeSearchLabel,
          child: HField(
            controller: searchController,
            icon: Icons.search_rounded,
            hint: l10n.wardrobeHomeSearchHint,
            onChanged: (q) => q.isEmpty
                ? controller.clearSearch()
                : controller.setSearchQuery(q),
          ),
        ),
        // A pinned view already shows as the active chip in the bar above.
        if (appliedViewId != null && !appliedViewPinned) ...[
          const SizedBox(height: 10),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Tooltip(
              message: l10n.wardrobeSavedViewClearTooltip,
              child: HChip(
                icon: Icons.close_rounded,
                label: l10n.wardrobeHomeAppliedView(appliedViewName ?? ''),
                selected: true,
                onTap: controller.clearAppliedSavedView,
              ),
            ),
          ),
        ],
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    typeChip(null),
                    for (final type in kWardrobeTypes) typeChip(type),
                  ],
                ),
              ),
            ),
            PopupMenuButton<WardrobeItemsSort>(
              tooltip: l10n.wardrobeHomeSortTooltip,
              icon: Icon(Icons.sort_rounded, color: g.ink),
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
                    ? Icons.grid_view_rounded
                    : Icons.view_agenda_outlined,
                color: g.ink,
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

/// The Outfits segment: one row per look. The list API carries no item ids
/// or wear dates per look, so rows show the look's cover photo (`cover_url`,
/// else a style tile) and its occasion and season instead of the design's
/// piece tiles and "last worn" (D8).
class WardrobeHomeOutfits extends ConsumerWidget {
  const WardrobeHomeOutfits({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final state = ref.watch(wardrobeLooksControllerProvider);
    final controller = ref.read(wardrobeLooksControllerProvider.notifier);

    final Widget body;
    if (state.looks.isEmpty &&
        (state.status == WardrobeLooksListStatus.loading ||
            state.status == WardrobeLooksListStatus.initial)) {
      body = LoadingView(message: l10n.wardrobeLooksAction);
    } else if (state.looks.isEmpty &&
        state.status == WardrobeLooksListStatus.failure) {
      body = ErrorView(
        message: l10n.wardrobeLooksLoadError,
        retryLabel: l10n.retry,
        onRetry: controller.retry,
      );
    } else if (state.looks.isEmpty) {
      body = EmptyStateView(
        icon: Icons.style_outlined,
        title: l10n.wardrobeLooksEmptyTitle,
        subtitle: l10n.wardrobeLooksEmptyBody,
        actionLabel: l10n.wardrobeLooksAction,
        actionIcon: Icons.chevron_right,
        onAction: () =>
            pushFromWardrobeHome(context, ref, Routes.wardrobeLooks_),
      );
    } else {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final look in state.looks)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GlassCard(
                padding: const EdgeInsetsDirectional.fromSTEB(12, 2, 10, 2),
                onTap: look.id.isEmpty
                    ? null
                    : () => pushFromWardrobeHome(
                        context,
                        ref,
                        Routes.wardrobeLookDetail_(id: look.id),
                      ),
                child: HRow(
                  leading: WardrobeCoverImage(
                    coverUrl: look.coverUrl,
                    width: 52,
                    height: 52,
                    thumbWidth: 150,
                    fallback: const HThumb(
                      icon: Icons.style_rounded,
                      hue: _hue,
                    ),
                  ),
                  title: Text(
                    look.name?.trim().isNotEmpty == true
                        ? look.name!
                        : l10n.wardrobeLookUnnamed,
                  ),
                  subtitle: _lookMeta(l10n, look).isEmpty
                      ? null
                      : Text(
                          _lookMeta(l10n, look),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                  trailing: Icon(Icons.chevron_right, color: g.inkMuted),
                ),
              ),
            ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(
          title: l10n.wardrobeHomeOutfitsTab,
          actionLabel: l10n.wardrobeHomeAllOutfits,
          onAction: () =>
              pushFromWardrobeHome(context, ref, Routes.wardrobeLooks_),
        ),
        body,
      ],
    );
  }

  static String _lookMeta(AppLocalizations l10n, WardrobeLookSummary look) => [
    if (look.occasion != null) wardrobeOccasionLabel(l10n, look.occasion!),
    if (look.season != null) wardrobeSeasonLabel(l10n, look.season!),
  ].join(' · ');
}
