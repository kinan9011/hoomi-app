import 'dart:math';

/// Compute a capped exponential-backoff delay (in seconds) with bounded
/// jitter, for the [attempt]-th retry.
///
/// `attempt` is 0-indexed: `0` is the first retry after the initial
/// failure. The base delay grows exponentially (`initialDelaySeconds *
/// 2^attempt`) and is capped at `maxDelaySeconds` before jitter is applied;
/// after adding jitter, the result is re-capped so the return value is
/// *always* `<= maxDelaySeconds` for any attempt count or jitter draw.
///
/// This is the single shared formula used by both
/// `WebSocketService._scheduleReconnect` and `SyncEngine`'s transient-failure
/// retry scheduler (plan 160-03) — per D-03 (CONTEXT.md: "Backoff MUST be
/// shared between WS and sync — no duplicate formula"). Do not re-implement
/// this formula elsewhere; import and call this function instead.
///
/// [random] is injectable for deterministic tests; defaults to
/// `Random.secure()` in production, matching the project's existing
/// injectable-`Random` pattern (see `OutboxController`).
int computeBackoff(
  int attempt, {
  int initialDelaySeconds = 1,
  int maxDelaySeconds = 30,
  Random? random,
}) {
  final base = min(
    initialDelaySeconds * pow(2, attempt).toInt(),
    maxDelaySeconds,
  );
  final jitterCeiling = (base * 0.2).ceil();
  final rand = random ?? Random.secure();
  final jitter = rand.nextInt(max(1, jitterCeiling + 1));
  return min(base + jitter, maxDelaySeconds);
}
