// Read-only lookups shared by the trip and wishlist flows: the wardrobe items
// (pack-list names, "add item" picker, wishlist fulfil picker) and the looks
// ("add from Look" picker).
//
// These are autoDispose futures fetched straight from the repositories, so
// they never depend on whether the items/looks list screens were opened
// first (reading those keep-alive list controllers returned an empty list
// until their first load finished).

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/wardrobe_items_repository.dart';
import '../data/wardrobe_planning_repository.dart';
import '../models/wardrobe_core_models.dart';
import 'wardrobe_looks_controller.dart' show WardrobeLookSummary;

/// Every wardrobe item of the active collection, sorted by name.
final wardrobePickableItemsProvider =
    FutureProvider.autoDispose<List<WardrobeItem>>((ref) async {
      final items = await ref
          .watch(wardrobeItemsRepositoryProvider)
          .fetchItems();
      final sorted = [...items]
        ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      return sorted;
    });

/// Item id -> item, for resolving names of pack-list rows. Empty while the
/// items are loading or when the request failed (rows then fall back to a
/// generic label instead of a raw id).
final wardrobeItemsByIdProvider =
    Provider.autoDispose<Map<String, WardrobeItem>>((ref) {
      final items = ref.watch(wardrobePickableItemsProvider).valueOrNull;
      if (items == null) return const <String, WardrobeItem>{};
      return {for (final item in items) item.id: item};
    });

/// Looks of the active collection that have an id, sorted by name.
final wardrobePickableLooksProvider =
    FutureProvider.autoDispose<List<WardrobeLookSummary>>((ref) async {
      final response = await ref
          .watch(wardrobePlanningRepositoryProvider)
          .fetchLooks();
      final looks =
          response.looks
              .map(WardrobeLookSummary.fromRawRow)
              .where((look) => look.id.isNotEmpty)
              .toList()
            ..sort(
              (a, b) => (a.name ?? '').toLowerCase().compareTo(
                (b.name ?? '').toLowerCase(),
              ),
            );
      return looks;
    });
