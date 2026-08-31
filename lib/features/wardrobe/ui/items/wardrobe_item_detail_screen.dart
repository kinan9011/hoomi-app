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
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_item_detail_controller.dart';
import '../../controllers/wardrobe_items_controller.dart';
import '../../controllers/wardrobe_mutation_status.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_core_models.dart';
import 'wardrobe_item_format.dart';
import 'widgets/wardrobe_move_location_sheet.dart';
import 'widgets/wardrobe_photo_section.dart';
import 'widgets/wardrobe_status_timeline_section.dart';
import 'widgets/wardrobe_wear_section.dart';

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
              _SectionCard(
                title: l10n.wardrobeDetailAttributesSection,
                child: _AttributesSection(item: item),
              ),
              const SizedBox(height: HoomiSpacing.md),
              _SectionCard(
                title: l10n.wardrobeDetailPurchaseSection,
                child: _PurchaseSection(purchase: item.purchase),
              ),
              const SizedBox(height: HoomiSpacing.md),
              _SectionCard(
                title: l10n.wardrobeDetailLocationSection,
                child: _LocationSection(
                  location: state.location,
                  canManage: canManage,
                  onMove: () =>
                      _openMoveSheet(context, controller, state.location),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              _SectionCard(
                title: l10n.wardrobeDetailPhotosSection,
                child: WardrobePhotoSection(
                  itemId: itemId,
                  photos: state.photos,
                  canManage: canManage,
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              _SectionCard(
                title: l10n.wardrobeDetailTimelineSection,
                child: WardrobeStatusTimelineSection(
                  timeline: state.timeline,
                  canManage: canManage,
                  onChangeStatus: (status, reason) =>
                      controller.changeStatus(status, reason: reason),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              _SectionCard(
                title: l10n.wardrobeDetailWearSection,
                child: WardrobeWearSection(
                  todayWornCount: state.todayWornCount,
                  costPerWearRow: state.costPerWearRow,
                  canManage: canManage,
                  onLogWear: controller.logWear,
                ),
              ),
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

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          child,
        ],
      ),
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

class _LocationSection extends StatelessWidget {
  const _LocationSection({
    required this.location,
    required this.canManage,
    required this.onMove,
  });

  final WardrobeLocationCurrent? location;
  final bool canManage;
  final VoidCallback onMove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final location = this.location;
    final placed = location?.placed ?? false;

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
              else ...[
                Text(
                  location!.pseudoLocation != null &&
                          location.pseudoLocation != 'none'
                      ? formatWardrobeEnumValue(location.pseudoLocation!)
                      : (location.locationId ?? ''),
                  style: theme.textTheme.bodyMedium,
                ),
                if (location.note != null && location.note!.isNotEmpty)
                  Text(
                    location.note!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkSoft,
                    ),
                  ),
              ],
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
