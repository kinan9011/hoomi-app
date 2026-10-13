import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

/// The last loaded or saved link values.
@immutable
class SupportLinksSnapshot {
  const SupportLinksSnapshot({
    required this.docsUrl,
    required this.bugUrl,
    required this.featureUrl,
    required this.supportLinks,
  });

  final String docsUrl;
  final String bugUrl;
  final String featureUrl;
  final List<SupportLink> supportLinks;
}

class AdminSupportLinksState {
  const AdminSupportLinksState({
    required this.isLoading,
    required this.isSaving,
    required this.docsUrl,
    required this.bugUrl,
    required this.featureUrl,
    required this.supportLinks,
    this.sectionError,
    this.loadFailed = false,
    this.generation = 0,
    this.saved,
  });

  const AdminSupportLinksState.initial()
    : isLoading = true,
      isSaving = false,
      docsUrl = '',
      bugUrl = '',
      featureUrl = '',
      supportLinks = const [],
      sectionError = null,
      loadFailed = false,
      generation = 0,
      saved = null;

  final bool isLoading;
  final bool isSaving;
  final String docsUrl;
  final String bugUrl;
  final String featureUrl;
  final List<SupportLink> supportLinks;

  /// The last failed request's error; the UI shows localized text for it.
  final Object? sectionError;

  /// True when nothing could be loaded (full-page error).
  final bool loadFailed;

  /// Bumped every time the server values are (re)applied, so the screen knows
  /// to rebuild its text controllers instead of keeping stale edits.
  final int generation;

  /// The last loaded or saved values, used for dirty tracking.
  final SupportLinksSnapshot? saved;

  SupportLinksSnapshot get snapshot => SupportLinksSnapshot(
    docsUrl: docsUrl,
    bugUrl: bugUrl,
    featureUrl: featureUrl,
    supportLinks: supportLinks,
  );

  bool get isDirty {
    final base = saved;
    if (base == null) return false;
    return docsUrl.trim() != base.docsUrl.trim() ||
        bugUrl.trim() != base.bugUrl.trim() ||
        featureUrl.trim() != base.featureUrl.trim() ||
        !listEquals(supportLinks, base.supportLinks);
  }

  AdminSupportLinksState copyWith({
    bool? isLoading,
    bool? isSaving,
    String? docsUrl,
    String? bugUrl,
    String? featureUrl,
    List<SupportLink>? supportLinks,
    Object? sectionError,
    bool clearSectionError = false,
    bool? loadFailed,
    int? generation,
    SupportLinksSnapshot? saved,
  }) {
    return AdminSupportLinksState(
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      docsUrl: docsUrl ?? this.docsUrl,
      bugUrl: bugUrl ?? this.bugUrl,
      featureUrl: featureUrl ?? this.featureUrl,
      supportLinks: supportLinks ?? this.supportLinks,
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
      loadFailed: loadFailed ?? this.loadFailed,
      generation: generation ?? this.generation,
      saved: saved ?? this.saved,
    );
  }
}

final adminSupportLinksControllerProvider =
    StateNotifierProvider<AdminSupportLinksController, AdminSupportLinksState>((
      ref,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return AdminSupportLinksController(
        repository: ref.read(adminRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class AdminSupportLinksController
    extends StateNotifier<AdminSupportLinksState> {
  AdminSupportLinksController({
    required AdminRepository repository,
    required CancelToken cancelToken,
  }) : _adminRepository = repository,
       _cancelToken = cancelToken,
       super(const AdminSupportLinksState.initial());

  final AdminRepository _adminRepository;
  final CancelToken _cancelToken;

  /// Loads help and support links from GET /api/v1/branding. Replaces any
  /// unsaved edits, so callers guard a dirty form before refreshing.
  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearSectionError: true);
    try {
      final settings = await _adminRepository.fetchBranding(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      final next = AdminSupportLinksState(
        isLoading: false,
        isSaving: false,
        docsUrl: settings.helpLinks?.documentation ?? '',
        bugUrl: settings.helpLinks?.reportBug ?? '',
        featureUrl: settings.helpLinks?.requestFeature ?? '',
        supportLinks: settings.supportLinks,
        generation: state.generation + 1,
      );
      state = next.copyWith(saved: next.snapshot);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      _onLoadError(e);
    } catch (e) {
      _onLoadError(e);
    }
  }

  void _onLoadError(Object error) {
    printError(error, null, '[AdminSupportLinksController] load failed');
    if (!mounted) return;
    state = state.copyWith(
      isLoading: false,
      sectionError: error,
      loadFailed: state.saved == null,
    );
  }

  void setDocsUrl(String v) => state = state.copyWith(docsUrl: v);
  void setBugUrl(String v) => state = state.copyWith(bugUrl: v);
  void setFeatureUrl(String v) => state = state.copyWith(featureUrl: v);

  void addSupportLink() {
    state = state.copyWith(
      supportLinks: [
        ...state.supportLinks,
        const SupportLink(label: '', url: '', icon: 'link'),
      ],
    );
  }

  void removeSupportLink(int index) {
    if (index < 0 || index >= state.supportLinks.length) return;
    final updated = List<SupportLink>.from(state.supportLinks)..removeAt(index);
    state = state.copyWith(supportLinks: updated);
  }

  void updateSupportLink(int index, SupportLink link) {
    if (index < 0 || index >= state.supportLinks.length) return;
    final updated = List<SupportLink>.from(state.supportLinks)..[index] = link;
    state = state.copyWith(supportLinks: updated);
  }

  /// True for an http(s) URL with a host. Rejects javascript:, file://,
  /// data: and bare paths.
  static bool isValidUrl(String url) {
    final uri = Uri.tryParse(url.trim());
    return uri != null &&
        (uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.host.isNotEmpty;
  }

  /// Saves both link groups. Returns true on success. The screen validates
  /// the form first; invalid URLs are re-checked here so a bad value never
  /// reaches the server.
  Future<bool> save() async {
    if (state.isSaving) return false;
    final helpUrls = [state.docsUrl, state.bugUrl, state.featureUrl];
    final invalid =
        helpUrls.any((u) => u.trim().isNotEmpty && !isValidUrl(u)) ||
        state.supportLinks.any(
          (l) => l.url.trim().isNotEmpty && !isValidUrl(l.url),
        );
    if (invalid) {
      state = state.copyWith(sectionError: const FormatException('url'));
      return false;
    }

    state = state.copyWith(isSaving: true, clearSectionError: true);
    try {
      final helpLinks = HelpLinks(
        documentation: state.docsUrl.trim(),
        reportBug: state.bugUrl.trim(),
        requestFeature: state.featureUrl.trim(),
      );
      final links = state.supportLinks
          .map((l) => l.copyWith(label: l.label.trim(), url: l.url.trim()))
          .where((l) => l.label.isNotEmpty && l.url.isNotEmpty)
          .toList();
      await Future.wait([
        _adminRepository.updateHelpLinks(helpLinks, cancelToken: _cancelToken),
        _adminRepository.updateSupportLinks(links, cancelToken: _cancelToken),
      ]);
      if (!mounted) return false;
      final next = state.copyWith(
        isSaving: false,
        docsUrl: helpLinks.documentation,
        bugUrl: helpLinks.reportBug,
        featureUrl: helpLinks.requestFeature,
        supportLinks: links,
        generation: state.generation + 1,
      );
      state = next.copyWith(saved: next.snapshot);
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      return _onSaveError(e);
    } catch (e) {
      return _onSaveError(e);
    }
  }

  bool _onSaveError(Object error) {
    printError(error, null, '[AdminSupportLinksController] save failed');
    if (mounted) state = state.copyWith(isSaving: false, sectionError: error);
    return false;
  }

  /// Drops unsaved edits and restores the last loaded/saved values.
  void discard() {
    final base = state.saved;
    if (base == null) return;
    state = state.copyWith(
      docsUrl: base.docsUrl,
      bugUrl: base.bugUrl,
      featureUrl: base.featureUrl,
      supportLinks: base.supportLinks,
      generation: state.generation + 1,
      clearSectionError: true,
    );
  }
}
