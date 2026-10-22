import 'dart:convert';

import 'conflict_record_store.dart';

/// Whose representation the resolver picked as authoritative for a given
/// resolution (CONFLICT-01, D-02..D-04).
enum ResolutionWinner { server, local, both }

/// Verdict produced by [ConflictResolver] for physical counters (spool
/// weight, meter readings): the only conflicts still merged on the client,
/// because the merge is additive and needs no user decision. Every other
/// entity is version-checked by the server (`If-Match`) and conflicts are
/// resolved by the user (see `ConflictResolutionService`).
///
/// `retryNextCycle` is NOT a conflict: the engine leaves the row pending.
sealed class ConflictResolution {
  const ConflictResolution();

  /// Wire-level conflict kind used in the trace. `retryNextCycle` returns
  /// null because no trace is written.
  ConflictKind? get kind;

  /// Authoritative side of the resolution. Null for the retry verdict (no
  /// side picked).
  ResolutionWinner? get winner;

  /// The snapshot bytes the engine should write into the local cache
  /// after the dispatch. Null for the retry verdict.
  String? get resolvedSnapshotJson;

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
}
