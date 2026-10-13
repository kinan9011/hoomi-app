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

class InsuranceReportState {
  const InsuranceReportState({
    this.isLoading = false,
    this.error,
    this.cachedCopySavedAt,
    this.selectedLocationIds = const [],
    this.selectedTagIds = const [],
    this.insuredOnly = false,
  });

  final bool isLoading;
  final Object? error;

  /// Set when the network failed and the last saved PDF for the same filters
  /// was shared instead.
  final DateTime? cachedCopySavedAt;
  final List<String> selectedLocationIds;
  final List<String> selectedTagIds;
  final bool insuredOnly;

  InsuranceReportState copyWith({
    bool? isLoading,
    Object? error = _sentinel,
    Object? cachedCopySavedAt = _sentinel,
    List<String>? selectedLocationIds,
    List<String>? selectedTagIds,
    bool? insuredOnly,
  }) {
    return InsuranceReportState(
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _sentinel) ? this.error : error,
      cachedCopySavedAt: identical(cachedCopySavedAt, _sentinel)
          ? this.cachedCopySavedAt
          : cachedCopySavedAt as DateTime?,
      selectedLocationIds: selectedLocationIds ?? this.selectedLocationIds,
      selectedTagIds: selectedTagIds ?? this.selectedTagIds,
      insuredOnly: insuredOnly ?? this.insuredOnly,
    );
  }
}

final insuranceReportControllerProvider =
    StateNotifierProvider<InsuranceReportController, InsuranceReportState>((
      ref,
    ) {
      // Location/tag IDs belong to one group: a group switch must reset the
      // filters, so rebuild (and cancel any running request) on change.
      ref.watch(activeGroupIdProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return InsuranceReportController(
        repository: ref.read(reportsRepositoryProvider),
        cancelToken: cancelToken,
        share: ref.read(reportFileSharerProvider),
      );
    });

class InsuranceReportController extends StateNotifier<InsuranceReportState> {
  InsuranceReportController({
    required ReportsRepository repository,
    required CancelToken cancelToken,
    ReportFileSharer share = shareReportFile,
    DateTime Function() clock = DateTime.now,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _share = share,
       _clock = clock,
       super(const InsuranceReportState());

  final ReportsRepository _repository;
  final CancelToken _cancelToken;
  final ReportFileSharer _share;
  final DateTime Function() _clock;

  /// [lang] is the app's language code; the PDF uses it for headings.
  Future<void> generate({Rect? shareOrigin, String? lang}) async {
    if (state.isLoading) return;
    state = state.copyWith(
      isLoading: true,
      error: null,
      cachedCopySavedAt: null,
    );
    DateTime? cachedAt;
    try {
      Uint8List bytes;
      try {
        bytes = await _repository.getInsurancePdf(
          locationIds: state.selectedLocationIds,
          tagIds: state.selectedTagIds,
          insuredOnly: state.insuredOnly,
          lang: lang,
          cancelToken: _cancelToken,
        );
      } on CachedReportFallback catch (fallback) {
        bytes = fallback.bytes;
        cachedAt = fallback.savedAt;
      }
      if (!mounted) return;
      await _share(
        bytes,
        reportFileName('insurance-report', 'pdf', _clock()),
        mimeType: 'application/pdf',
        origin: shareOrigin,
      );
      if (!mounted) return;
      state = state.copyWith(isLoading: false, cachedCopySavedAt: cachedAt);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel || !mounted) return;
      printError(e, null, '[InsuranceReportController] generate failed');
      state = state.copyWith(isLoading: false, error: e);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[InsuranceReportController] generate failed');
      state = state.copyWith(isLoading: false, error: error);
    }
  }

  void toggleLocation(String id) {
    state = state.copyWith(
      selectedLocationIds: _toggle(state.selectedLocationIds, id),
    );
  }

  void toggleTag(String id) {
    state = state.copyWith(selectedTagIds: _toggle(state.selectedTagIds, id));
  }

  void setLocations(List<String> ids) {
    state = state.copyWith(selectedLocationIds: List.unmodifiable(ids));
  }

  void setTags(List<String> ids) {
    state = state.copyWith(selectedTagIds: List.unmodifiable(ids));
  }

  void setInsuredOnly(bool v) {
    state = state.copyWith(insuredOnly: v);
  }

  static List<String> _toggle(List<String> ids, String id) =>
      ids.contains(id) ? [...ids.where((e) => e != id)] : [...ids, id];
}
