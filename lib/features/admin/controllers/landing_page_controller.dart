import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class LandingPageState {
  const LandingPageState({
    required this.content,
    this.sectionError,
    this.isSubmitting = false,
  });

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
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}

final landingPageControllerProvider =
    StateNotifierProvider<LandingPageController, LandingPageState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return LandingPageController(
        repository: ref.read(adminRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class LandingPageController extends StateNotifier<LandingPageState> {
  LandingPageController({
    required AdminRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const LandingPageState.initial());

  final AdminRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(content: const AsyncLoading());
    try {
      final data = await _repository.fetchLandingPage(
        cancelToken: _cancelToken,
      );
      state = state.copyWith(content: AsyncData(data));
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, stack, '[LandingPageController] load failed');
      state = state.copyWith(content: AsyncError(e, stack));
    } catch (error, stack) {
      printError(error, stack, '[LandingPageController] load failed');
      state = state.copyWith(content: AsyncError(error, stack));
    }
  }

  Future<void> save(String content) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.saveLandingPage(content, cancelToken: _cancelToken);
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[LandingPageController] save failed');
      state = state.copyWith(isSubmitting: false, sectionError: e.toString());
      return;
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
