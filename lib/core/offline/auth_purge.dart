import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/offline_database_provider.dart';

/// F-022 audit: per-user data that must be purged from local storage on
/// logout so the next user of a shared device cannot read it.
///
/// We deliberately do NOT purge `syncCursors` — server cursors are per-user
/// too, but Drift's cursor row is keyed by group, not user, and is cheap to
/// refetch on next login.

/// Wipe every per-user Drift row. Cheap (small datasets, indexed by group_id)
/// and bounded — runs synchronously inside the awaited [_clearSession] call.
Future<void> purgeUserDataOnLogout(AppDatabase db) async {
  // Delete in FK-safe order: outbox/conflicts/attachments first, then cached
  // entities (the largest set).
  await db.delete(db.outboxEntries).go();
  await db.delete(db.conflictRecords).go();
  await db.delete(db.attachmentUploadEntries).go();
  await db.delete(db.cachedEntities).go();
}

/// Provider exposing the AppDatabase handle to the auth layer. The auth
/// controller can read this to invoke [purgeUserDataOnLogout] without
/// reaching into core/offline/ directly.
final authPurgeProvider = Provider<Future<void> Function()>((ref) {
  final db = ref.read(appDatabaseProvider);
  return () => purgeUserDataOnLogout(db);
});
