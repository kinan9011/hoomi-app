import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'food_repository.dart';

/// FutureProvider that triggers POST /food/warnings/check and returns refreshed list.
final foodWarningsRefreshProvider = FutureProvider.autoDispose<List<dynamic>>((
  ref,
) async {
  final repo = ref.watch(foodRepositoryProvider);
  return repo.checkWarnings();
});
