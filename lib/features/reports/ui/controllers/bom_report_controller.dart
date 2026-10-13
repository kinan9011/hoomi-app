import 'dart:typed_data';
import 'dart:ui' show Rect;

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/logging/logs.dart';
import '../../../settings/controllers/active_group_notifier.dart';
import '../../data/cached_reports_repository.dart';
import '../../data/report_file_sharer.dart';
import '../../data/reports_repository.dart';

// Sentinel used so copyWith(error: null) actually clears the error field.
const Object _sentinel = Object();

class BomReportState {
  const BomReportState({
    this.isLoading = false,
    this.error,
    this.cachedCopySavedAt,
  });

  final bool isLoading;
  final Object? error;

  /// Set when the network failed and the last saved CSV was shared instead.
  final DateTime? cachedCopySavedAt;

  BomReportState copyWith({
    bool? isLoading,
    Object? error = _sentinel,
    Object? cachedCopySavedAt = _sentinel,
  }) {
    return BomReportState(
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _sentinel) ? this.error : error,
      cachedCopySavedAt: identical(cachedCopySavedAt, _sentinel)
          ? this.cachedCopySavedAt
          : cachedCopySavedAt as DateTime?,
    );
  }
}

final bomReportControllerProvider =
    StateNotifierProvider<BomReportController, BomReportState>((ref) {
      // A group switch rebuilds the controller and cancels the old download.
      ref.watch(activeGroupIdProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return BomReportController(
        repository: ref.read(reportsRepositoryProvider),
        cancelToken: cancelToken,
        share: ref.read(reportFileSharerProvider),
      );
    });

class BomReportController extends StateNotifier<BomReportState> {
  BomReportController({
    required ReportsRepository repository,
    required CancelToken cancelToken,
    ReportFileSharer share = shareReportFile,
    DateTime Function() clock = DateTime.now,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _share = share,
       _clock = clock,
       super(const BomReportState());

  final ReportsRepository _repository;
  final CancelToken _cancelToken;
  final ReportFileSharer _share;
  final DateTime Function() _clock;

  Future<void> download({Rect? shareOrigin}) async {
    if (state.isLoading) return;
    state = const BomReportState(isLoading: true);
    DateTime? cachedAt;
    try {
      Uint8List bytes;
      try {
        bytes = await _repository.getBomCsv(cancelToken: _cancelToken);
      } on CachedReportFallback catch (fallback) {
        bytes = fallback.bytes;
        cachedAt = fallback.savedAt;
      }
      if (!mounted) return;
      await _share(
        bytes,
        reportFileName('bill-of-materials', 'csv', _clock()),
        mimeType: 'text/csv',
        origin: shareOrigin,
      );
      if (!mounted) return;
      state = BomReportState(cachedCopySavedAt: cachedAt);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel || !mounted) return;
      printError(e, null, '[BomReportController] download failed');
      state = BomReportState(error: e);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[BomReportController] download failed');
      state = BomReportState(error: error);
    }
  }
}
