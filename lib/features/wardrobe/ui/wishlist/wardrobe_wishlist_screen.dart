// Wardrobe wishlist screen (Phase 5) — `/wardrobe/wishlist`.
//
// Wishlist items (newest first, fulfilled ones last) with priority, target
// price, availability and deadline; a toggle shows fulfilled items too.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_wishlist_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_secondary_models.dart';
import 'wardrobe_wishlist_format.dart';

const double _kMaxContentWidth = 720;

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

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.wardrobeWishlistTitle),
        actions: [
          IconButton(
            tooltip: l10n.wardrobeWishlistIncludeFulfilled,
            isSelected: state.includeFulfilled,
            icon: const Icon(Icons.check_circle_outline),
            selectedIcon: const Icon(Icons.check_circle),
            onPressed: () =>
                controller.setIncludeFulfilled(!state.includeFulfilled),
          ),
        ],
      ),
      floatingActionButton:
          canManage && state.status == WardrobeWishlistStatus.loaded
          ? FloatingActionButton.extended(
              icon: const Icon(Icons.add),
              label: Text(l10n.wardrobeWishlistNewAction),
              onPressed: openNew,
            )
          : null,
      body: SafeArea(
        child: switch (state.status) {
          WardrobeWishlistStatus.initial ||
          WardrobeWishlistStatus.loading => Center(
            child: LoadingView(semanticsLabel: l10n.wardrobeWishlistTitle),
          ),
          WardrobeWishlistStatus.failure => Center(
            child: ErrorView(
              message: l10n.wardrobeWishlistLoadError,
              retryLabel: l10n.retry,
              onRetry: controller.retry,
            ),
          ),
          WardrobeWishlistStatus.empty => RefreshIndicator(
            onRefresh: onRefresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(HoomiSpacing.md),
              children: [
                EmptyStateView(
                  icon: Icons.favorite_border_rounded,
                  title: l10n.wardrobeWishlistEmptyTitle,
                  subtitle: l10n.wardrobeWishlistEmptyBody,
                  action: canManage
                      ? FilledButton.icon(
                          icon: const Icon(Icons.add),
                          label: Text(l10n.wardrobeWishlistNewAction),
                          onPressed: openNew,
                        )
                      : null,
                ),
              ],
            ),
          ),
          WardrobeWishlistStatus.loaded => RefreshIndicator(
            onRefresh: onRefresh,
            child: Builder(
              builder: (context) {
                final items = [
                  ...state.items.where((it) => it.fulfilledAt == null),
                  ...state.items.where((it) => it.fulfilledAt != null),
                ];
                return ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsetsDirectional.fromSTEB(
                    HoomiSpacing.md,
                    HoomiSpacing.md,
                    HoomiSpacing.md,
                    HoomiSpacing.xl3 + HoomiSpacing.md,
                  ),
                  itemCount: items.length + (state.hasMore ? 1 : 0),
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: HoomiSpacing.sm),
                  itemBuilder: (context, index) {
                    if (index == items.length) {
                      return Center(
                        child: state.isLoadingMore
                            ? const CircularProgressIndicator()
                            : TextButton.icon(
                                icon: const Icon(Icons.expand_more),
                                label: Text(l10n.wardrobeSearchLoadMore),
                                onPressed: controller.loadMore,
                              ),
                      );
                    }
                    final item = items[index];
                    return Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: _kMaxContentWidth,
                        ),
                        child: _WishlistItemTile(
                          item: item,
                          isOwner: canManage,
                          isDeleting: state.pendingDeleteIds.contains(item.id),
                          onTap: () => context.push(
                            Routes.wardrobeWishlistDetail_(id: item.id),
                          ),
                          onDelete: () => _confirmDelete(context, ref, item),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        },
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
Future<bool> confirmWishlistDelete(BuildContext context) async {
  final l10n = AppLocalizations.of(context)!;
  final colorScheme = Theme.of(context).colorScheme;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      icon: Icon(Icons.delete_outline, color: colorScheme.error),
      title: Text(l10n.wardrobeWishlistDeleteTitle),
      content: Text(l10n.wardrobeWishlistDeleteBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: colorScheme.error,
            foregroundColor: colorScheme.onError,
          ),
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(l10n.wardrobeWishlistDeleteAction),
        ),
      ],
    ),
  );
  return confirmed ?? false;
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
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final isFulfilled = item.fulfilledAt != null;
    final isHigh = item.priority == WardrobeWishlistPriority.high;

    return HoomiCard(
      onTap: isDeleting ? null : onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(top: 2),
                child: Icon(
                  isFulfilled
                      ? Icons.check_circle_rounded
                      : Icons.favorite_border_rounded,
                  color: isFulfilled ? colors.success : colors.accent,
                  size: 20,
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  item.product,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    decoration: isFulfilled ? TextDecoration.lineThrough : null,
                  ),
                ),
              ),
              if (isOwner)
                IconButton(
                  tooltip: l10n.wardrobeWishlistDeleteAction,
                  icon: isDeleting
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.delete_outline),
                  onPressed: isDeleting ? null : onDelete,
                ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              if (item.targetPriceMinor > 0)
                Chip(
                  avatar: const Icon(Icons.sell_outlined, size: 16),
                  label: Text(
                    formatWardrobeWishlistMoney(
                      item.targetPriceMinor,
                      item.currency,
                      locale,
                    ),
                  ),
                  visualDensity: VisualDensity.compact,
                ),
              if (isFulfilled)
                Chip(
                  backgroundColor: colors.success.withValues(alpha: 0.15),
                  avatar: Icon(Icons.check, size: 14, color: colors.success),
                  label: Text(l10n.wardrobeWishlistFulfilledBadge),
                  visualDensity: VisualDensity.compact,
                )
              else
                Chip(
                  avatar: Icon(
                    Icons.flag_outlined,
                    size: 16,
                    color: isHigh ? colors.danger : null,
                  ),
                  label: Text(
                    l10n.wardrobeWishlistPriorityChip(
                      wardrobeWishlistPriorityLabel(l10n, item.priority),
                    ),
                  ),
                  visualDensity: VisualDensity.compact,
                ),
              if (item.availability != WardrobeWishlistAvailability.inStock)
                Chip(
                  label: Text(
                    wardrobeWishlistAvailabilityLabel(l10n, item.availability),
                  ),
                  visualDensity: VisualDensity.compact,
                ),
              if (!isFulfilled && item.purchaseDeadline != null)
                Chip(
                  avatar: const Icon(Icons.event_outlined, size: 16),
                  label: Text(
                    l10n.wardrobeWishlistDeadlineChip(
                      formatWardrobeWishlistDate(
                        item.purchaseDeadline!,
                        locale,
                      ),
                    ),
                  ),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
