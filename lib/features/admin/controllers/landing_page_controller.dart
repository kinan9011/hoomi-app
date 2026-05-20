import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class LandingPageState {
  const LandingPageState({required this.content, this.sectionError, this.isSubmitting = false});

  const LandingPageState.initial()
      : content = const AsyncLoading(),
        sectionError = null,
        isSubmitting = false;

  final AsyncValue<LandingPageContent> content;
  final String? sectionError;
  final bool isSubmitting;

  LandingPageState copyWith({
    AsyncValue<LandingPageContent>? content,
    String? sectionError,
    bool clearSectionError = false,
    bool? isSubmitting,
  }) {
    return LandingPageState(
      content: content ?? this.content,
      sectionError: clearSectionError ? null : (sectionError ?? this.sectionError),
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}

final landingPageControllerProvider =
    StateNotifierProvider<LandingPageController, LandingPageState>(
      (ref) => LandingPageController(
        repository: ref.read(adminRepositoryProvider),
      )..load(),
    );

class LandingPageController extends StateNotifier<LandingPageState> {
  LandingPageController({required AdminRepository repository})
      : _repository = repository,
        super(const LandingPageState.initial());

  final AdminRepository _repository;

  Future<void> load() async {
    state = state.copyWith(content: const AsyncLoading());
    try {
      final data = await _repository.fetchLandingPage();
      state = state.copyWith(content: AsyncData(data));
    } catch (error, stack) {
      printError(error, stack, '[LandingPageController] load failed');
      state = state.copyWith(content: AsyncError(error, stack));
    }
  }

  Future<void> save(String content) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.saveLandingPage(content);
      await load();
    } catch (error) {
      printError(error, null, '[LandingPageController] save failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
      return;
    }
    state = state.copyWith(isSubmitting: false);
  }
}
