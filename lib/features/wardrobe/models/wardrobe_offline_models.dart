// Wardrobe outbox-acknowledgement wire models — see `docs/wardrobe/CONTRACT.md`
// and `test/features/wardrobe/fixtures/contracts/outbox.md` for the frozen
// contract. `POST /outbox/ack` is record-keeping only: it does not replay a
// mutation. The client replays the original mutation itself, then calls this
// to log the replay.
//
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'wardrobe_offline_models.freezed.dart';
part 'wardrobe_offline_models.g.dart';

/// `POST /outbox/ack` request. `payloadHash`/`responseBodyHash` are
/// client-computed (sha256 hex of the exact bytes sent/received) — the
/// server never recomputes or verifies them, it only compares
/// `payloadHash` against whatever was stored under the same
/// `idempotencyKey` (outbox.md).
@freezed
abstract class WardrobeOutboxAckRequest with _$WardrobeOutboxAckRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeOutboxAckRequest({
    required String idempotencyKey,
    required String operation,
    required String payloadHash,
    required int responseStatus,
    required String responseBodyHash,
    required String source,
  }) = _WardrobeOutboxAckRequest;

  factory WardrobeOutboxAckRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeOutboxAckRequestFromJson(json);
}

/// `POST /outbox/ack` response. `replay: true` means this idempotency key
/// was already acked with the *same* payload hash — the values returned
/// are the ones originally stored, not the ones just sent. A different
/// payload hash under the same key is a 409, not this shape — see
/// [WardrobeOutboxIdempotencyConflictException].
@freezed
abstract class WardrobeOutboxAckResult with _$WardrobeOutboxAckResult {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeOutboxAckResult({
    required bool replay,
    required int responseStatus,
    required String responseBodyHash,
  }) = _WardrobeOutboxAckResult;

  factory WardrobeOutboxAckResult.fromJson(Map<String, dynamic> json) =>
      _$WardrobeOutboxAckResultFromJson(json);
}
