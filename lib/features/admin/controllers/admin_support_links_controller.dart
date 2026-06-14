import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class AdminSupportLinksState {
  const AdminSupportLinksState({
    required this.isLoading,
    required this.isSaving,
    required this.docsUrl,
    required this.bugUrl,
    required this.featureUrl,
    required this.supportLinks,
    this.sectionError,
  });

  const AdminSupportLinksState.initial()
    : isLoading = false,
      isSaving = false,
      docsUrl = '',
      bugUrl = '',
      featureUrl = '',
      supportLinks = const [],
      sectionError = null;

  final bool isLoading;
  final bool isSaving;
  final String docsUrl;
  final String bugUrl;
  final String featureUrl;
  final List<SupportLink> supportLinks;
  final String? sectionError;

  AdminSupportLinksState copyWith({
    bool? isLoading,
    bool? isSaving,
    String? docsUrl,
    String? bugUrl,
    String? featureUrl,
    List<SupportLink>? supportLinks,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return AdminSupportLinksState(
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      docsUrl: docsUrl ?? this.docsUrl,
      bugUrl: bugUrl ?? this.bugUrl,
      featureUrl: featureUrl ?? this.featureUrl,
      supportLinks: supportLinks ?? this.supportLinks,
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}

final adminSupportLinksControllerProvider =
    StateNotifierProvider<AdminSupportLinksController, AdminSupportLinksState>(
        (ref) {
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

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearSectionError: true);
    try {
      final settings = await _adminRepository.fetchBranding(cancelToken: _cancelToken);
      state = state.copyWith(
        isLoading: false,
        docsUrl: settings.helpLinks?.documentation ?? '',
        bugUrl: settings.helpLinks?.reportBug ?? '',
        featureUrl: settings.helpLinks?.requestFeature ?? '',
        supportLinks: settings.supportLinks,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[AdminSupportLinksController] load failed');
      state = state.copyWith(
        isLoading: false,
        sectionError: e.toString(),
      );
    } catch (e) {
      printError(e, null, '[AdminSupportLinksController] load failed');
      state = state.copyWith(
        isLoading: false,
        sectionError: e.toString(),
      );
    }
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
    final updated = List<SupportLink>.from(state.supportLinks)
      ..removeAt(index);
    state = state.copyWith(supportLinks: updated);
  }

  void updateSupportLink(int index, SupportLink link) {
    final updated = List<SupportLink>.from(state.supportLinks)..[index] = link;
    state = state.copyWith(supportLinks: updated);
  }

  /// Returns true only for URLs with an http or https scheme and a non-empty
  /// host. Rejects javascript:, file://, data:, and bare paths.
  bool _isValidSupportUrl(String url) {
    final uri = Uri.tryParse(url);
    return uri != null &&
        (uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.host.isNotEmpty;
  }

  Future<void> save() async {
    // Validate URLs before saving to prevent javascript:/file:// injection.
    final invalidLinks = state.supportLinks.where(
      (l) =>
          l.label.trim().isNotEmpty &&
          l.url.trim().isNotEmpty &&
          !_isValidSupportUrl(l.url.trim()),
    );
    if (invalidLinks.isNotEmpty) {
      state = state.copyWith(
        sectionError:
            'Invalid URL(s): URLs must start with https:// or http://. '
            'Rejected: ${invalidLinks.map((l) => l.url).join(', ')}',
      );
      return;
    }

    state = state.copyWith(isSaving: true, clearSectionError: true);
    try {
      final helpLinks = HelpLinks(
        documentation: state.docsUrl,
        reportBug: state.bugUrl,
        requestFeature: state.featureUrl,
      );
      final filteredLinks = state.supportLinks
          .where(
            (l) =>
                l.label.trim().isNotEmpty &&
                l.url.trim().isNotEmpty &&
                _isValidSupportUrl(l.url.trim()),
          )
          .toList();
      await Future.wait([
        _adminRepository.updateHelpLinks(helpLinks, cancelToken: _cancelToken),
        _adminRepository.updateSupportLinks(filteredLinks, cancelToken: _cancelToken),
      ]);
      state = state.copyWith(isSaving: false);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[AdminSupportLinksController] save failed');
      state = state.copyWith(
        isSaving: false,
        sectionError: e.toString(),
      );
    } catch (e) {
      printError(e, null, '[AdminSupportLinksController] save failed');
      state = state.copyWith(
        isSaving: false,
        sectionError: e.toString(),
      );
    }
  }
}
