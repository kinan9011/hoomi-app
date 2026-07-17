// ignore_for_file: unused_import

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class BrandingState {
  const BrandingState({
    required this.branding,
    this.sectionError,
    this.isSubmitting = false,
    this.pendingLogoPath,
  });

  const BrandingState.initial()
    : branding = const AsyncLoading(),
      sectionError = null,
      isSubmitting = false,
      pendingLogoPath = null;

  final AsyncValue<BrandingSettings> branding;
  final String? sectionError;
  final bool isSubmitting;
  final String? pendingLogoPath;

  BrandingState copyWith({
    AsyncValue<BrandingSettings>? branding,
    String? sectionError,
    bool clearSectionError = false,
    bool? isSubmitting,
    String? pendingLogoPath,
    bool clearPendingLogoPath = false,
  }) {
    return BrandingState(
      branding: branding ?? this.branding,
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
      isSubmitting: isSubmitting ?? this.isSubmitting,
      pendingLogoPath: clearPendingLogoPath
          ? null
          : (pendingLogoPath ?? this.pendingLogoPath),
    );
  }
}

final brandingControllerProvider =
    StateNotifierProvider<BrandingController, BrandingState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return BrandingController(
        repository: ref.read(adminRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class BrandingController extends StateNotifier<BrandingState> {
  BrandingController({
    required AdminRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const BrandingState.initial());

  final AdminRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(branding: const AsyncLoading());
    try {
      final data = await _repository.fetchBranding(cancelToken: _cancelToken);
      state = state.copyWith(branding: AsyncData(data));
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, stack, '[BrandingController] load failed');
      state = state.copyWith(branding: AsyncError(e, stack));
    } catch (error, stack) {
      printError(error, stack, '[BrandingController] load failed');
      state = state.copyWith(branding: AsyncError(error, stack));
    }
  }

  Future<void> save(BrandingInput input) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.saveBranding(input, cancelToken: _cancelToken);
      if (state.pendingLogoPath != null) {
        try {
          await _repository.uploadLogo(
            state.pendingLogoPath!,
            cancelToken: _cancelToken,
          );
          state = state.copyWith(clearPendingLogoPath: true);
        } on DioException catch (e) {
          if (e.type == DioExceptionType.cancel) return;
          printError(e, null, '[BrandingController] uploadLogo failed');
          state = state.copyWith(
            isSubmitting: false,
            sectionError: 'Logo upload failed: ${e.toString()}',
          );
          return;
        } catch (error) {
          printError(error, null, '[BrandingController] uploadLogo failed');
          state = state.copyWith(
            isSubmitting: false,
            sectionError: 'Logo upload failed: ${error.toString()}',
          );
          return;
        }
      }
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[BrandingController] save failed');
      state = state.copyWith(isSubmitting: false, sectionError: e.toString());
      return;
    } catch (error) {
      printError(error, null, '[BrandingController] save failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
      return;
    }
    state = state.copyWith(isSubmitting: false);
  }

  void pickLogo(String filePath) {
    state = state.copyWith(pendingLogoPath: filePath);
  }

  Future<void> deleteLogo() async {
    state = state.copyWith(clearSectionError: true);
    try {
      await _repository.deleteLogo(cancelToken: _cancelToken);
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[BrandingController] deleteLogo failed');
      state = state.copyWith(sectionError: e.toString());
    } catch (error) {
      printError(error, null, '[BrandingController] deleteLogo failed');
      state = state.copyWith(sectionError: error.toString());
    }
  }
}
