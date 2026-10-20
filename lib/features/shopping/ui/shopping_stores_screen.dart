import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/shopping_stores_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_store_card.dart';
import 'widgets/shopping_store_form_sheet.dart';

/// Shopping stores (List pattern): big title, search once the list grows, a
/// 1 / 2 / 3 column grid of store tiles and an "Add store" FAB.
class ShoppingStoresScreen extends ConsumerStatefulWidget {
  /// [showAppBar] is kept for the route factory; the glass top bar is always
  /// drawn (the shell leaves it to the screen).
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
    final stores = state.stores;
    final visible = filterAndSortStores(stores, query: _query, sort: _sort);
    final showSearch = stores.length >= _searchThreshold || _query.isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: stores.isNotEmpty
          ? HFab(label: l10n.shoppingAddStore, onPressed: _showCreateStoreSheet)
          : null,
      body: GlassScreen(
        top: shellTopBar(
          context,
          actions: [
            if (stores.length > 1)
              _SortMenu(
                value: _sort,
                onChanged: (next) => setState(() => _sort = next),
              ),
          ],
        ),
        onRefresh: _refresh,
        children: [
          BigTitle(
            title: l10n.shoppingStoresTitle,
            subtitle: l10n.shoppingStoresDescription,
            module: HoomiModule.shopping,
          ),
          if (showSearch) ...[
            HField(
              controller: _searchController,
              hint: l10n.shoppingStoresSearchHint,
              icon: Icons.search_rounded,
              onChanged: (value) => setState(() => _query = value),
            ),
            const SizedBox(height: 14),
          ],
          if (state.status == ShoppingStoresStatus.loading && stores.isNotEmpty)
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: LinearProgressIndicator(
                minHeight: 2,
                borderRadius: BorderRadius.all(Radius.circular(4)),
              ),
            ),
          if (state.status == ShoppingStoresStatus.failure &&
              stores.isNotEmpty) ...[
            HoomiInlineErrorBanner(
              message: l10n.shoppingStoresLoadFailure,
              retryLabel: l10n.shoppingRetry,
              onRetry: _refresh,
            ),
            const SizedBox(height: 14),
          ],
          ..._buildContent(
            context,
            status: state.status,
            stores: stores,
            visible: visible,
          ),
        ],
      ),
    );
  }

  List<Widget> _buildContent(
    BuildContext context, {
    required ShoppingStoresStatus status,
    required List<StoreOut> stores,
    required List<StoreOut> visible,
  }) {
    final l10n = AppLocalizations.of(context)!;

    if (stores.isEmpty &&
        (status == ShoppingStoresStatus.loading ||
            status == ShoppingStoresStatus.initial)) {
      return [
        SizedBox(
          height: 320,
          child: LoadingView(message: l10n.shoppingLoadingStores),
        ),
      ];
    }

    if (status == ShoppingStoresStatus.failure && stores.isEmpty) {
      return [
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 320),
          child: ErrorView(
            message: l10n.shoppingStoresLoadFailure,
            onRetry: _refresh,
            retryLabel: l10n.shoppingRetry,
          ),
        ),
      ];
    }

    if (stores.isEmpty) {
      return [
        EmptyStateView(
          icon: Icons.storefront_outlined,
          title: l10n.shoppingNoStoresTitle,
          subtitle: l10n.shoppingNoStoresSubtitle,
          actionLabel: l10n.shoppingAddStore,
          actionIcon: Icons.add_rounded,
          onAction: _showCreateStoreSheet,
        ),
      ];
    }

    if (visible.isEmpty) {
      return [
        EmptyStateView(
          icon: Icons.search_off,
          title: l10n.shoppingStoresNoMatches(_query.trim()),
          action: HButton.ghost(
            label: l10n.shoppingStoresClearSearch,
            onPressed: _clearSearch,
          ),
        ),
      ];
    }

    return [
      LayoutBuilder(
        builder: (context, constraints) {
          final columns = switch (constraints.maxWidth) {
            < 600 => 1,
            < 840 => 2,
            _ => 3,
          };
          final rowCount = (visible.length / columns).ceil();
          return Column(
            children: [
              for (var row = 0; row < rowCount; row++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var column = 0; column < columns; column++) ...[
                          if (column > 0) const SizedBox(width: 12),
                          Expanded(
                            child: _buildStoreCell(
                              visible,
                              row * columns + column,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
      // Keeps the last tile clear of the FAB.
      const SizedBox(height: 72),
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
    final g = context.glass;
    return PopupMenuButton<ShoppingStoresSort>(
      tooltip: l10n.shoppingStoresSortTooltip,
      icon: const Icon(Icons.sort_rounded),
      style: IconButton.styleFrom(
        backgroundColor: g.bar.color,
        side: BorderSide(color: g.rim),
        fixedSize: const Size.square(44),
      ),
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
