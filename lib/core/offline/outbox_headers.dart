import 'dart:async';

import 'package:dio/dio.dart';

import 'outbox_controller.dart';

/// Header carrying an outbox row's stable idempotency key, so a replay of a
/// write that already landed server-side returns the stored response instead
/// of applying it twice.
const idempotencyKeyHeader = 'Idempotency-Key';

/// Header carrying the entity `version` the write was based on. The backend
/// rejects the write with `409 version_conflict` when it is stale.
const ifMatchHeader = 'If-Match';

/// Entity types whose request body is recomputed from live server values on
/// every replay (additive counter merges, deduplicated by the engine's own
/// key set). The backend answers a reused key with a different body with
/// `422 idempotency_key_reuse`, so these never send the key.
const _bodyRecomputedTypes = {'spool_use', 'spool_measure', 'meter_reading'};

/// Request headers for the outbox write [record]: the
/// `Idempotency-Key` (except for [_bodyRecomputedTypes]); plus `If-Match: "<n>"` for an update/delete that has a
/// baseline version.
Map<String, String> outboxHeaders(OutboxRecord record) => {
  if (record.idempotencyKey.isNotEmpty &&
      !_bodyRecomputedTypes.contains(record.entityType))
    idempotencyKeyHeader: record.idempotencyKey,
  if (record.baselineVersion != null && record.operation.mutatesExisting)
    ifMatchHeader: '"${record.baselineVersion}"',
};

/// One outbox write in flight. The first mutating request issued under
/// [runWithOutboxHeaders] takes the headers; a repository call that makes
/// further writes must not reuse the same idempotency key for them.
class OutboxRequestContext {
  OutboxRequestContext(this.headers);

  final Map<String, String> headers;
  bool _consumed = false;

  Map<String, String>? takeFor(String method) {
    const mutating = {'POST', 'PUT', 'PATCH', 'DELETE'};
    if (_consumed || !mutating.contains(method.toUpperCase())) return null;
    _consumed = true;
    return headers;
  }
}

const _zoneKey = #hoomiOutboxRequestContext;

/// Runs [call] so that the write it sends carries [outboxHeaders] for
/// [record]. This is how every repository method, however it builds its
/// request, gets `Idempotency-Key` / `If-Match` without a new parameter.
Future<T> runWithOutboxHeaders<T>(
  OutboxRecord record,
  Future<T> Function() call,
) => runZoned(
  call,
  zoneValues: {_zoneKey: OutboxRequestContext(outboxHeaders(record))},
);

/// Dio interceptor adding the headers of the surrounding
/// [runWithOutboxHeaders] to its first write. Requests outside such a scope
/// (every online, non-outbox call) are untouched.
class OutboxHeadersInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final context = Zone.current[_zoneKey];
    if (context is OutboxRequestContext) {
      final headers = context.takeFor(options.method);
      if (headers != null) options.headers.addAll(headers);
    }
    handler.next(options);
  }
}
