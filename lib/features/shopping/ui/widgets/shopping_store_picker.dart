import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_stores_controller.dart';
import 'shopping_store_card.dart';

class ShoppingStorePicker extends ConsumerWidget {
  const ShoppingStorePicker({
    super.key,
    required this.onSelected,
    this.isSelecting = false,
  });

  final void Function(String storeId) onSelected;
  final bool isSelecting;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(shoppingStoresControllerProvider);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isLoading =
        state.status == ShoppingStoresStatus.initial ||
        state.status == ShoppingStoresStatus.loading;
    final stores = filterAndSortStores(
      state.stores,
      query: '',
      sort: ShoppingStoresSort.name,
    );

    if (isLoading && state.stores.isEmpty) {
      return LoadingView(semanticsLabel: l10n.shoppingLoadingStores);
    }

    if (state.stores.isEmpty) {
      return CustomScrollView(
        primary: false,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyStateView(
              icon: Icons.storefront_outlined,
              title: l10n.shoppingTripChooseStoreTitle,
              subtitle: l10n.shoppingTripNoStores,
            ),
          ),
        ],
      );
    }

    return AbsorbPointer(
      absorbing: isSelecting,
      child: AnimatedOpacity(
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 160),
        opacity: isSelecting ? 0.65 : 1,
        child: CustomScrollView(
          primary: false,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                HoomiSpacing.lg,
                HoomiSpacing.xl,
                HoomiSpacing.lg,
                HoomiSpacing.lg,
              ),
              sliver: SliverToBoxAdapter(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.storefront_outlined,
                        size: 44,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      Text(
                        l10n.shoppingTripChooseStoreTitle,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.xs),
                      Text(
                        l10n.shoppingTripChooseStoreSubtitle,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      if (isSelecting) ...[
                        const SizedBox(height: HoomiSpacing.md),
                        Semantics(
                          excludeSemantics: true,
                          label: l10n.shoppingLoadingStore,
                          child: const LinearProgressIndicator(),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                HoomiSpacing.lg,
                0,
                HoomiSpacing.lg,
                HoomiSpacing.xl,
              ),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  if (index.isOdd) {
                    return const SizedBox(height: HoomiSpacing.sm);
                  }
                  final store = stores[index ~/ 2];
                  return ShoppingStoreCard(
                    key: ValueKey(store.id),
                    store: store,
                    onTap: isSelecting ? null : () => onSelected(store.id),
                  );
                }, childCount: stores.length * 2 - 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
