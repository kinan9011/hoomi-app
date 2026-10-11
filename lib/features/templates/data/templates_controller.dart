import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../items/models/item_models.dart';
import 'templates_repository.dart';

enum TemplatesLoadStatus { initial, loading, loaded, failure }

class TemplatesState {
  const TemplatesState({
    required this.status,
    required this.templates,
    required this.isSubmitting,
    required this.isLoadingMore,
    required this.currentPage,
    required this.hasMore,
    this.error,
    this.mutationError,
    this.appendError,
  });

  const TemplatesState.initial()
    : status = TemplatesLoadStatus.initial,
      templates = const <ItemTemplateSummary>[],
      isSubmitting = false,
      isLoadingMore = false,
      currentPage = 1,
      hasMore = true,
      error = null,
      mutationError = null,
      appendError = null;

  final TemplatesLoadStatus status;
  final List<ItemTemplateSummary> templates;
  final bool isSubmitting;
  final bool isLoadingMore;
  final int currentPage;
  final bool hasMore;

  /// Initial load failure — shown by ErrorView on the screen.
  final Object? error;

  /// Create / update / delete / duplicate / createItem failure — shown via
  /// ref.listenManual snackbar in widget initState (not in build, to avoid
  /// duplicate snackbars on rebuild).
  final Object? mutationError;

  /// loadMore (pagination) failure — separate from [mutationError]; passed to
  /// ItemsPaginationFooter as [appendError]. Prevents footer from showing while
  /// a mutation is in progress.
  final Object? appendError;

  TemplatesState copyWith({
    TemplatesLoadStatus? status,
    List<ItemTemplateSummary>? templates,
    bool? isSubmitting,
    bool? isLoadingMore,
    int? currentPage,
    bool? hasMore,
    Object? error,
    bool clearError = false,
    Object? mutationError,
    bool clearMutationError = false,
    Object? appendError,
    bool clearAppendError = false,
  }) {
    return TemplatesState(
      status: status ?? this.status,
      templates: templates ?? this.templates,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      error: clearError ? null : (error ?? this.error),
      mutationError: clearMutationError
          ? null
          : (mutationError ?? this.mutationError),
      appendError: clearAppendError ? null : (appendError ?? this.appendError),
    );
  }
}

// CRITICAL: No ..load() — widget initState triggers load via addPostFrameCallback
final templatesControllerProvider =
    StateNotifierProvider<TemplatesController, TemplatesState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return TemplatesController(
        repository: ref.read(templatesRepositoryProvider),
        cancelToken: cancelToken,
      );
    });

class TemplatesController extends StateNotifier<TemplatesState> {
  TemplatesController({
    required TemplatesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const TemplatesState.initial());

  final TemplatesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.templates.isEmpty
          ? TemplatesLoadStatus.loading
          : state.status,
      clearError: true,
    );

    try {
      final page = await _repository.fetchTemplates(
        page: 1,
        pageSize: 25,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        status: TemplatesLoadStatus.loaded,
        templates: page.items,
        currentPage: 1,
        hasMore: page.total > page.items.length,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[TemplatesController] load failed');
      state = state.copyWith(status: TemplatesLoadStatus.failure, error: e);
    } catch (error) {
      printError(error, null, '[TemplatesController] load failed');
      state = state.copyWith(status: TemplatesLoadStatus.failure, error: error);
    }
  }

  Future<void> loadMore() async {
    // T-18-03 mitigation: guard prevents request storm on rapid scroll.
    if (!state.hasMore ||
        state.status == TemplatesLoadStatus.loading ||
        state.isLoadingMore) {
      return;
    }
    state = state.copyWith(isLoadingMore: true, clearAppendError: true);

    try {
      final nextPage = state.currentPage + 1;
      final page = await _repository.fetchTemplates(
        page: nextPage,
        pageSize: 25,
        cancelToken: _cancelToken,
      );
      final allTemplates = [...state.templates, ...page.items];
      state = state.copyWith(
        templates: allTemplates,
        currentPage: nextPage,
        hasMore: page.total > allTemplates.length,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[TemplatesController] loadMore failed');
      // Pagination failures go to appendError, not mutationError.
      state = state.copyWith(isLoadingMore: false, appendError: e);
    } catch (error) {
      printError(error, null, '[TemplatesController] loadMore failed');
      // Pagination failures go to appendError, not mutationError.
      state = state.copyWith(isLoadingMore: false, appendError: error);
    }
  }

  void refresh() {
    state = state.copyWith(
      templates: const [],
      status: TemplatesLoadStatus.loading,
      currentPage: 1,
      hasMore: true,
      clearError: true,
    );
    load();
  }

  /// Returns [true] on success so TemplateFormSheet can dismiss the modal.
  Future<bool> createTemplate(TemplateCreateBody body) async {
    state = state.copyWith(isSubmitting: true, clearMutationError: true);

    try {
      await _repository.createTemplate(body, cancelToken: _cancelToken);
      await load();
      state = state.copyWith(isSubmitting: false);
      return true;
    } on QueuedOfflineException catch (e) {
      await _onQueuedOffline(e);
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      printError(e, null, '[TemplatesController] createTemplate failed');
      state = state.copyWith(isSubmitting: false, mutationError: e);
      return false;
    } catch (error) {
      printError(error, null, '[TemplatesController] createTemplate failed');
      state = state.copyWith(isSubmitting: false, mutationError: error);
      return false;
    }
  }

  /// Returns [true] on success so TemplateFormSheet can dismiss the modal.
  Future<bool> updateTemplate(String id, TemplateUpdateBody body) async {
    state = state.copyWith(isSubmitting: true, clearMutationError: true);

    try {
      await _repository.updateTemplate(id, body, cancelToken: _cancelToken);
      await load();
      state = state.copyWith(isSubmitting: false);
      return true;
    } on QueuedOfflineException catch (e) {
      await _onQueuedOffline(e);
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      printError(e, null, '[TemplatesController] updateTemplate failed');
      state = state.copyWith(isSubmitting: false, mutationError: e);
      return false;
    } catch (error) {
      printError(error, null, '[TemplatesController] updateTemplate failed');
      state = state.copyWith(isSubmitting: false, mutationError: error);
      return false;
    }
  }

  Future<void> deleteTemplate(String id) async {
    state = state.copyWith(isSubmitting: true, clearMutationError: true);

    try {
      await _repository.deleteTemplate(id, cancelToken: _cancelToken);
      await load();
      state = state.copyWith(isSubmitting: false);
    } on QueuedOfflineException catch (e) {
      await _onQueuedOffline(e);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[TemplatesController] deleteTemplate failed');
      state = state.copyWith(isSubmitting: false, mutationError: e);
    } catch (error) {
      printError(error, null, '[TemplatesController] deleteTemplate failed');
      state = state.copyWith(isSubmitting: false, mutationError: error);
    }
  }

  /// A write that was queued in the offline outbox counts as a success:
  /// refresh from the local cache and surface the [QueuedOfflineException] as
  /// [TemplatesState.mutationError] so the screen shows the "saved offline"
  /// snackbar instead of a failure.
  Future<void> _onQueuedOffline(QueuedOfflineException e) async {
    await load();
    state = state.copyWith(isSubmitting: false, mutationError: e);
  }

  Future<void> duplicateTemplate(String id) async {
    state = state.copyWith(isSubmitting: true, clearMutationError: true);

    try {
      await _repository.duplicateTemplate(id, cancelToken: _cancelToken);
      await load();
      state = state.copyWith(isSubmitting: false);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[TemplatesController] duplicateTemplate failed');
      state = state.copyWith(isSubmitting: false, mutationError: e);
    } catch (error) {
      printError(error, null, '[TemplatesController] duplicateTemplate failed');
      state = state.copyWith(isSubmitting: false, mutationError: error);
    }
  }

  /// Returns the newly created [ItemSummary] on success (so the card can
  /// navigate to item detail), or [null] on error (mutationError is set).
  Future<ItemSummary?> createItemFromTemplate(
    String id,
    String? locationId,
  ) async {
    state = state.copyWith(isSubmitting: true, clearMutationError: true);

    try {
      final item = await _repository.createItemFromTemplate(
        id,
        locationId: locationId,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(isSubmitting: false);
      return item;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return null;
      printError(
        e,
        null,
        '[TemplatesController] createItemFromTemplate failed',
      );
      state = state.copyWith(isSubmitting: false, mutationError: e);
      return null;
    } catch (error) {
      printError(
        error,
        null,
        '[TemplatesController] createItemFromTemplate failed',
      );
      state = state.copyWith(isSubmitting: false, mutationError: error);
      return null;
    }
  }
}
