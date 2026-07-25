import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/network/connectivity_service.dart';
import '../../../core/offline/group_id_hash.dart';
import '../../../core/offline/offline_database_provider.dart';
import '../../settings/controllers/active_group_notifier.dart';
import 'cached_reports_repository.dart';
import 'reports_repository.dart';

/// Cache-aware `ReportsRepository` provider used in production.
///
/// Phase 162 / OFFREAD-06 + ROLLOUT-04. Caches the last-generated report PDF /
/// CSV so users can re-share offline. New reports can only be generated
/// while online (the UI screen is wrapped in `OfflineGuard`).
final cachedReportsRepositoryProvider = Provider<ReportsRepository>((ref) {
  final decorator = CachedReportsRepository(
    inner: ReportsRepository(ref.watch(dioProvider)),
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
      // Reports decorator doesn't expose refreshTrackedKeys (no detail ids).
      // The next user-initiated download will refresh the cache naturally.
      return;
    }
  });
  return decorator;
});
