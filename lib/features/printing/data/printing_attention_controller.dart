import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/controllers/active_group_notifier.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';

/// Everything the user has to look at after auto-tracked prints: usage that
/// no spool could be charged for, and charged prints flagged for review.
class PrintingAttention {
  const PrintingAttention({
    this.pending = const <PendingUsage>[],
    this.review = const <PrintJobOut>[],
  });

  final List<PendingUsage> pending;
  final List<PrintJobOut> review;

  int get count => pending.length + review.length;
  bool get isEmpty => count == 0;
}

/// Loads both lists in parallel. Watches the active group so a group switch
/// never shows the previous group's queue. Refresh with `ref.invalidate`.
final printingAttentionProvider = FutureProvider.autoDispose<PrintingAttention>(
  (ref) async {
    ref.watch(activeGroupIdProvider);
    final repo = ref.read(printingRepositoryProvider);
    final cancelToken = CancelToken();
    ref.onDispose(cancelToken.cancel);
    final results = await Future.wait<Object>([
      repo.fetchPendingUsages(cancelToken: cancelToken),
      repo.fetchJobsNeedingReview(cancelToken: cancelToken),
    ]);
    return PrintingAttention(
      pending: results[0] as List<PendingUsage>,
      review: results[1] as List<PrintJobOut>,
    );
  },
);
