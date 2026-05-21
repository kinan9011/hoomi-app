import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/printing_models.dart';
import 'printing_repository.dart';

/// Fetches printing stats from the Printing API.
/// autoDispose prevents stale data when the dashboard is not visible.
final printingStatsProvider = FutureProvider.autoDispose<PrintingStats>((ref) {
  return ref.watch(printingRepositoryProvider).fetchStats();
});
