// Wardrobe wishlist screen (Phase 5) — `/wardrobe/wishlist`.
//
// Wishlist items (newest first, fulfilled ones last) with priority, target
// price, availability and deadline; a toggle shows fulfilled items too.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../shell/widgets/glass_top_bar.dart';
import '../../controllers/wardrobe_wishlist_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_secondary_models.dart';
import 'wardrobe_wishlist_format.dart';

class WardrobeWishlistScreen extends ConsumerWidget {
  const WardrobeWishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeWishlistControllerProvider);
    final controller = ref.read(wardrobeWishlistControllerProvider.notifier);
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManageItems;

    Future<void> onRefresh() async {
      await controller.refresh();
      if (ref.read(wardrobeWishlistControllerProvider).error != null &&
          context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.wardrobeWishlistLoadError)));
      }
    }

    void openNew() => context.push(Routes.wardrobeWishlistNew_);

    final List<Widget> content = switch (state.status) {
      WardrobeWishlistStatus.initial || WardrobeWishlistStatus.loading => [
        SizedBox(
          height: 320,
          child: LoadingView(semanticsLabel: l10n.wardrobeWishlistTitle),
        ),
      ],
      WardrobeWishlistStatus.failure => [
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 320),
          child: ErrorView(
            message: l10n.wardrobeWishlistLoadError,
            retryLabel: l10n.retry,
            onRetry: controller.retry,
          ),
        ),
      ],
      WardrobeWishlistStatus.empty => [
        EmptyStateView(
          icon: Icons.favorite_border_rounded,
          title: l10n.wardrobeWishlistEmptyTitle,
          subtitle: l10n.wardrobeWishlistEmptyBody,
          action: canManage
              ? HButton(
                  icon: Icons.add_rounded,
                  label: l10n.wardrobeWishlistNewAction,
                  onPressed: openNew,
                )
              : null,
        ),
      ],
      WardrobeWishlistStatus.loaded => [
        for (final item in [
          ...state.items.where((it) => it.fulfilledAt == null),
          ...state.items.where((it) => it.fulfilledAt != null),
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _WishlistItemTile(
              item: item,
              isOwner: canManage,
              isDeleting: state.pendingDeleteIds.contains(item.id),
              onTap: () =>
                  context.push(Routes.wardrobeWishlistDetail_(id: item.id)),
              onDelete: () => _confirmDelete(context, ref, item),
            ),
          ),
        if (state.hasMore)
          Center(
            child: HButton.ghost(
              icon: Icons.expand_more_rounded,
              label: l10n.wardrobeSearchLoadMore,
              loading: state.isLoadingMore,
              onPressed: controller.loadMore,
            ),
          ),
        // Keeps the last card clear of the FAB.
        const SizedBox(height: 72),
      ],
    };

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton:
          canManage && state.status == WardrobeWishlistStatus.loaded
          ? HFab(label: l10n.wardrobeWishlistNewAction, onPressed: openNew)
          : null,
      body: GlassScreen(
        top: shellTopBar(
          context,
          actions: [
            // Filled while fulfilled items are shown.
            HIconButton(
              icon: state.includeFulfilled
                  ? Icons.check_circle_rounded
                  : Icons.check_circle_outline_rounded,
              label: l10n.wardrobeWishlistIncludeFulfilled,
              accent: state.includeFulfilled,
              onPressed: () =>
                  controller.setIncludeFulfilled(!state.includeFulfilled),
            ),
          ],
        ),
        onRefresh: onRefresh,
        children: [
          BigTitle(
            title: l10n.wardrobeWishlistTitle,
            module: HoomiModule.wardrobe,
          ),
          ...content,
        ],
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    WardrobeWishlistItem item,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await confirmWishlistDelete(context);
    if (!confirmed || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    final ok = await ref
        .read(wardrobeWishlistControllerProvider.notifier)
        .deleteWishlistItem(item.id);
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          ok
              ? l10n.wardrobeWishlistDeleteSuccess
              : l10n.wardrobeWishlistDeleteError,
        ),
      ),
    );
  }
}

/// The "Remove from wishlist?" confirmation. Returns true when confirmed.
Future<bool> confirmWishlistDelete(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return ConfirmDeleteSheet.show(
    context,
    icon: Icons.delete_outline_rounded,
    title: l10n.wardrobeWishlistDeleteTitle,
    description: l10n.wardrobeWishlistDeleteBody,
    destructiveLabel: l10n.wardrobeWishlistDeleteAction,
    keepLabel: l10n.cancel,
  );
}

class _WishlistItemTile extends StatelessWidget {
  const _WishlistItemTile({
    required this.item,
    required this.isOwner,
    required this.isDeleting,
    required this.onTap,
    required this.onDelete,
  });

  final WardrobeWishlistItem item;
  final bool isOwner;
  final bool isDeleting;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final locale = Localizations.localeOf(context).toString();
    final isFulfilled = item.fulfilledAt != null;
    final isHigh = item.priority == WardrobeWishlistPriority.high;

    return GlassCard(
      onTap: isDeleting ? null : onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HThumb(
                icon: isFulfilled
                    ? Icons.check_circle_rounded
                    : Icons.favorite_rounded,
                hue: isFulfilled ? 150 : HoomiModule.wardrobe.hue,
                size: 44,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    item.product,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style:
                        hText(
                          context,
                          16,
                          weight: FontWeight.w700,
                          color: isFulfilled ? g.inkSoft : g.ink,
                        ).copyWith(
                          decoration: isFulfilled
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                  ),
                ),
              ),
              if (isOwner)
                isDeleting
                    ? const SizedBox.square(
                        dimension: 44,
                        child: Center(
                          child: SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      )
                    : HIconButton(
                        icon: Icons.delete_outline_rounded,
                        label: l10n.wardrobeWishlistDeleteAction,
                        onPressed: onDelete,
                      ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              if (item.targetPriceMinor > 0)
                HPill(
                  icon: Icons.sell_outlined,
                  label: formatWardrobeWishlistMoney(
                    item.targetPriceMinor,
                    item.currency,
                    locale,
                  ),
                ),
              if (isFulfilled)
                HPill(
                  tone: HTone.ok,
                  icon: Icons.check_rounded,
                  label: l10n.wardrobeWishlistFulfilledBadge,
                )
              else
                HPill(
                  tone: isHigh ? HTone.danger : HTone.info,
                  icon: Icons.flag_outlined,
                  label: l10n.wardrobeWishlistPriorityChip(
                    wardrobeWishlistPriorityLabel(l10n, item.priority),
                  ),
                ),
              if (item.availability != WardrobeWishlistAvailability.inStock)
                HPill(
                  tone: HTone.warn,
                  label: wardrobeWishlistAvailabilityLabel(
                    l10n,
                    item.availability,
                  ),
                ),
              if (!isFulfilled && item.purchaseDeadline != null)
                HPill(
                  icon: Icons.event_outlined,
                  label: l10n.wardrobeWishlistDeadlineChip(
                    formatWardrobeWishlistDate(item.purchaseDeadline!, locale),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
