import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/pantry/pantry_enums.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../../food/data/food_repository.dart';
import '../../food/ui/food_barcode_scan_screen.dart';
import '../data/shopping_detail_controller.dart';
import '../data/shopping_stores_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_store_picker.dart';
import 'widgets/shopping_trip_item_row.dart';

class TripItem {
  const TripItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.checked,
    required this.aisleOrder,
  });

  final String id;
  final String name;
  final int quantity;
  final String unit;
  final bool checked;
  final int aisleOrder;
}

class TripGroup {
  const TripGroup({
    required this.aisleName,
    required this.aisleOrder,
    required this.items,
  });

  final String aisleName;
  final int aisleOrder;
  final List<TripItem> items;
}

class ShoppingTripScreen extends ConsumerStatefulWidget {
  const ShoppingTripScreen({super.key, required this.listId, this.storeId});

  final String listId;
  final String? storeId;

  @override
  ConsumerState<ShoppingTripScreen> createState() => _ShoppingTripScreenState();
}

class _ShoppingTripScreenState extends ConsumerState<ShoppingTripScreen> {
  String? _activeStoreId;

  @override
  void initState() {
    super.initState();
    _activeStoreId = widget.storeId;
  }

  StoreOut? _activeStore(List<StoreOut> stores) {
    for (final store in stores) {
      if (store.id == _activeStoreId) return store;
    }
    return null;
  }

  Future<void> _selectStore(String storeId) async {
    setState(() => _activeStoreId = storeId);
    await ref
        .read(shoppingStoresControllerProvider.notifier)
        .loadStoreDetail(storeId);
  }

  Future<void> _refreshTrip() async {
    final futures = <Future<void>>[
      ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .refresh(),
    ];
    if (_activeStoreId != null) {
      futures.add(
        ref
            .read(shoppingStoresControllerProvider.notifier)
            .loadStoreDetail(_activeStoreId!),
      );
    }
    await Future.wait(futures);
  }

  Future<void> _scanBarcode() async {
    final barcode = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const FoodBarcodeScanScreen()),
    );
    if (!mounted || barcode == null || _activeStoreId == null) return;

    try {
      final result = await ref
          .read(foodRepositoryProvider)
          .lookupBarcode(barcode);
      await ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .addItem(
            ShoppingItemCreate(
              name: result.name,
              quantity: 1,
              unit: PantryUnit.piece.toJson(),
              storeIds: [_activeStoreId!],
            ),
          );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not add scanned item.')),
      );
    }
  }

  Widget _body(
    ShoppingDetailState detailState,
    ShoppingStoresState storesState,
  ) {
    if (_activeStoreId == null) {
      return ShoppingStorePicker(onSelected: _selectStore);
    }

    if (detailState.status == ShoppingDetailStatus.initial ||
        detailState.status == ShoppingDetailStatus.loading) {
      final l10n = AppLocalizations.of(context)!;
      return LoadingView(message: l10n.shoppingLoadingTrip);
    }

    if (detailState.status == ShoppingDetailStatus.failure ||
        detailState.status == ShoppingDetailStatus.notFound) {
      return ErrorView(
        message: 'Could not load trip.',
        onRetry: ref
            .read(shoppingDetailControllerProvider(widget.listId).notifier)
            .retry,
        retryLabel: 'Retry',
      );
    }

    final store = _activeStore(storesState.stores);
    if (store == null) {
      final l10n = AppLocalizations.of(context)!;
      if (storesState.status == ShoppingStoresStatus.initial ||
          storesState.status == ShoppingStoresStatus.loading) {
        return LoadingView(message: l10n.shoppingLoadingStore);
      }
      return ErrorView(
        message: 'Could not load store.',
        onRetry: () => ref
            .read(shoppingStoresControllerProvider.notifier)
            .loadStoreDetail(_activeStoreId!),
        retryLabel: 'Retry',
      );
    }

    final controller = ref.read(
      shoppingDetailControllerProvider(widget.listId).notifier,
    )..setTripStore(store);
    final groups = controller.groups;
    if (groups.isEmpty) {
      return Center(
        child: EmptyStateView(
          icon: Icons.shopping_cart_outlined,
          title: 'Nothing on your list',
          subtitle: 'Add items to your shopping list before starting a trip.',
        ),
      );
    }

    return Column(
      children: [
        Expanded(
          child: RefreshIndicator(
            onRefresh: _refreshTrip,
            child: CustomScrollView(
              slivers: [
                for (final group in groups) ...[
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.md,
                        vertical: HoomiSpacing.sm,
                      ),
                      child: SectionHeader(label: group.aisleName),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate((_, index) {
                      final item = group.items[index];
                      final newStatus = item.checked
                          ? ShoppingItemStatus.pending
                          : ShoppingItemStatus.checked;
                      return ShoppingTripItemRow(
                        name: item.name,
                        quantity: item.quantity,
                        unit: item.unit,
                        checked: item.checked,
                        onToggle: () => ref
                            .read(
                              shoppingDetailControllerProvider(
                                widget.listId,
                              ).notifier,
                            )
                            .toggleItemChecked(item.id, newStatus),
                      );
                    }, childCount: group.items.length),
                  ),
                ],
                const SliverToBoxAdapter(
                  child: SizedBox(height: HoomiSpacing.md),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _footer(ShoppingDetailState state) {
    final total = state.items.fold<int>(0, (sum, item) {
      return sum +
          (item.actualPrice > 0 ? item.actualPrice : item.estimatedPrice);
    });
    final budget = state.list?.budget ?? 0;
    final progress = budget > 0
        ? (total / budget).clamp(0.0, 1.0).toDouble()
        : null;

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          HoomiSpacing.sm,
          HoomiSpacing.md,
          HoomiSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          border: Border(
            top: BorderSide(color: Theme.of(context).dividerColor),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Total: ${(total / 100).toStringAsFixed(2)}'),
            if (progress != null) ...[
              const SizedBox(height: HoomiSpacing.xs),
              LinearProgressIndicator(value: progress),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final detailState = ref.watch(
      shoppingDetailControllerProvider(widget.listId),
    );
    final storesState = ref.watch(shoppingStoresControllerProvider);
    final store = _activeStore(storesState.stores);
    if (store != null) {
      ref
          .read(shoppingDetailControllerProvider(widget.listId).notifier)
          .setTripStore(store);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Trip: ${detailState.list?.name ?? 'Shopping List'}'),
        actions: [
          TextButton(onPressed: () => context.pop(), child: const Text('Done')),
        ],
      ),
      body: SafeArea(child: _body(detailState, storesState)),
      bottomNavigationBar: _activeStoreId == null ? null : _footer(detailState),
      floatingActionButton: _activeStoreId == null
          ? null
          : FloatingActionButton(
              onPressed: _scanBarcode,
              tooltip: 'Scan barcode',
              child: const Icon(Icons.qr_code_scanner),
            ),
    );
  }
}
