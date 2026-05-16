import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/reports_repository.dart';

class BomReportState {
  const BomReportState({
    this.isLoading = false,
    this.error,
  });

  final bool isLoading;
  final Object? error;

  BomReportState copyWith({
    bool? isLoading,
    Object? error,
  }) {
    return BomReportState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

final bomReportControllerProvider =
    StateNotifierProvider<BomReportController, BomReportState>((ref) {
  return BomReportController(
    repository: ref.read(reportsRepositoryProvider),
  );
});

class BomReportController extends StateNotifier<BomReportState> {
  BomReportController({required ReportsRepository repository})
      : _repository = repository,
        super(const BomReportState());

  final ReportsRepository _repository;

  Future<void> download() => throw UnimplementedError('stub');
}
