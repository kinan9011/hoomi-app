import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/pantry/pantry_enums.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../data/shopping_detail_controller.dart';
import '../data/shopping_repository.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_store_picker.dart';
import 'widgets/shopping_trip_item_row.dart';

class ShoppingTripScreen extends ConsumerStatefulWidget {
  const ShoppingTripScreen({
    super.key,
    required this.listId,
    this.storeId,
  });

  final String listId;
  final String? storeId;

  @override
  ConsumerState<ShoppingTripScreen> createState() => _ShoppingTripScreenState();
}

class _ShoppingTripScreenState extends ConsumerState<ShoppingTripScreen> {
  String? _activeStoreId;
  AsyncValue<ShoppingTripOut>? _tripData;

  @override
  void initState() {
    super.initState();
    _activeStoreId = widget.storeId;
    if (_activeStoreId != null) {
      _loadTrip();
    }
  }

  Future<void> _loadTrip() async {
    setState(() {
      _tripData = const AsyncValue.loading();
    });
    try {
      final result = await ref
          .read(shoppingRepositoryProvider)
          .fetchTripView(widget.listId, _activeStoreId!);
      if (mounted) {
        setState(() {
          _tripData = AsyncValue.data(result);
        });
      }
    } catch (e, st) {
      if (mounted) {
        setState(() {
          _tripData = AsyncValue.error(e, st);
        });
      }
    }
  }

  String _listName() {
    return ref
            .read(shoppingDetailControllerProvider(widget.listId))
            .list
            ?.name ??
        'Shopping List';
  }

  Widget _body() {
    if (_activeStoreId == null) {
      return ShoppingStorePicker(
        onSelected: (id) {
          setState(() {
            _activeStoreId = id;
          });
          _loadTrip();
        },
      );
    }

    if (_tripData == null || _tripData!.isLoading) {
      return const LoadingView(message: 'Loading trip...');
    }

    if (_tripData!.hasError) {
      return ErrorView(
        message: 'Could not load trip.',
        onRetry: _loadTrip,
        retryLabel: 'Retry',
      );
    }

    return _tripContent(_tripData!.value!);
  }

  Widget _tripContent(ShoppingTripOut trip) {
    if (trip.groups.isEmpty) {
      return Center(
        child: EmptyStateView(
          icon: Icons.shopping_cart_outlined,
          title: 'Nothing on your list',
          subtitle: 'Add items to your shopping list before starting a trip.',
        ),
      );
    }

    final sortedGroups = [...trip.groups]
      ..sort((a, b) => a.aisleOrder.compareTo(b.aisleOrder));

    return RefreshIndicator(
      onRefresh: _loadTrip,
      child: CustomScrollView(
        slivers: [
          for (final group in sortedGroups) ...[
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
              delegate: SliverChildBuilderDelegate(
                (_, i) {
                  final item = group.items[i];
                  return ShoppingTripItemRow(
                    item: item,
                    onToggle: () {
                      final newStatus = item.checked
                          ? ShoppingItemStatus.pending
                          : ShoppingItemStatus.checked;
                      ref
                          .read(
                            shoppingDetailControllerProvider(widget.listId)
                                .notifier,
                          )
                          .toggleItemChecked(item.id, newStatus);
                    },
                  );
                },
                childCount: group.items.length,
              ),
            ),
          ],
          const SliverToBoxAdapter(
            child: SizedBox(height: HoomiSpacing.xl2),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Trip: ${_listName()}'),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Done'),
          ),
        ],
      ),
      body: _body(),
    );
  }
}
