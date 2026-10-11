// Wardrobe item detail screen (Phase 3, task 4). Sections: attributes,
// purchase, location, photos, timeline/status, wear/cost-per-wear. Every
// mutation is owner-gated by `wardrobeCapabilitiesProvider.canManageItems`;
// the backend's own 403 remains the final authority regardless of what this
// screen shows.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../locations/data/locations_repository.dart';
import '../../../locations/models/location_models.dart';
import '../../controllers/wardrobe_item_detail_controller.dart';
import '../../controllers/wardrobe_items_controller.dart';
import '../../controllers/wardrobe_lifecycle_controller.dart';
import '../../controllers/wardrobe_mutation_status.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_core_models.dart';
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

/// Resolves a host location's name for the Wave 4 wardrobe → location link.
/// Returns null (never throws) when the location can't be resolved, so the
/// UI falls back to the raw id rather than breaking the section.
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
        ref.invalidate(wardrobeItemsControllerProvider);
        if (!context.mounted) return;
        final messenger = ScaffoldMessenger.of(context);
        context.pop();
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
    // timeline/status and the dashboard/list summaries after either
    // succeeds.
    ref.listen(lifecycleProvider.select((value) => value.lendStatus), (
      previous,
      next,
    ) {
      if (next == WardrobeMutationStatus.success) {
        lifecycleController.clearLendFeedback();
        controller.refresh();
        ref.invalidate(wardrobeItemsControllerProvider);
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
        ref.invalidate(wardrobeItemsControllerProvider);
      } else if (next == WardrobeMutationStatus.failure) {
        lifecycleController.clearReturnFeedback();
      }
    });

    if (state.status == WardrobeItemDetailStatus.loading &&
        state.item == null) {
      return Scaffold(
        appBar: AppBar(),
        body: LoadingView(
          message: l10n.wardrobeDetailLoading,
          semanticsLabel: l10n.wardrobeDetailLoading,
        ),
      );
    }

    if (state.status == WardrobeItemDetailStatus.notFound) {
      return Scaffold(
        appBar: AppBar(),
        body: EmptyStateView(
          icon: Icons.search_off_outlined,
          title: l10n.wardrobeDetailNotFoundTitle,
          subtitle: l10n.wardrobeDetailNotFoundBody,
          action: FilledButton(
            onPressed: () => Navigator.of(context).maybePop(),
            child: Text(l10n.wardrobeDetailGoBack),
          ),
        ),
      );
    }

    if (state.status == WardrobeItemDetailStatus.forbidden) {
      return Scaffold(
        appBar: AppBar(),
        body: EmptyStateView(
          icon: Icons.lock_outline,
          title: l10n.wardrobeDetailForbiddenTitle,
          subtitle: l10n.wardrobeDetailForbiddenBody,
          action: FilledButton(
            onPressed: () => Navigator.of(context).maybePop(),
            child: Text(l10n.wardrobeDetailGoBack),
          ),
        ),
      );
    }

    if (state.status == WardrobeItemDetailStatus.failure &&
        state.item == null) {
      return Scaffold(
        appBar: AppBar(),
        body: ErrorView(
          message: l10n.wardrobeDetailErrorTitle,
          retryLabel: l10n.retry,
          onRetry: controller.retry,
        ),
      );
    }

    final item = state.item!;
    final canManage = capabilities.canManageItems;

    return Scaffold(
      appBar: AppBar(
        title: Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: canManage
            ? [
                IconButton(
                  tooltip: l10n.wardrobeDetailEditTooltip,
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () async {
                    await context.push(Routes.wardrobeItemEdit_(id: itemId));
                    if (context.mounted) controller.refresh();
                  },
                ),
                IconButton(
                  tooltip: l10n.wardrobeDetailDeleteTooltip,
                  icon: Icon(
                    Icons.delete_outline,
                    color: Theme.of(context).extension<HoomiColors>()!.danger,
                  ),
                  onPressed: () => _confirmDelete(context, controller),
                ),
              ]
            : null,
      ),
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (state.isRefreshing)
                const Padding(
                  padding: EdgeInsets.only(bottom: HoomiSpacing.sm),
                  child: LinearProgressIndicator(minHeight: 2),
                ),
              WardrobeSectionCard(
                title: l10n.wardrobeDetailAttributesSection,
                child: _AttributesSection(item: item),
              ),
              const SizedBox(height: HoomiSpacing.md),
              WardrobeSectionCard(
                title: l10n.wardrobeDetailPurchaseSection,
                child: _PurchaseSection(purchase: item.purchase),
              ),
              const SizedBox(height: HoomiSpacing.md),
              WardrobeSectionCard(
                title: l10n.wardrobeDetailLocationSection,
                child: _LocationSection(
                  location: state.location,
                  canManage: canManage,
                  onMove: () =>
                      _openMoveSheet(context, controller, state.location),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              WardrobeSectionCard(
                title: l10n.wardrobeDetailPhotosSection,
                child: WardrobePhotoSection(
                  itemId: itemId,
                  photos: state.photos,
                  canManage: canManage,
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              WardrobeSectionCard(
                title: l10n.wardrobeDetailTimelineSection,
                child: WardrobeStatusTimelineSection(
                  timeline: state.timeline,
                  canManage: canManage,
                  onChangeStatus: (status, reason) =>
                      controller.changeStatus(status, reason: reason),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              WardrobeSectionCard(
                title: l10n.wardrobeDetailWearSection,
                child: WardrobeWearSection(
                  todayWornCount: state.todayWornCount,
                  costPerWearRow: state.costPerWearRow,
                  canManage: canManage,
                  onLogWear: controller.logWear,
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              WardrobeSectionCard(
                title: l10n.wardrobeDetailCareSection,
                child: WardrobeCareSection(
                  care: lifecycleState.care,
                  hasCareRow: lifecycleState.hasCareRow,
                  washEvents: lifecycleState.washEvents,
                  damageNotes: lifecycleState.damageNotes,
                  canManage: capabilities.canManageLifecycle,
                  onEditCare: lifecycleController.putCare,
                  onLogWash: lifecycleController.logWash,
                  onLogDamage: lifecycleController.logDamageNote,
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              WardrobeSectionCard(
                title: l10n.wardrobeDetailLendingSection,
                child: WardrobeItemLendingSection(
                  activeLending: lifecycleState.activeLending,
                  canManage: capabilities.canManageLifecycle,
                  onLendOut: lifecycleController.lendOut,
                  onReturn: lifecycleController.returnLent,
                ),
              ),
              if (lifecycleState.rulesForItem.isNotEmpty) ...[
                const SizedBox(height: HoomiSpacing.md),
                WardrobeSectionCard(
                  title: l10n.wardrobeDetailRulesSection,
                  child: WardrobeItemRulesRow(
                    rules: lifecycleState.rulesForItem,
                  ),
                ),
              ],
              const SizedBox(height: HoomiSpacing.md),
              WardrobeResaleSection(
                itemId: itemId,
                isOwner: canManage,
                photos: state.photos,
              ),
              const SizedBox(height: HoomiSpacing.md),
              WardrobeDedupSection(itemId: itemId, isOwner: canManage),
              const SizedBox(height: HoomiSpacing.xl),
            ],
          ),
        ),
      ),
    );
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
    WardrobeItemDetailController controller,
    WardrobeLocationCurrent? current,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => WardrobeMoveLocationSheet(
        current: current,
        onSubmit: (request) async {
          final ok = await controller.move(request);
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

class _AttributesSection extends StatelessWidget {
  const _AttributesSection({required this.item});

  final WardrobeItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final attrs = item.attributes;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    final rows = <(String, String)>[
      (l10n.wardrobeFormTypeLabel, wardrobeTypeLabel(l10n, attrs.wardrobeType)),
      if (attrs.category != null)
        (
          l10n.wardrobeFormCategoryLabel,
          formatWardrobeEnumValue(attrs.category!),
        ),
      if (attrs.primaryColor != null)
        (
          l10n.wardrobeFormPrimaryColorLabel,
          formatWardrobeEnumValue(attrs.primaryColor!),
        ),
      if (attrs.secondaryColors.isNotEmpty)
        (
          l10n.wardrobeFormSecondaryColorsLabel,
          attrs.secondaryColors.map(formatWardrobeEnumValue).join(', '),
        ),
      if (attrs.pattern != null)
        (
          l10n.wardrobeFormPatternLabel,
          formatWardrobeEnumValue(attrs.pattern!),
        ),
      if (attrs.materials.isNotEmpty)
        (
          l10n.wardrobeFormMaterialsLabel,
          attrs.materials.map(formatWardrobeEnumValue).join(', '),
        ),
      if (attrs.sizeLabel != null)
        (l10n.wardrobeFormSizeLabelLabel, attrs.sizeLabel!),
      if (attrs.sizeSystem != null)
        (
          l10n.wardrobeFormSizeSystemLabel,
          formatWardrobeEnumValue(attrs.sizeSystem!),
        ),
      if (attrs.fit != null)
        (l10n.wardrobeFormFitLabel, formatWardrobeEnumValue(attrs.fit!)),
      if (attrs.usageFrequency != null)
        (
          l10n.wardrobeFormUsageFrequencyLabel,
          formatWardrobeEnumValue(attrs.usageFrequency!),
        ),
      if (attrs.seasons.isNotEmpty)
        (
          l10n.wardrobeFormSeasonsLabel,
          attrs.seasons.map(formatWardrobeEnumValue).join(', '),
        ),
      if (attrs.occasions.isNotEmpty)
        (
          l10n.wardrobeFormOccasionsLabel,
          attrs.occasions.map(formatWardrobeEnumValue).join(', '),
        ),
      if (attrs.styleTags.isNotEmpty)
        (
          l10n.wardrobeFormStyleTagsLabel,
          attrs.styleTags.map(formatWardrobeEnumValue).join(', '),
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (item.description != null && item.description!.isNotEmpty) ...[
          Text(item.description!, style: theme.textTheme.bodyMedium),
          const SizedBox(height: HoomiSpacing.sm),
        ],
        for (final row in rows)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 140,
                  child: Text(
                    row.$1,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkSoft,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(row.$2, style: theme.textTheme.bodyMedium),
                ),
              ],
            ),
          ),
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
    final price = formatWardrobeMoney(
      purchase.priceMinor,
      purchase.currency,
      locale,
    );

    final rows = <(String, String)>[
      if (purchase.purchaseDate != null)
        (
          l10n.wardrobeFormPurchaseDateLabel,
          dateFormat.format(purchase.purchaseDate!),
        ),
      if (price != null) (l10n.wardrobeFormPriceLabel, price),
      if (purchase.store != null)
        (l10n.wardrobeFormStoreLabel, purchase.store!),
      if (purchase.orderNumber != null)
        (l10n.wardrobeFormOrderNumberLabel, purchase.orderNumber!),
      if (purchase.returnDeadline != null)
        (
          l10n.wardrobeFormReturnDeadlineLabel,
          dateFormat.format(purchase.returnDeadline!),
        ),
      if (purchase.warrantyExpires != null)
        (
          l10n.wardrobeFormWarrantyExpiresLabel,
          dateFormat.format(purchase.warrantyExpires!),
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final row in rows)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 140,
                  child: Text(
                    row.$1,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkSoft,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(row.$2, style: theme.textTheme.bodyMedium),
                ),
              ],
            ),
          ),
      ],
    );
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

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!placed)
                Text(
                  l10n.wardrobeDetailLocationUnplaced,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.inkSoft,
                  ),
                )
              else if (isPseudo)
                Text(
                  formatWardrobeEnumValue(location!.pseudoLocation!),
                  style: theme.textTheme.bodyMedium,
                )
              else
                InkWell(
                  onTap: hostLocation?.valueOrNull == null
                      ? null
                      : () => context.push(
                          Routes.locationDetail_(id: hostLocationId!),
                        ),
                  child: Text(
                    hostLocation?.valueOrNull?.name ?? hostLocationId ?? '',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: hostLocation?.valueOrNull != null
                          ? colors.accentDeep
                          : null,
                      decoration: hostLocation?.valueOrNull != null
                          ? TextDecoration.underline
                          : null,
                    ),
                  ),
                ),
              if (placed && location!.note != null && location.note!.isNotEmpty)
                Text(
                  location.note!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.inkSoft,
                  ),
                ),
            ],
          ),
        ),
        if (canManage)
          OutlinedButton(
            onPressed: onMove,
            child: Text(
              placed
                  ? l10n.wardrobeDetailLocationMoveAction
                  : l10n.wardrobeDetailLocationPlaceAction,
            ),
          ),
      ],
    );
  }
}
