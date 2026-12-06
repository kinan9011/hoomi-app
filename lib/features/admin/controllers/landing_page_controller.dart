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

  /// The last failed save's error; shown as localized text only.
  final Object? sectionError;
  final bool isSubmitting;

  LandingPageState copyWith({
    AsyncValue<LandingPageContent>? content,
    Object? sectionError,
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
    state = state.copyWith(
      content: const AsyncLoading(),
      clearSectionError: true,
    );
    try {
      final data = await _repository.fetchLandingPage(
        cancelToken: _cancelToken,
      );
      if (mounted) state = state.copyWith(content: AsyncData(data));
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      _onLoadError(e, stack);
    } catch (error, stack) {
      _onLoadError(error, stack);
    }
  }

  void _onLoadError(Object error, StackTrace stack) {
    printError(error, stack, '[LandingPageController] load failed');
    if (mounted) state = state.copyWith(content: AsyncError(error, stack));
  }

  /// Saves [mode] (`visual` or `code`) and [customHtml], keeping the
  /// visual-mode blocks from the last load. Returns the stored content
  /// (the backend sanitizes HTML) or null on failure.
  Future<LandingPageContent?> save({
    required String mode,
    required String customHtml,
  }) async {
    final current = state.content.value;
    if (current == null || state.isSubmitting) return null;
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      final saved = await _repository.saveLandingPage(
        current.copyWith(mode: mode, customHtml: customHtml),
        cancelToken: _cancelToken,
      );
      if (!mounted) return null;
      state = state.copyWith(content: AsyncData(saved), isSubmitting: false);
      return saved;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return null;
      return _onSaveError(e);
    } catch (error) {
      return _onSaveError(error);
    }
  }

  LandingPageContent? _onSaveError(Object error) {
    printError(error, null, '[LandingPageController] save failed');
    if (mounted) {
      state = state.copyWith(isSubmitting: false, sectionError: error);
    }
    return null;
  }
}
