import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/shopping_stores_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_fold_aware_pane.dart';
import 'widgets/shopping_store_card.dart';
import 'widgets/shopping_store_form_sheet.dart';

class ShoppingStoresScreen extends ConsumerWidget {
  const ShoppingStoresScreen({super.key, required this.showAppBar});

  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(shoppingStoresControllerProvider);
    final l10n = AppLocalizations.of(context)!;
    final isCompact = ShoppingFoldAwarePane.effectiveWidth(context) < 600;

    return Scaffold(
      appBar: showAppBar ? _buildAppBar(context, ) : null,
      floatingActionButton: isCompact && state.stores.isNotEmpty
          ? FloatingActionButton.extended(
        tooltip: l10n.shoppingAddStore,
        onPressed: () => _showCreateStoreSheet(context),
        icon: const Icon(Icons.add),
        label: Text(l10n.shoppingAddStore),
      )
          : null,
      body: ShoppingFoldAwarePane(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: RefreshIndicator(
                onRefresh: () => ref
                    .read(shoppingStoresControllerProvider.notifier)
                    .retry(),
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        HoomiSpacing.md,
                        HoomiSpacing.xl,
                        HoomiSpacing.md,
                        HoomiSpacing.md,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: _StoresPageHeader(
                          // Future: showTitle: !showAppBar,
                          showTitle: true,
                          showAction: !isCompact,
                          onAddStore: () => _showCreateStoreSheet(context),
                        ),
                      ),
                    ),
                    if (state.status == ShoppingStoresStatus.loading &&
                        state.stores.isNotEmpty)
                      const SliverToBoxAdapter(
                        child: LinearProgressIndicator(minHeight: 2),
                      ),
                    if (state.status == ShoppingStoresStatus.failure &&
                        state.stores.isNotEmpty)
                      SliverPadding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          HoomiSpacing.md,
                          0,
                          HoomiSpacing.md,
                          HoomiSpacing.md,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: _InlineLoadFailure(
                            message: l10n.shoppingStoresLoadFailure,
                            retryLabel: l10n.shoppingRetry,
                            onRetry: () => ref
                                .read(
                              shoppingStoresControllerProvider.notifier,
                            )
                                .retry(),
                          ),
                        ),
                      ),
                    ..._buildContentSlivers(
                      context: context,
                      ref: ref,
                      status: state.status,
                      stores: state.stores,
                    ),
                    const SliverToBoxAdapter(
                      child: SizedBox(height: HoomiSpacing.xl2),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }


  PreferredSizeWidget _buildAppBar(
      BuildContext context
      ) {

    return AppBar(leading: const BackButton());
  }

  List<Widget> _buildContentSlivers({
    required BuildContext context,
    required WidgetRef ref,
    required ShoppingStoresStatus status,
    required List<StoreOut> stores,
  }) {
    final l10n = AppLocalizations.of(context)!;

    if (status == ShoppingStoresStatus.loading && stores.isEmpty) {
      return <Widget>[
        SliverFillRemaining(
          hasScrollBody: false,
          child: LoadingView(message: l10n.shoppingLoadingStores),
        ),
      ];
    }

    if (status == ShoppingStoresStatus.failure && stores.isEmpty) {
      return <Widget>[
        SliverFillRemaining(
          hasScrollBody: false,
          child: ErrorView(
            message: l10n.shoppingStoresLoadFailure,
            onRetry: () => ref
                .read(shoppingStoresControllerProvider.notifier)
                .retry(),
            retryLabel: l10n.shoppingRetry,
          ),
        ),
      ];
    }

    if (stores.isEmpty) {
      return <Widget>[
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: EmptyStateView(
              icon: Icons.storefront_outlined,
              title: l10n.shoppingNoStoresTitle,
              subtitle: l10n.shoppingNoStoresSubtitle,
              action: FilledButton.icon(
                onPressed: () => _showCreateStoreSheet(context),
                icon: const Icon(Icons.add),
                label: Text(l10n.shoppingAddStore),
              ),
            ),
          ),
        ),
      ];
    }

    return <Widget>[
      SliverLayoutBuilder(
        builder: (context, constraints) {
          final columns = switch (constraints.crossAxisExtent) {
            < 600 => 1,
            < 840 => 2,
            _ => 3,
          };
          final rowCount = (stores.length / columns).ceil();

          return SliverPadding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: HoomiSpacing.md,
            ),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, rowIndex) {
                  return Padding(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: HoomiSpacing.md,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var column = 0; column < columns; column++) ...[
                          if (column > 0)
                            const SizedBox(width: HoomiSpacing.md),
                          Expanded(
                            child: _buildStoreCell(
                              context,
                              stores: stores,
                              index: rowIndex * columns + column,
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                },
                childCount: rowCount,
              ),
            ),
          );
        },
      ),
    ];
  }

  Widget _buildStoreCell(
      BuildContext context, {
        required List<StoreOut> stores,
        required int index,
      }) {
    if (index >= stores.length) return const SizedBox.shrink();
    final store = stores[index];
    return ShoppingStoreCard(
      store: store,
      onTap: () =>
          context.push(Routes.shoppingStoreDetail_(id: store.id)),
    );
  }

  void _showCreateStoreSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: false,
      backgroundColor: Colors.transparent,
      builder: (_) => const ShoppingStoreFormSheet.create(),
    );
  }
}

class _StoresPageHeader extends StatelessWidget {
  const _StoresPageHeader({
    required this.showTitle,
    required this.showAction,
    required this.onAddStore,
  });

  final bool showTitle;
  final bool showAction;
  final VoidCallback onAddStore;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle) ...[
          Semantics(
            header: true,
            child: Text(
              l10n.shoppingStoresTitle,
              style: theme.textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.inkMuted,
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
        ],
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Text(
            l10n.shoppingStoresDescription,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colors.inkMuted,
            ),
          ),
        ),
        if (showAction) ...[
          const SizedBox(height: HoomiSpacing.md),
          FilledButton.icon(
            onPressed: onAddStore,
            icon: const Icon(Icons.add),
            label: Text(l10n.shoppingAddStore),
          ),
        ],
      ],
    );
  }
}

class _InlineLoadFailure extends StatelessWidget {
  const _InlineLoadFailure({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.danger.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.danger.withValues(alpha: 0.24)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.error_outline, color: colors.danger),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(child: Text(message)),
              ],
            ),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(onPressed: onRetry, child: Text(retryLabel)),
            ),
          ],
        ),
      ),
    );
  }
}