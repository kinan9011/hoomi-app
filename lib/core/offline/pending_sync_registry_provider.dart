import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../logging/logs.dart';
import 'offline_database_provider.dart';
import 'outbox_controller_provider.dart';
import 'pending_sync_registry.dart';

/// Production instance of [PendingSyncRegistry].
///
/// Hydrated from the outbox on first read so the QR / print blocking
/// layer has immediate visibility into queued mutations from a previous
/// app session, then kept in step with every outbox change.
final pendingSyncRegistryProvider = Provider<PendingSyncRegistry>((ref) {
  final registry = PendingSyncRegistry();
  ref.onDispose(registry.dispose);
  var hydrated = false;

  Future<void> sync() async {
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
      // First pass only adds (ids marked by repos before hydration
      // finished stay); later passes mirror the outbox exactly so a
      // synced / failed / discarded row stops blocking QR / print.
      if (hydrated) {
        registry.replaceAll(ids);
      } else {
        hydrated = true;
        if (ids.isNotEmpty) registry.hydrate(ids);
      }
    } catch (e) {
      printLog('[PendingSyncRegistry] sync failed: $e');
    }
  }

  final outbox = ref.watch(outboxControllerProvider);
  void onOutboxChange() => unawaited(sync());
  outbox.addListener(onOutboxChange);
  ref.onDispose(() => outbox.removeListener(onOutboxChange));

  Future.microtask(sync);
  return registry;
});
