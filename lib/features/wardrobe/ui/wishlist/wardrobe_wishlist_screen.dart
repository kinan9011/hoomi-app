// Wardrobe wishlist screen (Phase 5) — `/wardrobe/wishlist`.
//
// Displays wishlist items with priority, target price, availability, and filter toggle.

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

class WardrobeWishlistScreen extends ConsumerWidget {
  const WardrobeWishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeWishlistControllerProvider);
    final controller = ref.read(wardrobeWishlistControllerProvider.notifier);
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);
    final canManage = capabilities.canManageItems;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.wardrobeWishlistTitle),
        actions: [
          IconButton(
            tooltip: l10n.wardrobeWishlistIncludeFulfilled,
            icon: Icon(
              state.includeFulfilled
                  ? Icons.check_circle
                  : Icons.check_circle_outline,
            ),
            onPressed: () =>
                controller.setIncludeFulfilled(!state.includeFulfilled),
          ),
        ],
      ),
      floatingActionButton: canManage
          ? FloatingActionButton(
              tooltip: l10n.wardrobeWishlistNewAction,
              onPressed: () => context.push(Routes.wardrobeWishlistNew_),
              child: const Icon(Icons.add),
            )
          : null,
      body: SafeArea(
        child: switch (state.status) {
          WardrobeWishlistStatus.initial ||
          WardrobeWishlistStatus.loading => Center(
              child: LoadingView(message: l10n.wardrobeWishlistLoadError),
            ),
          WardrobeWishlistStatus.failure => Center(
              child: ErrorView(
                message: l10n.wardrobeWishlistLoadError,
                retryLabel: l10n.retry,
                onRetry: controller.retry,
              ),
            ),
          WardrobeWishlistStatus.empty => Center(
              child: EmptyStateView(
                icon: Icons.favorite_border_rounded,
                title: l10n.wardrobeWishlistEmptyTitle,
                subtitle: l10n.wardrobeWishlistEmptyBody,
                action: canManage
                    ? FilledButton.icon(
                        icon: const Icon(Icons.add),
                        label: Text(l10n.wardrobeWishlistNewAction),
                        onPressed: () =>
                            context.push(Routes.wardrobeWishlistNew_),
                      )
                    : null,
              ),
            ),
          WardrobeWishlistStatus.loaded => RefreshIndicator(
              onRefresh: controller.refresh,
              child: ListView.separated(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                itemCount: state.items.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: HoomiSpacing.sm),
                itemBuilder: (context, index) {
                  final item = state.items[index];
                  return _WishlistItemTile(
                    item: item,
                    isOwner: canManage,
                    isDeleting: state.pendingDeleteIds.contains(item.id),
                    onTap: () => context.push(
                      Routes.wardrobeWishlistDetail_(id: item.id),
                    ),
                    onDelete: () =>
                        _confirmDelete(context, controller, item),
                  );
                },
              ),
            ),
        },
      ),
    );
  }

  void _confirmDelete(
    BuildContext context,
    WardrobeWishlistController controller,
    WardrobeWishlistItem item,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    showDialog<bool>(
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
            onPressed: () {
              Navigator.of(dialogContext).pop(true);
              controller.deleteWishlistItem(item.id);
            },
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
  }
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final isFulfilled = item.fulfilledAt != null;

    return HoomiCard(
      onTap: isDeleting ? null : onTap,
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isFulfilled
                      ? Icons.check_circle_rounded
                      : Icons.favorite_border_rounded,
                  color: isFulfilled ? colors.success : colors.accent,
                  size: 20,
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Expanded(
                  child: Text(
                    item.product,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      decoration:
                          isFulfilled ? TextDecoration.lineThrough : null,
                    ),
                  ),
                ),
                if (isOwner)
                  IconButton(
                    icon: isDeleting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.delete_outline, size: 20),
                    onPressed: isDeleting ? null : onDelete,
                  ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Wrap(
              spacing: HoomiSpacing.xs,
              runSpacing: HoomiSpacing.xs,
              children: [
                Chip(
                  label: Text('${_formatPriority(l10n, item.priority)} priority'),
                  visualDensity: VisualDensity.compact,
                ),
                if (item.targetPriceMinor > 0)
                  Chip(
                    label: Text(
                      '${(item.targetPriceMinor / 100).toStringAsFixed(2)} ${item.currency}',
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
                Chip(
                  label: Text(_formatAvailability(l10n, item.availability)),
                  visualDensity: VisualDensity.compact,
                ),
                if (isFulfilled)
                  Chip(
                    backgroundColor: colors.success.withValues(alpha: 0.15),
                    avatar: const Icon(Icons.check, size: 14),
                    label: Text(l10n.wardrobeWishlistFulfilledBadge),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatPriority(AppLocalizations l10n, String priority) {
    switch (priority) {
      case WardrobeWishlistPriority.low:
        return l10n.wardrobeWishlistPriorityLow;
      case WardrobeWishlistPriority.high:
        return l10n.wardrobeWishlistPriorityHigh;
      case WardrobeWishlistPriority.medium:
      default:
        return l10n.wardrobeWishlistPriorityMedium;
    }
  }

  String _formatAvailability(AppLocalizations l10n, String availability) {
    switch (availability) {
      case WardrobeWishlistAvailability.backorder:
        return l10n.wardrobeWishlistBackorder;
      case WardrobeWishlistAvailability.discontinued:
        return l10n.wardrobeWishlistDiscontinued;
      case WardrobeWishlistAvailability.inStock:
      default:
        return l10n.wardrobeWishlistInStock;
    }
  }
}
