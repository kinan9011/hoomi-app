import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/food_models.dart';
import 'food_repository.dart';
import 'food_sync.dart';

/// `GET /food/items/by-location` — items with at least one active batch,
/// counted per location, largest first. Items without a location come back
/// as `locationId: ''`, `locationName: ''`; render a localized label for that
/// row and list it with `locationId=none`.
///
/// Reloads on a collection switch and after any food write.
final foodByLocationProvider = FutureProvider.autoDispose<List<LocationCount>>((
  ref,
) {
  watchFoodDataChanges(ref);
  return ref.watch(foodRepositoryProvider).fetchItemsByLocation();
});
