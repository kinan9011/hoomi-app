// Wardrobe item detail screen. Sections: attributes, purchase, location,
// photos, timeline/status, wear/cost-per-wear, care, lending, rules,
// resale and duplicate check. Every mutation is owner-gated by
// `wardrobeCapabilitiesProvider`; the backend's own 403 remains the final
// authority regardless of what this screen shows.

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
import '../../controllers/wardrobe_dashboard_controller.dart';
import '../../controllers/wardrobe_item_detail_controller.dart';
import '../../controllers/wardrobe_items_controller.dart';
import '../../controllers/wardrobe_lifecycle_controller.dart';
import '../../controllers/wardrobe_mutation_status.dart';
import '../../controllers/wardrobe_unknown_locations_controller.dart';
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
      if (state.status == WardrobeItemDetailStatus.notFound) {
        return Scaffold(
          appBar: AppBar(),
          body: EmptyStateView(
            icon: Icons.search_off_outlined,
            title: l10n.wardrobeDetailNotFoundTitle,
            subtitle: l10n.wardrobeDetailNotFoundBody,
            action: FilledButton(
              onPressed: () => _leave(context),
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
              onPressed: () => _leave(context),
              child: Text(l10n.wardrobeDetailGoBack),
            ),
          ),
        );
      }
      if (state.status == WardrobeItemDetailStatus.failure) {
        return Scaffold(
          appBar: AppBar(),
          body: ErrorView(
            message: l10n.wardrobeDetailErrorTitle,
            retryLabel: l10n.retry,
            onRetry: controller.retry,
          ),
        );
      }
      return Scaffold(
        appBar: AppBar(),
        body: LoadingView(
          message: l10n.wardrobeDetailLoading,
          semanticsLabel: l10n.wardrobeDetailLoading,
        ),
      );
    }

    final canManage = capabilities.canManageItems;
    final deleting = state.deleteStatus == WardrobeMutationStatus.submitting;

    return Scaffold(
      appBar: AppBar(
        title: Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: canManage
            ? [
                IconButton(
                  tooltip: l10n.wardrobeDetailEditTooltip,
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: deleting
                      ? null
                      : () async {
                          await context.push(
                            Routes.wardrobeItemEdit_(id: itemId),
                          );
                          if (context.mounted) controller.refresh();
                        },
                ),
                IconButton(
                  tooltip: l10n.wardrobeDetailDeleteTooltip,
                  icon: Icon(
                    Icons.delete_outline,
                    color: deleting
                        ? null
                        : Theme.of(context).extension<HoomiColors>()!.danger,
                  ),
                  onPressed: deleting
                      ? null
                      : () => _confirmDelete(context, controller),
                ),
              ]
            : null,
        bottom: (state.isRefreshing || deleting)
            ? const PreferredSize(
                preferredSize: Size.fromHeight(2),
                child: LinearProgressIndicator(minHeight: 2),
              )
            : null,
      ),
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final sections = _sections(
              context: context,
              ref: ref,
              state: state,
              item: item,
              controller: controller,
              lifecycleState: lifecycleState,
              lifecycleController: lifecycleController,
              canManage: canManage,
              canManageLifecycle: capabilities.canManageLifecycle,
            );
            final wide = constraints.maxWidth >= 900;
            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.md,
                HoomiSpacing.md,
                HoomiSpacing.xl,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: wide
                      ? _TwoColumn(sections: sections)
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (final section in sections) ...[
                              section,
                              const SizedBox(height: HoomiSpacing.md),
                            ],
                          ],
                        ),
                ),
              ),
            );
          },
        ),
      ),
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
          costPerWearRow: state.costPerWearRow,
          canManage: canManage,
          onLogWear: (request) async {
            final ok = await controller.logWear(request);
            if (ok) refreshWardrobeListSources(ref);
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

/// Desktop/tablet layout: two independent columns (alternating sections)
/// so tall sections don't leave large gaps beside short ones.
class _TwoColumn extends StatelessWidget {
  const _TwoColumn({required this.sections});

  final List<Widget> sections;

  @override
  Widget build(BuildContext context) {
    final left = <Widget>[];
    final right = <Widget>[];
    for (var i = 0; i < sections.length; i++) {
      (i.isEven ? left : right).addAll([
        sections[i],
        const SizedBox(height: HoomiSpacing.md),
      ]);
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: left,
          ),
        ),
        const SizedBox(width: HoomiSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: right,
          ),
        ),
      ],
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
      if (attrs.category != null)
        (
          l10n.wardrobeFormCategoryLabel,
          withOther(
            wardrobeCategoryLabel(l10n, attrs.category!),
            attrs.category!,
            attrs.categoryOther,
          ),
        ),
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
          OutlinedButton.icon(
            onPressed: onMove,
            icon: const Icon(Icons.place_outlined, size: 18),
            label: Text(
              placed
                  ? l10n.wardrobeDetailLocationMoveAction
                  : l10n.wardrobeDetailLocationPlaceAction,
            ),
          ),
      ],
    );
  }
}
