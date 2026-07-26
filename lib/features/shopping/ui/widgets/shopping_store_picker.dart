import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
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
    final isLoading = state.status == ShoppingStoresStatus.initial ||
        state.status == ShoppingStoresStatus.loading;

    if (isLoading && state.stores.isEmpty) {
      return Center(
        child: Semantics(
          excludeSemantics: true,
          label: l10n.shoppingLoadingStores,
          child: const CircularProgressIndicator(),
        ),
      );
    }

    if (state.stores.isEmpty) {
      return CustomScrollView(
        primary: false,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(HoomiSpacing.xl),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.storefront_outlined,
                        size: 56,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: HoomiSpacing.lg),
                      Text(
                        l10n.shoppingTripChooseStoreTitle,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.sm),
                      Text(
                        l10n.shoppingTripNoStores,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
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
                  final store = state.stores[index ~/ 2];
                  return ShoppingStoreCard(
                    key: ValueKey(store.id),
                    store: store,
                    onTap: isSelecting ? null : () => onSelected(store.id),
                  );
                }, childCount: state.stores.length * 2 - 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}