import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/offline/group_id_hash.dart';
import '../../../core/offline/offline_database_provider.dart';
import '../../settings/controllers/active_group_notifier.dart';
import 'cached_reports_repository.dart';
import 'reports_repository.dart';

/// Cache-aware `ReportsRepository` provider used in production.
///
/// Phase 162 / OFFREAD-06 + ROLLOUT-04. Stores the last generated report PDF /
/// CSV so it can be offered when a later request fails. New reports are only
/// generated online (the screen is wrapped in `OfflineGuard`).
final cachedReportsRepositoryProvider = Provider<ReportsRepository>((ref) {
  return CachedReportsRepository(
    inner: ReportsRepository(ref.watch(dioProvider)),
    db: ref.watch(appDatabaseProvider),
    activeGroupId: () {
      final id = ref.read(activeGroupIdProvider);
      return id == null ? null : groupIdHash(id);
    },
  );
});
