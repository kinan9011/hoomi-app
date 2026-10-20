// Wardrobe item detail (`ClothDetail`, `hoomi-details2.jsx:13-38`): tall
// photo hero with "Add photo", name with "{brand} · Size {s}" and category /
// clean-state pills, "I'm wearing this today", quick actions (Lend out /
// Wash / Give away), Details facts (worn, last worn, bought, cost per wear),
// then every existing section as a glass card: attributes, purchase, photos,
// location, timeline/status, wear, care, lending, rules, resale and the
// duplicate check. Every mutation is owner-gated by
// `wardrobeCapabilitiesProvider`; the backend's own 403 remains the final
// authority regardless of what this screen shows.
//
// Not built (D8): the design's "Outfit" quick action (no flow starts a look
// from one item — a look needs a name from the looks form) and "In these
// outfits" (`GET /looks` rows carry no items; see wardrobe_looks_controller).

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/server_config_provider.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../locations/data/locations_repository.dart';
import '../../../locations/models/location_models.dart';
import '../../../shell/widgets/glass_top_bar.dart';
import '../../controllers/wardrobe_dashboard_controller.dart';
import '../../controllers/wardrobe_item_detail_controller.dart';
import '../../controllers/wardrobe_items_controller.dart';
import '../../controllers/wardrobe_lifecycle_controller.dart';
import '../../controllers/wardrobe_mutation_status.dart';
import '../../controllers/wardrobe_unknown_locations_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_core_models.dart';
import '../home/wardrobe_home_today.dart';
import '../resale/widgets/wardrobe_resale_section.dart';
import 'wardrobe_item_format.dart';
import 'widgets/wardrobe_care_section.dart';
import 'widgets/wardrobe_dedup_section.dart';
import 'widgets/wardrobe_item_lending_section.dart';
import 'widgets/wardrobe_item_rules_row.dart';
import 'widgets/wardrobe_move_location_sheet.dart';
import 'widgets/wardrobe_photo_section.dart';
import 'widgets/wardrobe_section_card.dart';
import 'widgets/wardrobe_status_timeline_section.dart';
import 'widgets/wardrobe_wear_section.dart';

/// Resolves a host location's name for the wardrobe → location link.
/// Returns null (never throws) when the location can't be resolved, so the
/// UI falls back to a neutral "Unknown location" label.
final _wardrobeHostLocationProvider = FutureProvider.autoDispose
    .family<LocationSummary?, String>((ref, locationId) async {
      try {
        return await ref
            .read(locationsRepositoryProvider)
            .getLocation(locationId);
      } catch (_) {
        return null;
      }
    });

/// Refreshes every list/summary the wardrobe home shows after a mutation on
/// this item (status, location, wear, lending, delete, edit) so the user
/// never comes back to stale cards or counts.
void refreshWardrobeListSources(WidgetRef ref) {
  ref.invalidate(wardrobeItemsControllerProvider);
  ref.invalidate(wardrobeDashboardControllerProvider);
  ref.invalidate(wardrobeUnknownLocationCountProvider);
}

/// After a wear: the lists plus the Wardrobe home's Today card, which a
/// deep-linked detail (not opened from the home) would otherwise leave stale.
void _refreshAfterWear(WidgetRef ref) {
  refreshWardrobeListSources(ref);
  ref.invalidate(wardrobeHomeTodayProvider);
}

/// Statuses the clean-state pill reads as "needs washing".
const _kNeedsWashStatuses = {'in_laundry'};

/// Statuses the clean-state pill reads as "clean" (an item in normal use).
const _kCleanStatuses = {'owned', 'in_use'};

class WardrobeItemDetailScreen extends ConsumerWidget {
  const WardrobeItemDetailScreen({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final provider = wardrobeItemDetailControllerProvider(itemId);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);

    final lifecycleProvider = wardrobeLifecycleControllerProvider(itemId);
    final lifecycleState = ref.watch(lifecycleProvider);
    final lifecycleController = ref.read(lifecycleProvider.notifier);

    ref.listen(provider.select((value) => value.deleteStatus), (
      previous,
      next,
    ) {
      if (next == WardrobeMutationStatus.success) {
        controller.clearDeleteFeedback();
        refreshWardrobeListSources(ref);
        if (!context.mounted) return;
        final messenger = ScaffoldMessenger.of(context);
        if (context.canPop()) {
          context.pop();
        } else {
          // Opened from a deep link / notification: there is nothing to pop
          // back to, so land on the wardrobe home instead.
          context.go(Routes.wardrobeRoot_);
        }
        messenger
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(content: Text(l10n.wardrobeDeleteItemSuccess)),
          );
      } else if (next == WardrobeMutationStatus.failure) {
        controller.clearDeleteFeedback();
        if (!context.mounted) return;
        _showSnackBar(context, l10n.wardrobeDeleteItemError);
      }
    });

    // Lend-out/return both flip the item's lifecycle status server-side
    // (see lending.md) — refresh the item detail controller's own
    // timeline/status and the home list summaries after either succeeds.
    ref.listen(lifecycleProvider.select((value) => value.lendStatus), (
      previous,
      next,
    ) {
      if (next == WardrobeMutationStatus.success) {
        lifecycleController.clearLendFeedback();
        controller.refresh();
        refreshWardrobeListSources(ref);
      } else if (next == WardrobeMutationStatus.failure) {
        lifecycleController.clearLendFeedback();
      }
    });
    ref.listen(lifecycleProvider.select((value) => value.returnStatus), (
      previous,
      next,
    ) {
      if (next == WardrobeMutationStatus.success) {
        lifecycleController.clearReturnFeedback();
        controller.refresh();
        refreshWardrobeListSources(ref);
      } else if (next == WardrobeMutationStatus.failure) {
        lifecycleController.clearReturnFeedback();
      }
    });

    final item = state.item;

    if (item == null) {
      final Widget body;
      if (state.status == WardrobeItemDetailStatus.notFound) {
        body = EmptyStateView(
          icon: Icons.search_off_outlined,
          title: l10n.wardrobeDetailNotFoundTitle,
          subtitle: l10n.wardrobeDetailNotFoundBody,
          actionLabel: l10n.wardrobeDetailGoBack,
          onAction: () => _leave(context),
        );
      } else if (state.status == WardrobeItemDetailStatus.forbidden) {
        body = EmptyStateView(
          icon: Icons.lock_outline,
          title: l10n.wardrobeDetailForbiddenTitle,
          subtitle: l10n.wardrobeDetailForbiddenBody,
          actionLabel: l10n.wardrobeDetailGoBack,
          onAction: () => _leave(context),
        );
      } else if (state.status == WardrobeItemDetailStatus.failure) {
        body = ErrorView(
          message: l10n.wardrobeDetailErrorTitle,
          retryLabel: l10n.retry,
          onRetry: controller.retry,
        );
      } else {
        body = LoadingView(
          message: l10n.wardrobeDetailLoading,
          semanticsLabel: l10n.wardrobeDetailLoading,
        );
      }
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            const GlassTopBar(leading: TopBarLeading.back, actions: []),
            Expanded(child: SafeArea(top: false, child: body)),
          ],
        ),
      );
    }

    final canManage = capabilities.canManageItems;
    final canManageLifecycle = capabilities.canManageLifecycle;
    final deleting = state.deleteStatus == WardrobeMutationStatus.submitting;
    final busy =
        state.wearStatus == WardrobeMutationStatus.submitting ||
        state.moveStatus == WardrobeMutationStatus.submitting ||
        state.statusChangeStatus == WardrobeMutationStatus.submitting;
    final validNext = state.timeline?.validNextStatuses ?? const <String>[];
    final inLaundry =
        state.location?.pseudoLocation == 'laundry_basket' ||
        _kNeedsWashStatuses.contains(state.timeline?.currentStatus);
    final inUse =
        state.timeline == null ||
        _kCleanStatuses.contains(state.timeline!.currentStatus);

    final actions = <HAction>[
      if (canManageLifecycle && lifecycleState.activeLending == null)
        HAction(
          label: l10n.wardrobeLendOutAction,
          icon: Icons.handshake_rounded,
          onTap: () =>
              showWardrobeLendOutFlow(context, lifecycleController.lendOut),
        ),
      // Only an item in normal use (or of unknown status) can go in the
      // wash: not one that is lent, sold, donated, at the tailor…
      if (canManage && !inLaundry && inUse)
        HAction(
          label: l10n.wardrobeDetailWashAction,
          icon: Icons.local_laundry_service_rounded,
          onTap: () => _wash(context, ref, controller),
        ),
      if (canManage && validNext.contains('donated'))
        HAction(
          label: l10n.wardrobeDetailGiveAwayAction,
          icon: Icons.volunteer_activism_rounded,
          onTap: () => _giveAway(context, ref, controller),
        ),
    ];

    final hero = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ItemHero(
          itemId: itemId,
          name: item.name,
          color: item.attributes.primaryColor,
          photos: state.photos,
          canManage: canManage,
        ),
        HeroTitle(
          title: item.name,
          subtitle: _heroSubtitle(l10n, item),
          chips: [
            HPill(
              icon: Icons.checkroom_rounded,
              label: _categoryLabel(l10n, item.attributes),
            ),
            if (inLaundry)
              HPill(
                tone: HTone.warn,
                icon: Icons.local_laundry_service_rounded,
                label: l10n.wardrobeDetailNeedsWashState,
              )
            else if (inUse)
              HPill(
                tone: HTone.ok,
                icon: Icons.local_laundry_service_rounded,
                label: l10n.wardrobeDetailCleanState,
              ),
          ],
        ),
        // Logging a wear is owner-only server-side (wear.md).
        if (canManage)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: HButton(
              full: true,
              icon: Icons.check_rounded,
              label: l10n.wardrobeDetailWearingToday,
              loading: state.wearStatus == WardrobeMutationStatus.submitting,
              onPressed: () => _wearToday(context, ref, controller),
            ),
          ),
        if (actions.isNotEmpty) _ActionRows(actions: actions, busy: busy),
      ],
    );

    final body = <Widget>[
      SecTitle(title: l10n.wardrobeDetailFactsSection),
      _ItemFacts(item: item, row: state.costPerWearRow),
      const SizedBox(height: HoomiSpacing.md),
      for (final section in _sections(
        context: context,
        ref: ref,
        state: state,
        item: item,
        controller: controller,
        lifecycleState: lifecycleState,
        lifecycleController: lifecycleController,
        canManage: canManage,
        canManageLifecycle: canManageLifecycle,
      )) ...[
        Semantics(container: true, child: section),
        const SizedBox(height: HoomiSpacing.md),
      ],
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        onRefresh: controller.refresh,
        top: GlassTopBar(
          leading: TopBarLeading.back,
          actions: canManage
              ? [
                  HIconButton(
                    label: l10n.wardrobeDetailEditTooltip,
                    icon: Icons.edit_outlined,
                    onPressed: deleting
                        ? null
                        : () async {
                            await context.push(
                              Routes.wardrobeItemEdit_(id: itemId),
                            );
                            if (context.mounted) controller.refresh();
                          },
                  ),
                  HIconButton(
                    label: l10n.wardrobeDetailDeleteTooltip,
                    icon: Icons.delete_outline,
                    onPressed: deleting
                        ? null
                        : () => _confirmDelete(context, controller),
                  ),
                ]
              : const [],
        ),
        children: [
          if (state.isRefreshing || deleting)
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: LinearProgressIndicator(minHeight: 2),
            ),
          DetailLayout(
            hero: Semantics(container: true, child: hero),
            body: body,
          ),
        ],
      ),
    );
  }

  /// Design "{brand} · Size {s}"; either half may be missing.
  static String? _heroSubtitle(AppLocalizations l10n, WardrobeItem item) {
    final brand = item.brand?.trim() ?? '';
    final size = item.attributes.sizeLabel?.trim() ?? '';
    final parts = [
      if (brand.isNotEmpty) brand,
      if (size.isNotEmpty) l10n.wardrobeDetailSizeValue(size),
    ];
    return parts.isEmpty ? null : parts.join(' · ');
  }

  /// The category (with its "other" text), else the item type.
  static String _categoryLabel(
    AppLocalizations l10n,
    WardrobeItemAttributes attrs,
  ) {
    final category = attrs.category;
    if (category == null) return wardrobeTypeLabel(l10n, attrs.wardrobeType);
    final label = wardrobeCategoryLabel(l10n, category);
    final other = attrs.categoryOther?.trim() ?? '';
    return category == 'other' && other.isNotEmpty ? '$label: $other' : label;
  }

  Future<void> _wearToday(
    BuildContext context,
    WidgetRef ref,
    WardrobeItemDetailController controller,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await controller.logWear(const WardrobeWearRequest());
    if (ok) _refreshAfterWear(ref);
    if (!context.mounted) return;
    final idempotent =
        ref
            .read(wardrobeItemDetailControllerProvider(itemId))
            .lastWearResult
            ?.idempotent ??
        false;
    showHToast(
      context,
      !ok
          ? l10n.wardrobeDetailWearLogError
          : idempotent
          ? l10n.wardrobeDetailWearLogIdempotent
          : l10n.wardrobeDetailWearLogSuccess,
      icon: ok ? Icons.check_circle_rounded : Icons.error_rounded,
    );
  }

  /// Design "Wash": the existing move to the laundry basket (which also
  /// sets the `in_laundry` status server-side).
  Future<void> _wash(
    BuildContext context,
    WidgetRef ref,
    WardrobeItemDetailController controller,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await controller.move(
      const WardrobeMoveRequest(pseudoLocation: 'laundry_basket'),
    );
    if (ok) {
      refreshWardrobeListSources(ref);
      // The move changes the status server-side: reload the timeline.
      controller.refresh();
    }
    if (!context.mounted) return;
    showHToast(
      context,
      ok ? l10n.wardrobeDetailMovedToLaundry : l10n.wardrobeDetailMoveError,
      icon: ok ? Icons.local_laundry_service_rounded : Icons.error_rounded,
    );
  }

  /// Design "Give away": the existing status change to `donated`, offered
  /// only when the backend lists it as a valid next status.
  Future<void> _giveAway(
    BuildContext context,
    WidgetRef ref,
    WardrobeItemDetailController controller,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await ConfirmDeleteSheet.show(
      context,
      icon: Icons.volunteer_activism_rounded,
      title: l10n.wardrobeDetailGiveAwayTitle,
      description: l10n.wardrobeDetailGiveAwayBody,
      destructiveLabel: l10n.wardrobeDetailGiveAwayAction,
      keepLabel: l10n.cancel,
    );
    if (!confirmed || !context.mounted) return;
    final ok = await controller.changeStatus('donated');
    if (ok) refreshWardrobeListSources(ref);
    if (!context.mounted) return;
    showHToast(
      context,
      ok ? l10n.wardrobeDetailGaveAway : l10n.wardrobeDetailStatusChangeError,
      icon: ok ? Icons.volunteer_activism_rounded : Icons.error_rounded,
    );
  }

  List<Widget> _sections({
    required BuildContext context,
    required WidgetRef ref,
    required WardrobeItemDetailState state,
    required WardrobeItem item,
    required WardrobeItemDetailController controller,
    required WardrobeLifecycleState lifecycleState,
    required WardrobeLifecycleController lifecycleController,
    required bool canManage,
    required bool canManageLifecycle,
  }) {
    final l10n = AppLocalizations.of(context)!;
    return [
      WardrobeSectionCard(
        title: l10n.wardrobeDetailAttributesSection,
        child: _AttributesSection(item: item),
      ),
      WardrobeSectionCard(
        title: l10n.wardrobeDetailPurchaseSection,
        child: _PurchaseSection(purchase: item.purchase),
      ),
      WardrobeSectionCard(
        title: l10n.wardrobeDetailPhotosSection,
        child: WardrobePhotoSection(
          itemId: itemId,
          photos: state.photos,
          canManage: canManage,
        ),
      ),
      WardrobeSectionCard(
        title: l10n.wardrobeDetailLocationSection,
        child: _LocationSection(
          location: state.location,
          canManage: canManage,
          onMove: () => _openMoveSheet(context, ref, controller, state),
        ),
      ),
      WardrobeSectionCard(
        title: l10n.wardrobeDetailTimelineSection,
        child: WardrobeStatusTimelineSection(
          timeline: state.timeline,
          canManage: canManage,
          onChangeStatus: (status, reason) async {
            final ok = await controller.changeStatus(status, reason: reason);
            if (ok) refreshWardrobeListSources(ref);
            return ok;
          },
        ),
      ),
      WardrobeSectionCard(
        title: l10n.wardrobeDetailWearSection,
        child: WardrobeWearSection(
          todayWornCount: state.todayWornCount,
          canManage: canManage,
          onLogWear: (request) async {
            final ok = await controller.logWear(request);
            if (ok) _refreshAfterWear(ref);
            return ok;
          },
        ),
      ),
      WardrobeSectionCard(
        title: l10n.wardrobeDetailCareSection,
        child: WardrobeCareSection(
          care: lifecycleState.care,
          hasCareRow: lifecycleState.hasCareRow,
          washEvents: lifecycleState.washEvents,
          damageNotes: lifecycleState.damageNotes,
          canManage: canManageLifecycle,
          onEditCare: lifecycleController.putCare,
          onLogWash: lifecycleController.logWash,
          onLogDamage: lifecycleController.logDamageNote,
        ),
      ),
      WardrobeSectionCard(
        title: l10n.wardrobeDetailLendingSection,
        child: WardrobeItemLendingSection(
          activeLending: lifecycleState.activeLending,
          canManage: canManageLifecycle,
          onLendOut: lifecycleController.lendOut,
          onReturn: lifecycleController.returnLent,
        ),
      ),
      if (lifecycleState.rulesForItem.isNotEmpty)
        WardrobeSectionCard(
          title: l10n.wardrobeDetailRulesSection,
          child: WardrobeItemRulesRow(rules: lifecycleState.rulesForItem),
        ),
      WardrobeResaleSection(
        itemId: itemId,
        isOwner: canManage,
        photos: state.photos,
      ),
      WardrobeDedupSection(itemId: itemId, isOwner: canManage),
    ];
  }

  void _leave(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.wardrobeRoot_);
    }
  }

  void _confirmDelete(
    BuildContext context,
    WardrobeItemDetailController controller,
  ) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      constraints: const BoxConstraints(maxWidth: 600),
      useRootNavigator: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.wardrobeDeleteItemTitle,
        description: l10n.wardrobeDeleteItemBody,
        destructiveLabel: l10n.delete,
        keepLabel: l10n.cancel,
        onConfirm: controller.deleteItem,
      ),
    );
  }

  Future<void> _openMoveSheet(
    BuildContext context,
    WidgetRef ref,
    WardrobeItemDetailController controller,
    WardrobeItemDetailState state,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 600),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => WardrobeMoveLocationSheet(
        current: state.location,
        onSubmit: (request) async {
          final ok = await controller.move(request);
          if (ok) refreshWardrobeListSources(ref);
          if (context.mounted) {
            _showSnackBar(
              context,
              ok
                  ? l10n.wardrobeDetailMoveSuccess
                  : l10n.wardrobeDetailMoveError,
            );
          }
          return ok;
        },
      ),
    );
  }

  static void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

/// Design 260 px photo hero: the cover photo (private ones only for
/// owners), else the item's colour swatch, with the "Add photo" pill for
/// owners (the photo section's upload flow).
class _ItemHero extends ConsumerStatefulWidget {
  const _ItemHero({
    required this.itemId,
    required this.name,
    required this.color,
    required this.photos,
    required this.canManage,
  });

  final String itemId;
  final String name;
  final String? color;
  final List<WardrobePhoto> photos;
  final bool canManage;

  @override
  ConsumerState<_ItemHero> createState() => _ItemHeroState();
}

class _ItemHeroState extends ConsumerState<_ItemHero> {
  /// True while an "Add photo" upload runs: the pill is disabled so a double
  /// tap can't start a second upload.
  bool _uploading = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final itemId = widget.itemId;
    final photos = widget.photos;
    final canManage = widget.canManage;
    final visible = [
      for (final photo in photos)
        if (!photo.private || canManage) photo,
    ];
    final cover = visible.isEmpty
        ? null
        : visible.firstWhere((p) => p.isCover, orElse: () => visible.first);
    final swatch = WardrobeClothSwatch(
      height: 260,
      color: widget.color,
      radius: 0,
    );
    return Semantics(
      container: true,
      image: true,
      label: widget.name,
      child: HeroBox(
        hue: HoomiModule.wardrobe.hue,
        height: 260,
        photoLabel: canManage ? l10n.wardrobeDetailPhotosAddAction : null,
        onPhoto: canManage && !_uploading
            ? () => addWardrobePhoto(
                context,
                ref,
                itemId: itemId,
                isFirst: photos.isEmpty,
                onUploading: (busy) {
                  if (mounted) setState(() => _uploading = busy);
                },
              )
            : null,
        child: cover == null
            ? swatch
            : HoomiNetworkImage(
                url: wardrobePhotoUrl(
                  ref.watch(currentBaseUrlProvider),
                  itemId,
                  cover,
                ),
                thumbWidth: 800,
                errorWidget: swatch,
              ),
      ),
    );
  }
}

/// Design Details facts: Worn, Last worn (cost-per-wear row), Bought
/// (purchase date) and Cost per wear (server-computed price / wears).
class _ItemFacts extends StatelessWidget {
  const _ItemFacts({required this.item, required this.row});

  final WardrobeItem item;
  final WardrobeCostPerWearRow? row;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final row = this.row;
    final bought = item.purchase?.purchaseDate;
    final lastWorn = row?.lastWorn;
    final facts = [
      HFact(
        label: l10n.wardrobeDetailFactWorn,
        value: row == null
            ? null
            : l10n.wardrobeDetailFactWornTimes(row.timesWorn),
        icon: Icons.repeat_rounded,
      ),
      HFact(
        label: l10n.wardrobeDetailFactLastWorn,
        value: lastWorn == null
            ? null
            : DateFormat.yMMMd(locale).format(lastWorn.toLocal()),
        icon: Icons.event_rounded,
      ),
      HFact(
        label: l10n.wardrobeDetailFactBought,
        value: bought == null ? null : DateFormat.yMMM(locale).format(bought),
        icon: Icons.shopping_bag_rounded,
      ),
      HFact(
        label: l10n.wardrobeDetailCostPerWearSection,
        value:
            formatWardrobeMoney(row?.costPerWearMinor, row?.currency, locale) ??
            l10n.wardrobeDetailCostPerWearUnavailable,
        icon: Icons.sell_rounded,
      ),
    ];
    final scale = MediaQuery.textScalerOf(context).scale(1);
    return LayoutBuilder(
      builder: (context, constraints) {
        if ((constraints.maxWidth - 10) / 2 >= 120 * scale) {
          return HFacts(facts: facts);
        }
        // One full-width row per fact when two columns would squeeze them.
        final g = context.glass;
        return GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          child: Column(
            children: [
              for (final (i, fact) in facts.indexed)
                HRow(
                  divider: i > 0,
                  leading: Icon(fact.icon, color: g.inkSoft),
                  title: Text(fact.label),
                  subtitle: Text(fact.value ?? '—'),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// [HActions] in rows that fit: as many per row as the widest single word of
/// the labels allows, so a label wraps between words but never inside one.
/// [busy] dims and locks them while a quick action runs.
class _ActionRows extends StatelessWidget {
  const _ActionRows({required this.actions, required this.busy});

  final List<HAction> actions;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final style = hText(context, 13, weight: FontWeight.w700);
    final scaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);
    var widest = 54.0; // the round icon
    for (final action in actions) {
      for (final word in action.label.split(RegExp(r'\s+'))) {
        final painter = TextPainter(
          text: TextSpan(text: word, style: style),
          textDirection: direction,
          textScaler: scaler,
          maxLines: 1,
        )..layout();
        widest = math.max(widest, painter.width);
        painter.dispose();
      }
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        // HActions puts 6 px between its Expanded slots.
        final fit = ((constraints.maxWidth + 6) / (widest + 6)).floor();
        final perRow = math.max(1, math.min(fit, actions.length));
        return IgnorePointer(
          ignoring: busy,
          child: Opacity(
            opacity: busy ? 0.45 : 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < actions.length; i += perRow)
                  HActions(
                    actions: actions.sublist(
                      i,
                      math.min(i + perRow, actions.length),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AttributesSection extends StatelessWidget {
  const _AttributesSection({required this.item});

  final WardrobeItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final attrs = item.attributes;
    final theme = Theme.of(context);

    String withOther(String label, String value, String? other) =>
        value == 'other' && other != null && other.trim().isNotEmpty
        ? '$label: ${other.trim()}'
        : label;

    String joinFree(List<String> values) =>
        values.map(formatWardrobeEnumValue).join(', ');

    final rows = <(String, String)>[
      (l10n.wardrobeFormTypeLabel, wardrobeTypeLabel(l10n, attrs.wardrobeType)),
      // Read-only: the host item's manufacturer, set by import (WR57).
      if (item.brand?.trim().isNotEmpty ?? false)
        (l10n.wardrobeImportFieldBrand, item.brand!.trim()),
      // The category is the hero's first pill.
      if (attrs.primaryColor != null)
        (
          l10n.wardrobeFormPrimaryColorLabel,
          formatWardrobeEnumValue(attrs.primaryColor!),
        ),
      if (attrs.secondaryColors.isNotEmpty)
        (
          l10n.wardrobeFormSecondaryColorsLabel,
          joinFree(attrs.secondaryColors),
        ),
      if (attrs.pattern != null)
        (
          l10n.wardrobeFormPatternLabel,
          withOther(
            wardrobePatternLabel(l10n, attrs.pattern!),
            attrs.pattern!,
            attrs.patternOther,
          ),
        ),
      if (attrs.materials.isNotEmpty)
        (l10n.wardrobeFormMaterialsLabel, joinFree(attrs.materials)),
      if (attrs.sizeLabel != null)
        (l10n.wardrobeFormSizeLabelLabel, attrs.sizeLabel!),
      if (attrs.sizeSystem != null)
        (
          l10n.wardrobeFormSizeSystemLabel,
          wardrobeSizeSystemLabel(l10n, attrs.sizeSystem!),
        ),
      if (attrs.fit != null)
        (
          l10n.wardrobeFormFitLabel,
          withOther(
            wardrobeFitLabel(l10n, attrs.fit!),
            attrs.fit!,
            attrs.fitOther,
          ),
        ),
      if (attrs.usageFrequency != null)
        (
          l10n.wardrobeFormUsageFrequencyLabel,
          withOther(
            wardrobeUsageFrequencyLabel(l10n, attrs.usageFrequency!),
            attrs.usageFrequency!,
            attrs.usageFrequencyOther,
          ),
        ),
      if (attrs.seasons.isNotEmpty)
        (l10n.wardrobeFormSeasonsLabel, joinFree(attrs.seasons)),
      if (attrs.occasions.isNotEmpty)
        (l10n.wardrobeFormOccasionsLabel, joinFree(attrs.occasions)),
      if (attrs.styleTags.isNotEmpty)
        (l10n.wardrobeFormStyleTagsLabel, joinFree(attrs.styleTags)),
      for (final entry in item.longTail.entries)
        if (entry.value != null && '${entry.value}'.trim().isNotEmpty)
          (wardrobeLongTailLabel(l10n, entry.key), '${entry.value}'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (item.description != null && item.description!.isNotEmpty) ...[
          Text(item.description!, style: theme.textTheme.bodyMedium),
          const SizedBox(height: HoomiSpacing.sm),
        ],
        WardrobeDetailRows(rows: rows),
      ],
    );
  }
}

class _PurchaseSection extends StatelessWidget {
  const _PurchaseSection({required this.purchase});

  final WardrobeItemPurchase? purchase;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final purchase = this.purchase;

    if (purchase == null) {
      return Text(
        l10n.wardrobeDetailNoPurchase,
        style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
      );
    }

    final locale = Localizations.localeOf(context).toString();
    final dateFormat = DateFormat.yMMMd(locale);
    String? money(int? minor) =>
        formatWardrobeMoney(minor, purchase.currency, locale);

    final price = money(purchase.priceMinor);
    final discount = money(purchase.discountMinor);
    final tax = money(purchase.taxMinor);
    final shipping = money(purchase.shippingMinor);
    final refund = money(purchase.refundMinor);
    final store = purchase.store?.trim() ?? '';
    final paymentMethod = purchase.paymentMethod?.trim() ?? '';
    final orderNumber = purchase.orderNumber?.trim() ?? '';

    final rows = <(String, String)>[
      if (purchase.purchaseDate != null)
        (
          l10n.wardrobeFormPurchaseDateLabel,
          dateFormat.format(purchase.purchaseDate!),
        ),
      if (price != null) (l10n.wardrobeFormPriceLabel, price),
      if (discount != null && purchase.discountMinor != 0)
        (l10n.wardrobeDetailDiscountLabel, discount),
      if (tax != null && purchase.taxMinor != 0)
        (l10n.wardrobeDetailTaxLabel, tax),
      if (shipping != null && purchase.shippingMinor != 0)
        (l10n.wardrobeDetailShippingLabel, shipping),
      if (store.isNotEmpty) (l10n.wardrobeFormStoreLabel, store),
      if (paymentMethod.isNotEmpty)
        (
          l10n.wardrobeDetailPaymentMethodLabel,
          formatWardrobeEnumValue(paymentMethod),
        ),
      if (orderNumber.isNotEmpty)
        (l10n.wardrobeFormOrderNumberLabel, orderNumber),
      if (purchase.returnDeadline != null)
        (
          l10n.wardrobeFormReturnDeadlineLabel,
          dateFormat.format(purchase.returnDeadline!),
        ),
      if (purchase.returnStatus.isNotEmpty && purchase.returnStatus != 'none')
        (
          l10n.wardrobeDetailReturnStatusLabel,
          wardrobeReturnStatusLabel(l10n, purchase.returnStatus),
        ),
      if (refund != null) (l10n.wardrobeDetailRefundLabel, refund),
      if (purchase.warrantyExpires != null)
        (
          l10n.wardrobeFormWarrantyExpiresLabel,
          dateFormat.format(purchase.warrantyExpires!),
        ),
    ];

    if (rows.isEmpty) {
      return Text(
        l10n.wardrobeDetailNoPurchase,
        style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
      );
    }
    return WardrobeDetailRows(rows: rows);
  }
}

class _LocationSection extends ConsumerWidget {
  const _LocationSection({
    required this.location,
    required this.canManage,
    required this.onMove,
  });

  final WardrobeLocationCurrent? location;
  final bool canManage;
  final VoidCallback onMove;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final location = this.location;
    final placed = location?.placed ?? false;
    final isPseudo =
        location?.pseudoLocation != null && location?.pseudoLocation != 'none';
    final hostLocationId = (!isPseudo) ? location?.locationId : null;
    final hostLocation = hostLocationId == null
        ? null
        : ref.watch(_wardrobeHostLocationProvider(hostLocationId));
    final resolved = hostLocation?.valueOrNull;

    final Widget label;
    if (!placed || (!isPseudo && hostLocationId == null)) {
      label = Text(
        l10n.wardrobeDetailLocationUnplaced,
        style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
      );
    } else if (isPseudo) {
      label = Text(
        wardrobePseudoLocationLabel(l10n, location!.pseudoLocation!),
        style: theme.textTheme.bodyMedium,
      );
    } else if (resolved != null) {
      label = Semantics(
        link: true,
        child: InkWell(
          onTap: () =>
              context.push(Routes.locationDetail_(id: hostLocationId!)),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              widthFactor: 1,
              child: Text(
                resolved.name,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.accentDeep,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
        ),
      );
    } else if (hostLocation?.isLoading ?? false) {
      label = const SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    } else {
      label = Text(
        l10n.wardrobeDetailUnknownLocation,
        style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
      );
    }

    final note = location?.note;
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.sm,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            label,
            if (placed && note != null && note.isNotEmpty)
              Text(
                note,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.inkSoft,
                ),
              ),
          ],
        ),
        if (canManage)
          HButton.tonal(
            small: true,
            onPressed: onMove,
            icon: Icons.place_outlined,
            label: placed
                ? l10n.wardrobeDetailLocationMoveAction
                : l10n.wardrobeDetailLocationPlaceAction,
          ),
      ],
    );
  }
}
