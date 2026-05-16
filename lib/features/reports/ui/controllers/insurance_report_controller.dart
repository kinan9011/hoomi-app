import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/reports_repository.dart';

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
    Object? error,
    List<String>? selectedLocationIds,
    List<String>? selectedTagIds,
    bool? insuredOnly,
  }) {
    return InsuranceReportState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      selectedLocationIds: selectedLocationIds ?? this.selectedLocationIds,
      selectedTagIds: selectedTagIds ?? this.selectedTagIds,
      insuredOnly: insuredOnly ?? this.insuredOnly,
    );
  }
}

final insuranceReportControllerProvider = StateNotifierProvider<
    InsuranceReportController, InsuranceReportState>((ref) {
  return InsuranceReportController(
    repository: ref.read(reportsRepositoryProvider),
  );
});

class InsuranceReportController
    extends StateNotifier<InsuranceReportState> {
  InsuranceReportController({required ReportsRepository repository})
      : _repository = repository,
        super(const InsuranceReportState());

  final ReportsRepository _repository;

  Future<void> generate() => throw UnimplementedError('stub');

  void toggleLocation(String id) => throw UnimplementedError('stub');

  void toggleTag(String id) => throw UnimplementedError('stub');

  void setInsuredOnly(bool v) => throw UnimplementedError('stub');
}
