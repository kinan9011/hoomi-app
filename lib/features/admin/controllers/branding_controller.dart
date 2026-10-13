import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

/// A logo picked on the device but not uploaded yet.
class PendingLogo {
  const PendingLogo({required this.bytes, required this.filename});

  final Uint8List bytes;
  final String filename;
}

class BrandingState {
  const BrandingState({
    required this.branding,
    this.sectionError,
    this.isSubmitting = false,
    this.isDeletingLogo = false,
    this.pendingLogo,
    this.logoBytes,
  });

  const BrandingState.initial()
    : branding = const AsyncLoading(),
      sectionError = null,
      isSubmitting = false,
      isDeletingLogo = false,
      pendingLogo = null,
      logoBytes = null;

  final AsyncValue<BrandingSettings> branding;

  /// The last failed mutation's error (an `AppException` when it came from
  /// the API). The UI maps it to localized text; it is never shown raw.
  final Object? sectionError;
  final bool isSubmitting;
  final bool isDeletingLogo;
  final PendingLogo? pendingLogo;

  /// The current custom logo, fetched through Dio because the backend serves
  /// it at a server-relative path.
  final Uint8List? logoBytes;

  bool get isBusy => isSubmitting || isDeletingLogo;

  BrandingState copyWith({
    AsyncValue<BrandingSettings>? branding,
    Object? sectionError,
    bool clearSectionError = false,
    bool? isSubmitting,
    bool? isDeletingLogo,
    PendingLogo? pendingLogo,
    bool clearPendingLogo = false,
    Uint8List? logoBytes,
    bool clearLogoBytes = false,
  }) {
    return BrandingState(
      branding: branding ?? this.branding,
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isDeletingLogo: isDeletingLogo ?? this.isDeletingLogo,
      pendingLogo: clearPendingLogo ? null : (pendingLogo ?? this.pendingLogo),
      logoBytes: clearLogoBytes ? null : (logoBytes ?? this.logoBytes),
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

  /// Loads branding. A refresh keeps the current data on screen instead of
  /// replacing the form with a spinner.
  Future<void> load() async {
    if (!state.branding.hasValue) {
      state = state.copyWith(branding: const AsyncLoading());
    }
    try {
      final data = await _repository.fetchBranding(cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(branding: AsyncData(data));
      await _loadLogo(data);
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      _onLoadError(e, stack);
    } catch (error, stack) {
      _onLoadError(error, stack);
    }
  }

  void _onLoadError(Object error, StackTrace stack) {
    printError(error, stack, '[BrandingController] load failed');
    if (!mounted) return;
    // Keep data that is already on screen; only an empty screen shows the
    // full-page error.
    state = state.branding.hasValue
        ? state.copyWith(sectionError: error)
        : state.copyWith(branding: AsyncError(error, stack));
  }

  Future<void> _loadLogo(BrandingSettings settings) async {
    if (!settings.hasCustomLogo) {
      if (mounted) state = state.copyWith(clearLogoBytes: true);
      return;
    }
    try {
      final bytes = await _repository.fetchLogoBytes(cancelToken: _cancelToken);
      if (!mounted) return;
      state = bytes == null
          ? state.copyWith(clearLogoBytes: true)
          : state.copyWith(logoBytes: Uint8List.fromList(bytes));
    } catch (error, stack) {
      // The preview is cosmetic; a failed fetch shows the placeholder.
      printError(error, stack, '[BrandingController] logo fetch failed');
    }
  }

  /// Saves the app name and uploads a pending logo. Returns true on success.
  Future<bool> save(BrandingInput input) async {
    if (state.isBusy) return false;
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      var settings = await _repository.saveBranding(
        input,
        cancelToken: _cancelToken,
      );
      final pending = state.pendingLogo;
      if (pending != null) {
        settings = await _repository.uploadLogo(
          pending.bytes,
          pending.filename,
          cancelToken: _cancelToken,
        );
      }
      if (!mounted) return false;
      state = state.copyWith(
        branding: AsyncData(settings),
        isSubmitting: false,
        clearPendingLogo: true,
        logoBytes: pending?.bytes,
      );
      if (pending == null) await _loadLogo(settings);
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      return _onMutationError(e, 'save');
    } catch (error) {
      return _onMutationError(error, 'save');
    }
  }

  bool _onMutationError(Object error, String action) {
    printError(error, null, '[BrandingController] $action failed');
    if (mounted) {
      state = state.copyWith(
        isSubmitting: false,
        isDeletingLogo: false,
        sectionError: error,
      );
    }
    return false;
  }

  void pickLogo(Uint8List bytes, String filename) {
    state = state.copyWith(
      pendingLogo: PendingLogo(bytes: bytes, filename: filename),
      clearSectionError: true,
    );
  }

  void clearPendingLogo() {
    state = state.copyWith(clearPendingLogo: true);
  }

  /// Removes the logo. A logo that was only picked (never uploaded) is just
  /// discarded locally. Returns true on success.
  Future<bool> deleteLogo() async {
    if (state.isBusy) return false;
    final hasRemote = state.branding.value?.hasCustomLogo ?? false;
    if (state.pendingLogo != null && !hasRemote) {
      clearPendingLogo();
      return true;
    }
    state = state.copyWith(isDeletingLogo: true, clearSectionError: true);
    try {
      final settings = await _repository.deleteLogo(cancelToken: _cancelToken);
      if (!mounted) return false;
      state = state.copyWith(
        branding: AsyncData(settings),
        isDeletingLogo: false,
        clearPendingLogo: true,
        clearLogoBytes: true,
      );
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      return _onMutationError(e, 'deleteLogo');
    } catch (error) {
      return _onMutationError(error, 'deleteLogo');
    }
  }

  void clearError() => state = state.copyWith(clearSectionError: true);
}
