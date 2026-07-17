import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/logging/logs.dart';
import '../../data/reports_repository.dart';

// Sentinel used so copyWith(error: null) actually clears the error field.
const Object _sentinel = Object();

class InsuranceReportState {
  const InsuranceReportState({
    this.isLoading = false,
    this.error,
    this.selectedLocationIds = const [],
    this.selectedTagIds = const [],
    this.insuredOnly = false,
  });

  final bool isLoading;
  final Object? error;
  final List<String> selectedLocationIds;
  final List<String> selectedTagIds;
  final bool insuredOnly;

  InsuranceReportState copyWith({
    bool? isLoading,
    Object? error = _sentinel,
    List<String>? selectedLocationIds,
    List<String>? selectedTagIds,
    bool? insuredOnly,
  }) {
    return InsuranceReportState(
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _sentinel) ? this.error : error,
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
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return InsuranceReportController(
        repository: ref.read(reportsRepositoryProvider),
        cancelToken: cancelToken,
      );
    });

class InsuranceReportController extends StateNotifier<InsuranceReportState> {
  InsuranceReportController({
    required ReportsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const InsuranceReportState());

  final ReportsRepository _repository;
  final CancelToken _cancelToken;

  Future<void> generate() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final bytes = await _repository.getInsurancePdf(
        locationIds: state.selectedLocationIds,
        tagIds: state.selectedTagIds,
        insuredOnly: state.insuredOnly,
        cancelToken: _cancelToken,
      );
      await _shareBytes(bytes, 'insurance_report.pdf');
      state = state.copyWith(isLoading: false);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[InsuranceReportController] generate failed');
      state = state.copyWith(isLoading: false, error: e);
    } catch (error) {
      printError(error, null, '[InsuranceReportController] generate failed');
      state = state.copyWith(isLoading: false, error: error);
    }
  }

  void toggleLocation(String id) {
    final ids = List<String>.from(state.selectedLocationIds);
    if (ids.contains(id)) {
      ids.remove(id);
    } else {
      ids.add(id);
    }
    state = state.copyWith(selectedLocationIds: ids);
  }

  void toggleTag(String id) {
    final ids = List<String>.from(state.selectedTagIds);
    if (ids.contains(id)) {
      ids.remove(id);
    } else {
      ids.add(id);
    }
    state = state.copyWith(selectedTagIds: ids);
  }

  void setInsuredOnly(bool v) {
    state = state.copyWith(insuredOnly: v);
  }

  Future<void> _shareBytes(Uint8List bytes, String filename) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$filename');
    await file.writeAsBytes(bytes);
    if (Platform.isLinux) {
      await Process.run('xdg-open', [file.path]);
    } else {
      await Share.shareXFiles([XFile(file.path)]);
    }
  }
}
