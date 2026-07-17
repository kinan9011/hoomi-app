import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/food_models.dart';
import 'food_repository.dart';

final foodByLocationProvider = FutureProvider.autoDispose<List<LocationCount>>((
  ref,
) {
  return ref.watch(foodRepositoryProvider).fetchItemsByLocation();
});
