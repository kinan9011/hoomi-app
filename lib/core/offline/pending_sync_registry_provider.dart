import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logging/logs.dart';
import 'offline_database_provider.dart';
import 'pending_sync_registry.dart';

/// Production instance of [PendingSyncRegistry].
///
/// Hydrated from the outbox on first read so the QR / print blocking
/// layer has immediate visibility into queued mutations from a previous
/// app session.
final pendingSyncRegistryProvider = Provider<PendingSyncRegistry>((ref) {
  final registry = PendingSyncRegistry();
  ref.onDispose(registry.dispose);
  Future.microtask(() async {
    try {
      final db = ref.read(appDatabaseProvider);
      final query = db.select(db.outboxEntries)
        ..where((t) => t.status.equals('pending'));
      final rows = await query.get();
      final ids = <String>{};
      for (final row in rows) {
        try {
          final payload = jsonDecode(row.payloadJson) as Map<String, dynamic>;
          final id = payload['id'] as String?;
          if (id != null) ids.add(id);
        } catch (_) {
          // ponytail: malformed payload — skip rather than crash the
          // hydrator or block app startup.
        }
      }
      if (ids.isNotEmpty) registry.hydrate(ids);
    } catch (e) {
      printLog('[PendingSyncRegistry] hydrate failed: $e');
    }
  });
  return registry;
});
