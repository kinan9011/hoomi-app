import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'conflict_record_store.dart';
import 'conflict_record_store_provider.dart';
import 'conflict_entity_specs.dart';
import 'conflict_resolution_service.dart';
import 'offline_database_provider.dart';
import 'outbox_controller_provider.dart';
import 'sync_engine_provider.dart';

/// Immutable UI projection of a `ConflictRecord`. DateTimes are surfaced
/// as-is (UTC) so the review sheet can format the resolution timestamp
/// with the project-wide `apiDateTime` helper.
@immutable
class ConflictRecordSummary {
  const ConflictRecordSummary({
    required this.id,
    required this.kind,
    required this.entityType,
    required this.entityId,
    required this.winner,
    required this.localSnapshotJson,
    required this.serverSnapshotJson,
    required this.resolvedSnapshotJson,
    required this.resolvedAt,
    required this.outboxIdempotencyKey,
    this.isPending = false,
  });

  final String id;
  final ConflictKind kind;
  final String entityType;
  final String entityId;
  final String winner;
  final String? localSnapshotJson;
  final String? serverSnapshotJson;
  final String? resolvedSnapshotJson;
  final DateTime resolvedAt;
  final String? outboxIdempotencyKey;

  /// True while the user still has to resolve this conflict.
  final bool isPending;

  /// Best-effort display name from the newest snapshot that has one
  /// (snapshots are the entity JSON). Null when none carries a name.
  String? get entityName {
    for (final raw in [
      resolvedSnapshotJson,
      serverSnapshotJson,
      localSnapshotJson,
    ]) {
      if (raw == null || raw.isEmpty) continue;
      try {
        final decoded = jsonDecode(raw);
        // A queued write nests its fields under `request`.
        final request = decoded is Map ? decoded['request'] : null;
        for (final source in [decoded, request]) {
          if (source is Map && source['name'] is String) {
            final name = (source['name'] as String).trim();
            if (name.isNotEmpty) return name;
          }
        }
      } on FormatException {
        continue;
      }
    }
    return null;
  }

  factory ConflictRecordSummary.fromConflictRecord(ConflictRecordData r) {
    return ConflictRecordSummary(
      id: r.id,
      kind: r.kind,
      entityType: r.entityType,
      entityId: r.entityId,
      winner: r.winner,
      localSnapshotJson: r.localSnapshotJson,
      serverSnapshotJson: r.serverSnapshotJson,
      resolvedSnapshotJson: r.resolvedSnapshotJson,
      resolvedAt: r.resolvedAt,
      outboxIdempotencyKey: r.outboxIdempotencyKey,
      isPending: r.isPending,
    );
  }
}

/// Live count of unreviewed conflict records for the active group. UI
/// surfaces it as a banner count and a per-item badge count. Returns 0
/// when no group is active so the consumer can render `SizedBox.shrink()`
/// without a loading flash.
final unreviewedConflictCountProvider = FutureProvider.autoDispose<int>((
  ref,
) async {
  final groupId = ref.watch(outboxActiveGroupIdProvider);
  if (groupId == null) return 0;
  final store = ref.watch(conflictRecordStoreProvider);
  final rows = await store.unreviewedForGroup(groupId: groupId);
  return rows.length;
});

/// Full list of unreviewed conflict records for the active group, in
/// resolution-time order. The review sheet reads from this provider.
final unreviewedConflictsForGroupProvider =
    FutureProvider.autoDispose<List<ConflictRecordSummary>>((ref) async {
      final groupId = ref.watch(outboxActiveGroupIdProvider);
      if (groupId == null) return const <ConflictRecordSummary>[];
      final store = ref.watch(conflictRecordStoreProvider);
      final rows = await store.unreviewedForGroup(groupId: groupId);
      return rows
          .map(ConflictRecordSummary.fromConflictRecord)
          .toList(growable: false);
    });

/// Conflicts that wait for the user's decision (a parked outbox write the
/// server rejected as stale, or whose entity it deleted), oldest first.
/// Rebuilds whenever the outbox changes, so a conflict parked by the sync
/// engine shows up without a manual refresh.
final pendingConflictsProvider =
    FutureProvider.autoDispose<List<ConflictRecordSummary>>((ref) async {
      final groupId = ref.watch(outboxActiveGroupIdProvider);
      final outbox = ref.watch(outboxControllerProvider);
      void onOutboxChanged() => ref.invalidateSelf();
      outbox.addListener(onOutboxChanged);
      ref.onDispose(() => outbox.removeListener(onOutboxChanged));
      if (groupId == null) return const <ConflictRecordSummary>[];
      final store = ref.watch(conflictRecordStoreProvider);
      final rows = await store.pendingForGroup(groupId: groupId);
      return rows
          .map(ConflictRecordSummary.fromConflictRecord)
          .toList(growable: false);
    });

/// How many conflicts wait for the user (drives the global banner).
final pendingConflictCountProvider = Provider.autoDispose<int>(
  (ref) => ref.watch(pendingConflictsProvider).valueOrNull?.length ?? 0,
);

/// Applies the user's resolution of a pending conflict; flushes the outbox
/// afterwards so the resolved write goes out right away.
final conflictResolutionServiceProvider = Provider<ConflictResolutionService>((
  ref,
) {
  return ConflictResolutionService(
    db: ref.watch(appDatabaseProvider),
    outbox: ref.watch(outboxControllerProvider),
    store: ref.watch(conflictRecordStoreProvider),
    flush: () => ref.read(syncEngineProvider).flushOutbox(),
  );
});

/// Per-entity unreviewed count used by the item-detail badge.
final unreviewedConflictCountForEntityProvider = FutureProvider.autoDispose
    .family<int, ({String entityType, String entityId})>((ref, args) async {
      final groupId = ref.watch(outboxActiveGroupIdProvider);
      if (groupId == null) return 0;
      final store = ref.watch(conflictRecordStoreProvider);
      final rows = await store.unreviewedForEntity(
        groupId: groupId,
        entityType: args.entityType,
        entityId: args.entityId,
      );
      return rows.length;
    });

/// Mark [id] as reviewed in the store, then invalidate every provider
/// that depends on the store so the banner, sheet, and badge update in
/// the same frame. The [WidgetRef] is the one carried by the review
/// sheet's `ConsumerWidget` build; `ref.read` and `ref.invalidate` work
/// directly from a `WidgetRef` in Riverpod 2.6.x.
Future<void> markConflictReviewed(WidgetRef ref, String id) async {
  final store = ref.read(conflictRecordStoreProvider);
  await store.markReviewed(id: id, reviewedAt: DateTime.now());
  ref.invalidate(unreviewedConflictCountProvider);
  ref.invalidate(unreviewedConflictsForGroupProvider);
  ref.invalidate(pendingConflictsProvider);
  // The item-detail badge reads this family; without it the badge stayed up
  // after the conflict was reviewed.
  ref.invalidate(unreviewedConflictCountForEntityProvider);
}

/// Marks every id reviewed, then invalidates once.
Future<void> markConflictsReviewed(WidgetRef ref, Iterable<String> ids) async {
  final store = ref.read(conflictRecordStoreProvider);
  final now = DateTime.now();
  for (final id in ids) {
    await store.markReviewed(id: id, reviewedAt: now);
  }
  ref.invalidate(unreviewedConflictCountProvider);
  ref.invalidate(unreviewedConflictsForGroupProvider);
  ref.invalidate(unreviewedConflictCountForEntityProvider);
}

/// Resolves the pending conflict [id] with [choice] and refreshes every
/// provider that shows conflicts (banner, lists, badges).
Future<void> resolveConflict(
  WidgetRef ref,
  String id,
  ConflictChoice choice, {
  Map<String, ConflictPick> picks = const {},
}) async {
  final record = await ref.read(conflictRecordStoreProvider).byId(id);
  if (record == null) return;
  try {
    await ref
        .read(conflictResolutionServiceProvider)
        .resolve(record, choice, picks: picks);
  } finally {
    ref.invalidate(pendingConflictsProvider);
    ref.invalidate(unreviewedConflictCountProvider);
    ref.invalidate(unreviewedConflictsForGroupProvider);
    ref.invalidate(unreviewedConflictCountForEntityProvider);
  }
}
