import '../../../core/api/app_exception.dart';

/// Thrown by [CachedWardrobeItemsRepository] in place of the underlying
/// [NetworkException] when a mutation could not reach the server *and* was
/// safely queued to the outbox for later replay.
///
/// Deliberately narrow: only raised for a connection that never reached the
/// server (`DioExceptionType.connectionError`/`connectionTimeout`). A send
/// or receive timeout is ambiguous — the request may have already landed —
/// so those are left as plain [NetworkException] and never queued, since no
/// Wardrobe mutation endpoint is idempotent (see
/// `test/features/wardrobe/fixtures/contracts/outbox.md`): replaying a wear
/// or move that actually succeeded would double it.
///
/// Carries a real [message] (unlike most client-only exceptions) because
/// call sites that already do `error is AppException ? error.message : ...`
/// (e.g. the item form's write-error handler) should surface it verbatim
/// rather than a generic "failed" fallback.
class WardrobeQueuedOfflineException extends AppException {
  const WardrobeQueuedOfflineException()
    : super(
        message:
            'No connection — this change is saved and will sync automatically.',
        code: 'wardrobe_queued_offline',
      );
}
