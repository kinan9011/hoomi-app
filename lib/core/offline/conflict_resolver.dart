import 'dart:convert';

import 'conflict_record_store.dart';

/// Whose representation the resolver picked as authoritative for a given
/// resolution (CONFLICT-01, D-02..D-04).
enum ResolutionWinner { server, local, both }

/// Verdict produced by [ConflictResolver]. A sealed class so the engine's
/// switch on the verdict stays exhaustive — adding a new conflict
/// category is a compile-time change in every caller.
///
/// `convergedSync` and `retryNextCycle` are NOT conflicts: the engine
/// marks the outbox row synced without writing a trace.
sealed class ConflictResolution {
  const ConflictResolution();

  /// Wire-level conflict kind used in the trace. `convergedSync` and
  /// `retryNextCycle` return null because no trace is written.
  ConflictKind? get kind;

  /// Authoritative side of the resolution. Null for converged/retry
  /// verdicts (no side picked).
  ResolutionWinner? get winner;

  /// The snapshot bytes the engine should write into the local cache
  /// after the dispatch. Null for converged/retry verdicts.
  String? get resolvedSnapshotJson;

  /// `true` when the local mutation should be replayed against the live
  /// server (LWW with local-newer). Every other verdict keeps the
  /// server's response authoritative and does NOT replay the mutation.
  bool get replayLocal => false;

  /// `true` when the engine should soft-delete the local cache row
  /// (delete-vs-edit wins). The engine ignores this for converged/retry.
  bool get applyDelete => false;

  /// Factory: ordinary sync, no conflict.
  const factory ConflictResolution.convergedSync() = ConvergedSync;

  /// The server is unchanged since the queued mutation's baseline (D-05):
  /// no conflict, so the engine replays the local mutation and writes no
  /// trace.
  const factory ConflictResolution.ordinarySync() = OrdinarySync;

  /// LWW with the server newer. The server's snapshot is authoritative;
  /// the engine overwrites the local cache with it.
  const factory ConflictResolution.lwwServerNewer({
    required String serverSnapshotJson,
    required String localSnapshotJson,
  }) = LwwServerNewer;

  /// LWW with the local mutation newer. The engine replays the local
  /// mutation against the live server; the local cache takes the
  /// authoritative server response.
  const factory ConflictResolution.lwwLocalNewer({
    required String localSnapshotJson,
    required String serverSnapshotJson,
  }) = LwwLocalNewer;

  /// Server is 404 (or otherwise missing) while a local edit is queued.
  /// Delete wins (D-07); the local edit payload is preserved in the
  /// trace for the user to review.
  const factory ConflictResolution.serverDeletedLocalEdited({
    required String localSnapshotJson,
  }) = ServerDeletedLocalEdited;

  /// Pending local delete against a server that has newer content.
  /// Delete wins (D-06, D-08); the server snapshot is preserved in the
  /// trace so the user can see what was overridden.
  const factory ConflictResolution.localDeletedServerEdited({
    required String serverSnapshotJson,
  }) = LocalDeletedServerEdited;

  /// Additive merge of two deltas against the same physical counter
  /// (spool `/use`, spool `/measure`, meter reading). `localDelta =
  /// localValue - baselineValue`; `mergedValue = currentServerValue +
  /// localDelta`. `baselineValue` is required — null baselines return
  /// `retryNextCycle()` per D-12.
  const factory ConflictResolution.additiveMerge({
    required double mergedValue,
    required double localValue,
    required double serverValue,
    required double localDelta,
    required double baselineValue,
    String? idempotencyKey,
  }) = AdditiveMerge;

  /// Transient fetch failure during the pre-dispatch server snapshot
  /// lookup. The engine leaves the outbox row pending and re-tries on
  /// the next cycle (D-09, T-161-04).
  const factory ConflictResolution.retryNextCycle() = RetryNextCycle;
}

class ConvergedSync extends ConflictResolution {
  const ConvergedSync();
  @override
  ConflictKind? get kind => null;
  @override
  ResolutionWinner? get winner => null;
  @override
  String? get resolvedSnapshotJson => null;
}

class OrdinarySync extends ConflictResolution {
  const OrdinarySync();
  @override
  ConflictKind? get kind => null;
  @override
  ResolutionWinner get winner => ResolutionWinner.local;
  @override
  String? get resolvedSnapshotJson => null;
  @override
  bool get replayLocal => true;
}

class LwwServerNewer extends ConflictResolution {
  const LwwServerNewer({
    required this.serverSnapshotJson,
    required this.localSnapshotJson,
  });
  final String serverSnapshotJson;
  final String localSnapshotJson;
  @override
  ConflictKind get kind => ConflictKind.lwwServerNewer;
  @override
  ResolutionWinner get winner => ResolutionWinner.server;
  @override
  String get resolvedSnapshotJson => serverSnapshotJson;
}

class LwwLocalNewer extends ConflictResolution {
  const LwwLocalNewer({
    required this.localSnapshotJson,
    required this.serverSnapshotJson,
  });
  final String localSnapshotJson;
  final String serverSnapshotJson;
  @override
  ConflictKind get kind => ConflictKind.lwwLocalNewer;
  @override
  ResolutionWinner get winner => ResolutionWinner.local;
  @override
  String get resolvedSnapshotJson => serverSnapshotJson;
  @override
  bool get replayLocal => true;
}

class ServerDeletedLocalEdited extends ConflictResolution {
  const ServerDeletedLocalEdited({required this.localSnapshotJson});
  final String localSnapshotJson;
  @override
  ConflictKind get kind => ConflictKind.serverDeletedLocalEdited;
  @override
  ResolutionWinner get winner => ResolutionWinner.server;
  @override
  String? get resolvedSnapshotJson => null;
  @override
  bool get applyDelete => true;
}

class LocalDeletedServerEdited extends ConflictResolution {
  const LocalDeletedServerEdited({required this.serverSnapshotJson});
  final String serverSnapshotJson;
  @override
  ConflictKind get kind => ConflictKind.localDeletedServerEdited;
  @override
  ResolutionWinner get winner => ResolutionWinner.local;
  @override
  String? get resolvedSnapshotJson => null;
  @override
  bool get applyDelete => true;
}

class AdditiveMerge extends ConflictResolution {
  const AdditiveMerge({
    required this.mergedValue,
    required this.localValue,
    required this.serverValue,
    required this.localDelta,
    required this.baselineValue,
    this.idempotencyKey,
  });
  final double mergedValue;
  final double localValue;
  final double serverValue;
  final double localDelta;
  final double baselineValue;
  final String? idempotencyKey;
  @override
  ConflictKind get kind => ConflictKind.additiveMerge;
  @override
  ResolutionWinner get winner => ResolutionWinner.both;
  @override
  String get resolvedSnapshotJson => jsonEncode({
    'mergedValue': mergedValue,
    'localValue': localValue,
    'serverValue': serverValue,
    'localDelta': localDelta,
    'baselineValue': baselineValue,
    if (idempotencyKey != null) 'idempotencyKey': idempotencyKey,
  });
}

class RetryNextCycle extends ConflictResolution {
  const RetryNextCycle();
  @override
  ConflictKind? get kind => null;
  @override
  ResolutionWinner? get winner => null;
  @override
  String? get resolvedSnapshotJson => null;
}

/// Pure decision function for every conflict the engine may surface. No
/// I/O, no Drift, no feature imports — every input is passed in. Tests
/// in `conflict_resolver_test.dart` cover D-01..D-12 exhaustively.
class ConflictResolver {
  ConflictResolver();

  /// Decide the conflict kind for a queued item **update** whose
  /// baseline `updatedAt` was captured at enqueue time (D-01).
  ConflictResolution resolveItemUpdate({
    required DateTime? baselineUpdatedAt,
    required DateTime localMutationAt,
    required DateTime? serverUpdatedAt,
    required String? serverSnapshotJson,
    required String localSnapshotJson,
    bool fetchFailed = false,
  }) {
    if (fetchFailed) return const ConflictResolution.retryNextCycle();
    if (serverSnapshotJson == null) {
      return ConflictResolution.serverDeletedLocalEdited(
        localSnapshotJson: localSnapshotJson,
      );
    }
    if (serverUpdatedAt == null || baselineUpdatedAt == null) {
      // D-04 deterministic fallback: missing/unparseable timestamps with
      // differing content resolve to server.
      if (_payloadsEqual(serverSnapshotJson, localSnapshotJson)) {
        return const ConflictResolution.convergedSync();
      }
      return ConflictResolution.lwwServerNewer(
        serverSnapshotJson: serverSnapshotJson,
        localSnapshotJson: localSnapshotJson,
      );
    }
    if (_payloadsEqual(serverSnapshotJson, localSnapshotJson)) {
      return const ConflictResolution.convergedSync();
    }
    if (_timestampsEqual(serverUpdatedAt, baselineUpdatedAt)) {
      // D-05: nobody touched the server row since the user's baseline, so
      // this is an ordinary replay, not a conflict.
      return const ConflictResolution.ordinarySync();
    }
    // The server drifted past the baseline: server wins. Deliberately not
    // compared against the (device-clock) local mutation time (T-161-03).
    if (serverUpdatedAt.isAfter(baselineUpdatedAt)) {
      return ConflictResolution.lwwServerNewer(
        serverSnapshotJson: serverSnapshotJson,
        localSnapshotJson: localSnapshotJson,
      );
    }
    return ConflictResolution.lwwLocalNewer(
      localSnapshotJson: localSnapshotJson,
      serverSnapshotJson: serverSnapshotJson,
    );
  }

  /// Decide the conflict kind for a queued item **delete**.
  ConflictResolution resolveItemDelete({
    required DateTime? baselineUpdatedAt,
    required String? serverSnapshotJson,
    required String localSnapshotJson,
    DateTime? serverUpdatedAt,
    bool fetchFailed = false,
  }) {
    if (fetchFailed) return const ConflictResolution.retryNextCycle();
    if (serverSnapshotJson == null) {
      // Both sides deleted (D-09) — convergence, not a conflict.
      return const ConflictResolution.convergedSync();
    }
    if (baselineUpdatedAt != null &&
        _timestampsEqual(serverUpdatedAt, baselineUpdatedAt)) {
      // D-05: server unchanged since the baseline — plain delete, no trace.
      return const ConflictResolution.ordinarySync();
    }
    // Server has content; local delete still wins (D-06, D-08) but the
    // trace surfaces the server snapshot that was overridden.
    return ConflictResolution.localDeletedServerEdited(
      serverSnapshotJson: serverSnapshotJson,
    );
  }

  /// Decide the additive-merge verdict for spool `/use`, spool `/measure`,
  /// and utility meter reading creates. `baselineValue == null` returns
  /// retry — never fabricates a baseline (D-12).
  ConflictResolution resolvePhysicalCounter({
    required double currentServerValue,
    required double localValue,
    required double? baselineValue,
    String? idempotencyKey,
  }) {
    if (baselineValue == null) {
      return const ConflictResolution.retryNextCycle();
    }
    final localDelta = localValue - baselineValue;
    final mergedValue = currentServerValue + localDelta;
    return ConflictResolution.additiveMerge(
      mergedValue: mergedValue,
      localValue: localValue,
      serverValue: currentServerValue,
      localDelta: localDelta,
      baselineValue: baselineValue,
      idempotencyKey: idempotencyKey,
    );
  }

  /// True when both timestamps are null or both have the same epoch
  /// milliseconds.
  bool _timestampsEqual(DateTime? a, DateTime? b) {
    if (a == null && b == null) return true;
    if (a == null || b == null) return false;
    return a.millisecondsSinceEpoch == b.millisecondsSinceEpoch;
  }

  /// JSON-deep equality. Two payloads are equal when they parse to the
  /// same `Map<String, dynamic>` shape (order-insensitive, type-loose).
  bool _payloadsEqual(String a, String b) {
    if (a == b) return true;
    try {
      final decodedA = jsonDecode(a);
      final decodedB = jsonDecode(b);
      return _deepMapEqual(decodedA, decodedB);
    } catch (_) {
      return false;
    }
  }

  bool _deepMapEqual(Object? a, Object? b) {
    if (identical(a, b)) return true;
    if (a is num && b is num) return a == b;
    if (a is Map && b is Map) {
      if (a.length != b.length) return false;
      for (final key in a.keys) {
        if (!b.containsKey(key)) return false;
        if (!_deepMapEqual(a[key], b[key])) return false;
      }
      return true;
    }
    if (a is List && b is List) {
      if (a.length != b.length) return false;
      for (var i = 0; i < a.length; i++) {
        if (!_deepMapEqual(a[i], b[i])) return false;
      }
      return true;
    }
    return a == b;
  }
}
