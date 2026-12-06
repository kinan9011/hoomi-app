import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/controllers/active_group_notifier.dart';
import '../models/food_models.dart';
import 'food_repository.dart';
import 'food_sync.dart';

/// `POST /food/warnings/check` — re-matches the collection's items against
/// the active recalls and returns them. Runs when first read (the screen
/// invalidates it to re-check); a match changes item warnings, so the other
/// food providers are told to reload.
final foodWarningsRefreshProvider =
    FutureProvider.autoDispose<List<FoodWarningOut>>((ref) async {
      ref.watch(activeGroupIdProvider.select((id) => id));
      final repo = ref.watch(foodRepositoryProvider);
      final warnings = await repo.checkWarnings();
      try {
        notifyFoodDataChanged(ref);
      } catch (_) {
        // Disposed while the check ran (screen left): nothing to notify.
      }
      return warnings;
    });
