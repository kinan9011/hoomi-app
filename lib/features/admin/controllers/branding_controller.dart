// ignore_for_file: unused_import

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
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
      isSubmitting: isSubmitting ?? this.isSubmitting,
      pendingLogoPath: clearPendingLogoPath
          ? null
          : (pendingLogoPath ?? this.pendingLogoPath),
    );
  }
}

final brandingControllerProvider =
    StateNotifierProvider<BrandingController, BrandingState>(
      (ref) => BrandingController(
        repository: ref.read(adminRepositoryProvider),
      )..load(),
    );

class BrandingController extends StateNotifier<BrandingState> {
  BrandingController({required AdminRepository repository})
    : _repository = repository,
      super(const BrandingState.initial());

  final AdminRepository _repository;

  Future<void> load() async {
    state = state.copyWith(branding: const AsyncLoading());
    try {
      final data = await _repository.fetchBranding();
      state = state.copyWith(branding: AsyncData(data));
    } catch (error, stack) {
      printError(error, stack, '[BrandingController] load failed');
      state = state.copyWith(branding: AsyncError(error, stack));
    }
  }

  Future<void> save(BrandingInput input) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.saveBranding(input);
      if (state.pendingLogoPath != null) {
        try {
          await _repository.uploadLogo(state.pendingLogoPath!);
          state = state.copyWith(clearPendingLogoPath: true);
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
      await _repository.deleteLogo();
      await load();
    } catch (error) {
      printError(error, null, '[BrandingController] deleteLogo failed');
      state = state.copyWith(sectionError: error.toString());
    }
  }
}
