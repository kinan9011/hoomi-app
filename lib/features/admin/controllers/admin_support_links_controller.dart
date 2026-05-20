import 'package:flutter_riverpod/flutter_riverpod.dart';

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
  return AdminSupportLinksController(ref.read(adminRepositoryProvider))..load();
});

class AdminSupportLinksController
    extends StateNotifier<AdminSupportLinksState> {
  AdminSupportLinksController(this._adminRepository)
    : super(const AdminSupportLinksState.initial());

  final AdminRepository _adminRepository;

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearSectionError: true);
    try {
      final settings = await _adminRepository.fetchBranding();
      state = state.copyWith(
        isLoading: false,
        docsUrl: settings.helpLinks?.documentation ?? '',
        bugUrl: settings.helpLinks?.reportBug ?? '',
        featureUrl: settings.helpLinks?.requestFeature ?? '',
        supportLinks: settings.supportLinks,
      );
    } catch (e) {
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

  Future<void> save() async {
    state = state.copyWith(isSaving: true, clearSectionError: true);
    try {
      final helpLinks = HelpLinks(
        documentation: state.docsUrl,
        reportBug: state.bugUrl,
        requestFeature: state.featureUrl,
      );
      final filteredLinks = state.supportLinks
          .where(
            (l) => l.label.trim().isNotEmpty && l.url.trim().isNotEmpty,
          )
          .toList();
      await Future.wait([
        _adminRepository.updateHelpLinks(helpLinks),
        _adminRepository.updateSupportLinks(filteredLinks),
      ]);
      state = state.copyWith(isSaving: false);
    } catch (e) {
      state = state.copyWith(
        isSaving: false,
        sectionError: e.toString(),
      );
    }
  }
}
