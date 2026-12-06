import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/printing_models.dart';
import 'printing_repository.dart';
import '../../settings/controllers/active_group_notifier.dart';

/// Fetches printing stats from the Printing API.
/// autoDispose prevents stale data when the dashboard is not visible.
final printingStatsProvider = FutureProvider.autoDispose<PrintingStats>((ref) {
  ref.watch(activeGroupIdProvider.select((id) => id));
  return ref.watch(printingRepositoryProvider).fetchStats();
});
