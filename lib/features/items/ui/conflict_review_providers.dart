import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/offline/conflict_record_store.dart';
import '../../../core/offline/conflict_record_store_provider.dart';
import '../../../core/offline/outbox_controller_provider.dart';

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
        if (decoded is Map && decoded['name'] is String) {
          final name = (decoded['name'] as String).trim();
          if (name.isNotEmpty) return name;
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
