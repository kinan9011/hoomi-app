import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/network/connectivity_service.dart';
import '../../../core/offline/group_id_hash.dart';
import '../../../core/offline/offline_database_provider.dart';
import '../../settings/controllers/active_group_notifier.dart';
import 'cached_expenses_repository.dart';
import 'expenses_repository.dart';

/// Cache-aware `ExpensesRepository` provider used in production.
///
/// Phase 162 / OFFREAD-05. Decorator caches the primary read path; the rest
/// of the surface (statistics, importers, calendars, maps, …) is a straight
/// pass-through. Mutations bypass the cache.
final cachedExpensesRepositoryProvider = Provider<ExpensesRepository>((ref) {
  final decorator = CachedExpensesRepository(
    inner: ExpensesRepository(ref.watch(dioProvider)),
    db: ref.watch(appDatabaseProvider),
    activeGroupId: () {
      final id = ref.read(activeGroupIdProvider);
      return id == null ? null : groupIdHash(id);
    },
  );
  ref.listen<AsyncValue<bool>>(onlineStatusProvider, (prev, next) {
    final wasOnline = prev?.valueOrNull ?? false;
    final isOnline = next.valueOrNull ?? false;
    if (isOnline && !wasOnline) {
      Future.microtask(decorator.refreshTrackedKeys);
    }
  });
  return decorator;
});
