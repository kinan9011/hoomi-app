import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/models/item_models.dart';
import 'templates_repository.dart';

// ---------------------------------------------------------------------------
// Status enum
// ---------------------------------------------------------------------------

enum TemplateDetailStatus { initial, loading, loaded, notFound, failure }

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

class TemplateDetailState {
  const TemplateDetailState({
    required this.templateId,
    required this.status,
    this.template,
    this.error,
  });

  const TemplateDetailState.initial(this.templateId)
    : status = TemplateDetailStatus.initial,
      template = null,
      error = null;

  final String templateId;
  final TemplateDetailStatus status;
  final ItemTemplateOut? template;
  final Object? error;

  TemplateDetailState copyWith({
    TemplateDetailStatus? status,
    ItemTemplateOut? template,
    Object? error,
    bool clearError = false,
  }) => TemplateDetailState(
    templateId: templateId,
    status: status ?? this.status,
    template: template ?? this.template,
    error: clearError ? null : (error ?? this.error),
  );
}

// ---------------------------------------------------------------------------
// Provider
// ---------------------------------------------------------------------------

final templateDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<TemplateDetailController, TemplateDetailState, String>((
      ref,
      templateId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return TemplateDetailController(
        templateId: templateId,
        repository: ref.read(templatesRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ---------------------------------------------------------------------------
// Controller
// ---------------------------------------------------------------------------

class TemplateDetailController extends StateNotifier<TemplateDetailState> {
  TemplateDetailController({
    required String templateId,
    required TemplatesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(TemplateDetailState.initial(templateId));

  final TemplatesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: TemplateDetailStatus.loading,
      clearError: true,
    );
    try {
      final template = await _repository.fetchTemplate(
        state.templateId,
        cancelToken: _cancelToken,
      );
      if (mounted) {
        state = state.copyWith(
          status: TemplateDetailStatus.loaded,
          template: template,
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[TemplateDetailController] load failed');
      if (mounted)
        state = state.copyWith(status: TemplateDetailStatus.failure, error: e);
    } on NotFoundException {
      if (mounted)
        state = state.copyWith(status: TemplateDetailStatus.notFound);
    } catch (error) {
      printError(error, null, '[TemplateDetailController] load failed');
      if (mounted)
        state = state.copyWith(
          status: TemplateDetailStatus.failure,
          error: error,
        );
    }
  }

  Future<void> deleteTemplate(BuildContext context) async {
    try {
      await _repository.deleteTemplate(
        state.templateId,
        cancelToken: _cancelToken,
      );
      if (mounted && context.mounted) Navigator.of(context).maybePop();
    } on QueuedOfflineException {
      // Queued in the offline outbox (already removed from the local cache):
      // behave like a successful delete.
      if (mounted && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.savedOfflineWillSync),
          ),
        );
        Navigator.of(context).maybePop();
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[TemplateDetailController] deleteTemplate failed');
      if (mounted)
        state = state.copyWith(status: TemplateDetailStatus.failure, error: e);
    } catch (error) {
      printError(
        error,
        null,
        '[TemplateDetailController] deleteTemplate failed',
      );
      if (mounted)
        state = state.copyWith(
          status: TemplateDetailStatus.failure,
          error: error,
        );
    }
  }

  Future<void> reload() async {
    state = TemplateDetailState.initial(state.templateId);
    await load();
  }
}
