import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:path/path.dart' as p;

import '../api/items_api_paths.dart';
import '../utils/backoff.dart';
import 'attachment_upload_queue.dart';

/// Byte-aware transport boundary. A chunk/range-capable backend can honor
/// [progress]; the current v1 API cannot, so [DioAttachmentUploadTransport]
/// performs one whole-file multipart request and reports completion only after
/// that request succeeds.
abstract interface class AttachmentUploadTransport {
  Future<void> upload(
    AttachmentUploadRecord record, {
    required AttachmentUploadProgress progress,
    required FutureOr<void> Function(AttachmentUploadProgress progress)
    onProgress,
  });
}

/// Current backend fallback: v1 attachment endpoints accept multipart files,
/// not byte ranges. It deliberately ignores persisted offsets until the full
/// file is accepted, preventing the local UI from pretending a partial upload
/// can resume against an API that does not support it.
class DioAttachmentUploadTransport implements AttachmentUploadTransport {
  const DioAttachmentUploadTransport(this._dio);

  final Dio _dio;

  @override
  Future<void> upload(
    AttachmentUploadRecord record, {
    required AttachmentUploadProgress progress,
    required FutureOr<void> Function(AttachmentUploadProgress progress)
    onProgress,
  }) async {
    if (record.targetEntityType != 'item') {
      throw StateError(
        'Attachment uploads are not supported for ${record.targetEntityType}',
      );
    }
    final fileName = p.basename(record.localFilePath);
    final file = await MultipartFile.fromFile(
      record.localFilePath,
      filename: fileName,
    );
    await _dio.post<void>(
      ItemsApiPaths.itemAttachments(record.targetEntityId),
      data: FormData.fromMap({
        'file': file,
        'name': fileName,
        'type': 'attachment',
        'primary': 'false',
      }),
    );
    await onProgress(AttachmentUploadProgress(uploadedOffset: record.byteSize));
  }
}

class AttachmentUploadWorker {
  AttachmentUploadWorker({
    required AttachmentUploadQueue queue,
    required AttachmentUploadTransport transport,
    this.maxConcurrency = 2,
    DateTime Function()? clock,
    Random? random,
  }) : _queue = queue,
       _transport = transport,
       _clock = clock ?? DateTime.now,
       _random = random;

  final AttachmentUploadQueue _queue;
  final AttachmentUploadTransport _transport;
  final int maxConcurrency;
  final DateTime Function() _clock;
  final Random? _random;
  Future<void>? _drainInFlight;

  Future<void> drain({
    required int groupId,
    FutureOr<void> Function()? onChanged,
  }) {
    if (maxConcurrency < 1) {
      throw ArgumentError.value(maxConcurrency, 'maxConcurrency');
    }
    final existing = _drainInFlight;
    if (existing != null) return existing;
    late Future<void> flight;
    flight = _run(groupId: groupId, onChanged: onChanged).whenComplete(() {
      if (identical(_drainInFlight, flight)) _drainInFlight = null;
    });
    _drainInFlight = flight;
    return flight;
  }

  Future<void> _run({
    required int groupId,
    required FutureOr<void> Function()? onChanged,
  }) async {
    while (true) {
      final pending = await _queue.listPending(groupId: groupId, now: _clock());
      if (pending.isEmpty) return;

      var cursor = 0;
      Future<void> processNext() async {
        while (cursor < pending.length) {
          final record = pending[cursor++];
          await _process(record, onChanged: onChanged);
        }
      }

      await Future.wait(
        List<Future<void>>.generate(
          pending.length < maxConcurrency ? pending.length : maxConcurrency,
          (_) => processNext(),
        ),
      );
    }
  }

  Future<void> _process(
    AttachmentUploadRecord record, {
    required FutureOr<void> Function()? onChanged,
  }) async {
    if (!await File(record.localFilePath).exists()) {
      await _queue.markFailed(
        record.uploadId,
        error: StateError('Local file is missing: ${record.localFilePath}'),
      );
      await _notify(onChanged);
      return;
    }

    try {
      await _queue.markProgress(
        record.uploadId,
        uploadedOffset: record.uploadedOffset,
        completedChunks: record.completedChunks,
      );
      await _notify(onChanged);
      await _transport.upload(
        record,
        progress: record.progress,
        onProgress: (progress) async {
          await _queue.markProgress(
            record.uploadId,
            uploadedOffset: progress.uploadedOffset,
            completedChunks: progress.completedChunks,
          );
          await _notify(onChanged);
        },
      );
      await _queue.markComplete(record.uploadId);
      await _notify(onChanged);
    } catch (error) {
      final retryable = _isTransient(error);
      final retryAfter = retryable
          ? Duration(
              // Clamped: `computeBackoff`'s `pow(2, n).toInt()` overflows
              // past ~62 retries into a 0/negative delay — a hot loop.
              seconds: computeBackoff(
                min(record.retryCount, 10),
                maxDelaySeconds: 30,
                random: _random,
              ),
            )
          : null;
      await _queue.markFailed(
        record.uploadId,
        error: error,
        retryable: retryable,
        retryAfter: retryAfter,
      );
      await _notify(onChanged);
    }
  }

  Future<void> _notify(FutureOr<void> Function()? onChanged) async {
    if (onChanged != null) await onChanged();
  }

  bool _isTransient(Object error) {
    if (error is TimeoutException || error is SocketException) return true;
    if (error is DioException) {
      final status = error.response?.statusCode;
      return status == null || status >= 500;
    }
    return false;
  }
}
