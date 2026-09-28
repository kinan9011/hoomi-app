// Read-only audit view data (Wave 7) — any member can read (ai.md). There
// is no audit endpoint for perception; batches (`ListBatches`) are its
// closest equivalent history and are shown alongside the suggestion audit
// log on the same screen.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/wardrobe_ai_models.dart';
import 'wardrobe_ai_repository.dart';

class WardrobeAiAuditData {
  const WardrobeAiAuditData({required this.audit, required this.batches});

  final List<WardrobeSuggestionAuditEntry> audit;
  final List<WardrobePerceptionBatch> batches;
}

final wardrobeAiAuditProvider =
    FutureProvider.autoDispose<WardrobeAiAuditData>((ref) async {
      final repository = ref.watch(wardrobeAiRepositoryProvider);
      final audit = await repository.fetchSuggestionAudit();
      final batches = await repository.fetchPerceptionBatches();
      return WardrobeAiAuditData(audit: audit, batches: batches);
    });
