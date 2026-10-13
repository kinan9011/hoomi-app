// Read-only audit view data (Wave 7) — owner-only (the suggestion audit
// 403s for members, WR52). There is no audit endpoint for perception;
// batches (`ListBatches`) are its closest equivalent history and are shown
// alongside the suggestion audit log (newest first, WR49) on one screen.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/controllers/active_group_notifier.dart';
import '../models/wardrobe_ai_models.dart';
import 'wardrobe_ai_repository.dart';

class WardrobeAiAuditData {
  const WardrobeAiAuditData({required this.audit, required this.batches});

  final List<WardrobeSuggestionAuditEntry> audit;
  final List<WardrobePerceptionBatch> batches;
}

final wardrobeAiAuditProvider = FutureProvider.autoDispose<WardrobeAiAuditData>(
  (ref) async {
    ref.watch(activeGroupIdProvider);
    final repository = ref.watch(wardrobeAiRepositoryProvider);
    final (audit, batches) = await (
      repository.fetchSuggestionAudit(),
      repository.fetchPerceptionBatches(),
    ).wait;
    return WardrobeAiAuditData(audit: audit, batches: batches);
  },
);
