import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/adaptive_shell.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/shopping_stores_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_store_card.dart';
import 'widgets/shopping_store_form_sheet.dart';

class ShoppingStoresScreen extends ConsumerStatefulWidget {
  const ShoppingStoresScreen({super.key, required this.showAppBar});

  final bool showAppBar;

  @override
  ConsumerState<ShoppingStoresScreen> createState() =>
      _ShoppingStoresScreenState();
}

class _ShoppingStoresScreenState extends ConsumerState<ShoppingStoresScreen> {
  /// Search only earns its space once the list no longer fits at a glance.
  static const _searchThreshold = 6;

  final _searchController = TextEditingController();
  String _query = '';
  ShoppingStoresSort _sort = ShoppingStoresSort.name;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
  }

  Future<void> _refresh() =>
      ref.read(shoppingStoresControllerProvider.notifier).retry();

  void _showCreateStoreSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: false,
      backgroundColor: Colors.transparent,
      builder: (_) => const ShoppingStoreFormSheet.create(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(shoppingStoresControllerProvider);
    final l10n = AppLocalizations.of(context)!;
    final isCompact = HoomiFoldAwarePane.effectiveWidth(context) < 600;
    final stores = state.stores;
    final visible = filterAndSortStores(stores, query: _query, sort: _sort);
    final showSearch = stores.length >= _searchThreshold || _query.isNotEmpty;

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              leading: shellLeading(context),
              actions: [
                if (stores.length > 1)
                  _SortMenu(
                    value: _sort,
                    onChanged: (next) => setState(() => _sort = next),
                  ),
              ],
            )
          : null,
      floatingActionButton: isCompact && stores.isNotEmpty
          ? FloatingActionButton.extended(
              tooltip: l10n.shoppingAddStore,
              onPressed: _showCreateStoreSheet,
              icon: const Icon(Icons.add),
              label: Text(l10n.shoppingAddStore),
            )
          : null,
      body: HoomiFoldAwarePane(
        child: SafeArea(
          top: !widget.showAppBar,
          child: HoomiOneUiResponsiveContent(
            maxWidth: 1200,
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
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
                        showAction: !isCompact && stores.isNotEmpty,
                        onAddStore: _showCreateStoreSheet,
                      ),
                    ),
                  ),
                  if (showSearch)
                    SliverPadding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        HoomiSpacing.md,
                        0,
                        HoomiSpacing.md,
                        HoomiSpacing.md,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: TextField(
                          controller: _searchController,
                          onChanged: (value) => setState(() => _query = value),
                          textInputAction: TextInputAction.search,
                          decoration: InputDecoration(
                            hintText: l10n.shoppingStoresSearchHint,
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: _query.isEmpty
                                ? null
                                : IconButton(
                                    tooltip: l10n.shoppingStoresClearSearch,
                                    onPressed: _clearSearch,
                                    icon: const Icon(Icons.close),
                                  ),
                          ),
                        ),
                      ),
                    ),
                  if (state.status == ShoppingStoresStatus.loading &&
                      stores.isNotEmpty)
                    const SliverToBoxAdapter(
                      child: LinearProgressIndicator(minHeight: 2),
                    ),
                  if (state.status == ShoppingStoresStatus.failure &&
                      stores.isNotEmpty)
                    SliverPadding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        HoomiSpacing.md,
                        0,
                        HoomiSpacing.md,
                        HoomiSpacing.md,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: HoomiInlineErrorBanner(
                          message: l10n.shoppingStoresLoadFailure,
                          retryLabel: l10n.shoppingRetry,
                          onRetry: _refresh,
                        ),
                      ),
                    ),
                  ..._buildContentSlivers(
                    context,
                    status: state.status,
                    stores: stores,
                    visible: visible,
                  ),
                  // Room for the extended FAB so it never covers the last card.
                  const SliverToBoxAdapter(
                    child: SizedBox(height: HoomiSpacing.xl2 * 2),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildContentSlivers(
    BuildContext context, {
    required ShoppingStoresStatus status,
    required List<StoreOut> stores,
    required List<StoreOut> visible,
  }) {
    final l10n = AppLocalizations.of(context)!;

    if (stores.isEmpty &&
        (status == ShoppingStoresStatus.loading ||
            status == ShoppingStoresStatus.initial)) {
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
            onRetry: _refresh,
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
                onPressed: _showCreateStoreSheet,
                icon: const Icon(Icons.add),
                label: Text(l10n.shoppingAddStore),
              ),
            ),
          ),
        ),
      ];
    }

    if (visible.isEmpty) {
      // Top-aligned under the search field (not SliverFillRemaining, whose
      // intrinsic sizing under-measured this view and overflowed).
      return <Widget>[
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: EmptyStateView(
              icon: Icons.search_off,
              title: l10n.shoppingStoresNoMatches(_query.trim()),
              action: TextButton(
                onPressed: _clearSearch,
                child: Text(l10n.shoppingStoresClearSearch),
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
          final rowCount = (visible.length / columns).ceil();

          return SliverPadding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: HoomiSpacing.md,
            ),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, rowIndex) {
                return Padding(
                  padding: const EdgeInsetsDirectional.only(
                    bottom: HoomiSpacing.md,
                  ),
                  child: IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var column = 0; column < columns; column++) ...[
                          if (column > 0)
                            const SizedBox(width: HoomiSpacing.md),
                          Expanded(
                            child: _buildStoreCell(
                              visible,
                              rowIndex * columns + column,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              }, childCount: rowCount),
            ),
          );
        },
      ),
    ];
  }

  Widget _buildStoreCell(List<StoreOut> stores, int index) {
    if (index >= stores.length) return const SizedBox.shrink();
    final store = stores[index];
    return ShoppingStoreCard(
      key: ValueKey(store.id),
      store: store,
      onTap: () => context.push(Routes.shoppingStoreDetail_(id: store.id)),
    );
  }
}

class _SortMenu extends StatelessWidget {
  const _SortMenu({required this.value, required this.onChanged});

  final ShoppingStoresSort value;
  final ValueChanged<ShoppingStoresSort> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PopupMenuButton<ShoppingStoresSort>(
      tooltip: l10n.shoppingStoresSortTooltip,
      icon: const Icon(Icons.sort),
      initialValue: value,
      onSelected: onChanged,
      itemBuilder: (context) => [
        CheckedPopupMenuItem(
          value: ShoppingStoresSort.name,
          checked: value == ShoppingStoresSort.name,
          child: Text(l10n.shoppingStoresSortName),
        ),
        CheckedPopupMenuItem(
          value: ShoppingStoresSort.recentlyUpdated,
          checked: value == ShoppingStoresSort.recentlyUpdated,
          child: Text(l10n.shoppingStoresSortRecent),
        ),
      ],
    );
  }
}

class _StoresPageHeader extends StatelessWidget {
  const _StoresPageHeader({required this.showAction, required this.onAddStore});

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
        Semantics(
          header: true,
          child: Text(
            l10n.shoppingStoresTitle,
            style: theme.textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: colors.ink,
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Text(
            l10n.shoppingStoresDescription,
            style: theme.textTheme.bodyLarge?.copyWith(color: colors.inkMuted),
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
