import 'dart:io' show File;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/admin_support_links_controller.dart';
import '../controllers/branding_controller.dart';
import '../models/admin_models.dart';
import 'widgets/admin_section_body.dart';

class AdminBrandingScreen extends ConsumerStatefulWidget {
  const AdminBrandingScreen({
    super.key,
    this.initialTab = 0,
    // this.showAppBar = true,
  });

  final int initialTab;
  // final bool showAppBar;

  @override
  ConsumerState<AdminBrandingScreen> createState() =>
      _AdminBrandingScreenState();
}

class _AdminBrandingScreenState extends ConsumerState<AdminBrandingScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Identity Form State
  final _identityFormKey = GlobalKey<FormState>();
  final _appNameController = TextEditingController();
  final _supportUrlController = TextEditingController();
  final _privacyUrlController = TextEditingController();
  bool _didInitializeIdentity = false;

  // Support Links Form State
  final _linksFormKey = GlobalKey<FormState>();
  final _documentationController = TextEditingController();
  final _bugController = TextEditingController();
  final _featureController = TextEditingController();
  final List<TextEditingController> _linkLabelControllers = [];
  final List<TextEditingController> _linkUrlControllers = [];
  bool _didInitializeHelpLinks = false;

  static const _iconOptions = [
    'coffee',
    'heart',
    'star',
    'github',
    'paypal',
    'link',
  ];

  @override
  void initState() {
    super.initState();
    _tabController =
        TabController(length: 2, vsync: this, initialIndex: widget.initialTab)
          ..addListener(() {
            if (mounted && !_tabController.indexIsChanging) {
              setState(() {});
            }
          });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _appNameController.dispose();
    _supportUrlController.dispose();
    _privacyUrlController.dispose();
    _documentationController.dispose();
    _bugController.dispose();
    _featureController.dispose();
    for (final controller in _linkLabelControllers) {
      controller.dispose();
    }
    for (final controller in _linkUrlControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _initializeIdentityControllers(BrandingSettings settings) {
    if (_didInitializeIdentity) return;
    _appNameController.text = settings.appName;
    _supportUrlController.text = settings.supportUrl;
    _privacyUrlController.text = settings.privacyUrl;
    _didInitializeIdentity = true;
  }

  void _syncSupportControllers(AdminSupportLinksState state) {
    if (!_didInitializeHelpLinks && !state.isLoading) {
      _documentationController.text = state.docsUrl;
      _bugController.text = state.bugUrl;
      _featureController.text = state.featureUrl;
      _didInitializeHelpLinks = true;
    }
    while (_linkLabelControllers.length < state.supportLinks.length) {
      final index = _linkLabelControllers.length;
      _linkLabelControllers.add(
        TextEditingController(text: state.supportLinks[index].label),
      );
      _linkUrlControllers.add(
        TextEditingController(text: state.supportLinks[index].url),
      );
    }
    while (_linkLabelControllers.length > state.supportLinks.length) {
      _linkLabelControllers.removeLast().dispose();
      _linkUrlControllers.removeLast().dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // Watch states
    final brandingState = ref.watch(brandingControllerProvider);
    final brandingNotifier = ref.read(brandingControllerProvider.notifier);

    final supportLinksState = ref.watch(adminSupportLinksControllerProvider);
    final supportLinksNotifier = ref.read(
      adminSupportLinksControllerProvider.notifier,
    );

    // Sync listeners/data
    brandingState.branding.whenData(_initializeIdentityControllers);
    ref.listen(brandingControllerProvider.select((value) => value.branding), (
      previous,
      next,
    ) {
      next.whenData(_initializeIdentityControllers);
    });

    _syncSupportControllers(supportLinksState);
    ref.listen(adminSupportLinksControllerProvider, (previous, next) {
      _syncSupportControllers(next);
    });

    final isIdentityTab = _tabController.index == 0;

    return Scaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      bottomNavigationBar: isIdentityTab
          ? (brandingState.branding.hasValue
                ? HoomiOneUiBottomActionBar(
                    child: FilledButton(
                      onPressed: brandingState.isSubmitting
                          ? null
                          : _saveIdentity,
                      child: brandingState.isSubmitting
                          ? const SizedBox.square(
                              dimension: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(l10n.adminSaveChanges),
                    ),
                  )
                : null)
          : (!supportLinksState.isLoading &&
                    !(supportLinksState.sectionError != null &&
                        !_didInitializeHelpLinks &&
                        supportLinksState.supportLinks.isEmpty)
                ? HoomiOneUiBottomActionBar(
                    child: FilledButton(
                      onPressed: supportLinksState.isSaving ? null : _saveLinks,
                      child: supportLinksState.isSaving
                          ? const SizedBox.square(
                              dimension: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(l10n.adminSaveChanges),
                    ),
                  )
                : null),
      body: AdminSectionBody(
        title: l10n.adminBrandingTitle,
        subtitle: l10n.adminBrandingSubtitle,
        maxWidth: HoomiOneUi.formMaxContentWidth,
        errorMessage: isIdentityTab
            ? (brandingState.sectionError == null
                  ? null
                  : l10n.adminBrandingSaveError)
            : (supportLinksState.sectionError == null
                  ? null
                  : l10n.adminSupportLinksSaveError),
        retryLabel: l10n.retry,
        onRetry: isIdentityTab
            ? brandingNotifier.load
            : supportLinksNotifier.load,
        onRefresh: isIdentityTab
            ? brandingNotifier.load
            : supportLinksNotifier.load,
        slivers: [
          SliverToBoxAdapter(
            child: TabBar(
              controller: _tabController,
              tabs: [
                Tab(text: l10n.adminBrandingIdentitySection),
                Tab(text: l10n.adminSupportLinksTitle),
              ],
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: HoomiOneUi.sectionSpacing),
          ),
          if (isIdentityTab)
            ...brandingState.branding.when(
              loading: () => const [
                SliverFillRemaining(hasScrollBody: false, child: LoadingView()),
              ],
              error: (_, __) => [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: ErrorView(
                    message: l10n.adminBrandingLoadError,
                    retryLabel: l10n.retry,
                    onRetry: brandingNotifier.load,
                  ),
                ),
              ],
              data: (settings) => [
                SliverToBoxAdapter(
                  child: _buildIdentityForm(context, brandingState, settings),
                ),
              ],
            )
          else
            ...supportLinksState.isLoading && !_didInitializeHelpLinks
                ? const [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: LoadingView(),
                    ),
                  ]
                : supportLinksState.sectionError != null &&
                      !_didInitializeHelpLinks &&
                      supportLinksState.supportLinks.isEmpty
                ? [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: ErrorView(
                        message: l10n.adminSupportLinksLoadError,
                        retryLabel: l10n.retry,
                        onRetry: supportLinksNotifier.load,
                      ),
                    ),
                  ]
                : [
                    SliverToBoxAdapter(
                      child: _buildLinksForm(
                        context,
                        supportLinksState,
                        supportLinksNotifier,
                      ),
                    ),
                  ],
        ],
      ),
    );
  }

  // --- Tab 1: Identity Form ---
  Widget _buildIdentityForm(
    BuildContext context,
    BrandingState state,
    BrandingSettings settings,
  ) {
    final l10n = AppLocalizations.of(context)!;

    return Form(
      key: _identityFormKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        children: [
          HoomiOneUiFormSection(
            title: l10n.adminBrandingIdentitySection,
            description: l10n.adminBrandingIdentityDescription,
            focus: true,
            child: TextFormField(
              controller: _appNameController,
              enabled: !state.isSubmitting,
              decoration: InputDecoration(labelText: l10n.adminAppName),
              validator: (value) => value == null || value.trim().isEmpty
                  ? l10n.requiredFieldError
                  : null,
              textInputAction: TextInputAction.next,
            ),
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),
          HoomiOneUiFormSection(
            title: l10n.adminSupportLinksTitle,
            description: l10n.adminBrandingLinksDescription,
            child: Column(
              children: [
                TextFormField(
                  controller: _supportUrlController,
                  enabled: !state.isSubmitting,
                  decoration: InputDecoration(labelText: l10n.adminSupportUrl),
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.next,
                  validator: (value) => _validateOptionalUrl(value, l10n),
                ),
                const SizedBox(height: HoomiOneUi.internalPadding),
                TextFormField(
                  controller: _privacyUrlController,
                  enabled: !state.isSubmitting,
                  decoration: InputDecoration(labelText: l10n.adminPrivacyUrl),
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.done,
                  validator: (value) => _validateOptionalUrl(value, l10n),
                  onFieldSubmitted: (_) =>
                      state.isSubmitting ? null : _saveIdentity(),
                ),
              ],
            ),
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),
          HoomiOneUiFormSection(
            title: l10n.adminBrandingLogoSection,
            description: l10n.adminBrandingLogoDescription,
            child: _buildLogoSection(context, state, settings),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoSection(
    BuildContext context,
    BrandingState state,
    BrandingSettings settings,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final hasPendingLogo = state.pendingLogoPath != null;
    final hasRemoteLogo = settings.logoUrl?.isNotEmpty ?? false;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Semantics(
            image: hasRemoteLogo,
            label: l10n.adminBrandingLogoSemanticLabel,
            child: SizedBox.square(
              dimension: 128,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(
                  HoomiOneUi.mediumGridRadius,
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                  ),
                  child: hasPendingLogo
                      ? (state.pendingLogoPath!.startsWith('/')
                            ? Image.file(
                                File(state.pendingLogoPath!),
                                fit: BoxFit.contain,
                              )
                            : Icon(
                                Icons.image_outlined,
                                size: 48,
                                color: colorScheme.primary,
                              ))
                      : hasRemoteLogo
                      ? Image.network(
                          settings.logoUrl!,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => Icon(
                            Icons.broken_image_outlined,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        )
                      : Icon(
                          Icons.image_outlined,
                          size: 48,
                          color: colorScheme.onSurfaceVariant,
                        ),
                ),
              ),
            ),
          ),
        ),
        if (hasPendingLogo) ...[
          const SizedBox(height: HoomiOneUi.internalPadding),
          Text(
            l10n.adminBrandingLogoReady,
            textAlign: TextAlign.center,
            style: HoomiOneUi.subList(
              context,
            )?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
        ],
        const SizedBox(height: HoomiOneUi.sectionSpacing),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: HoomiOneUi.internalPadding,
          runSpacing: HoomiOneUi.internalPadding,
          children: [
            OutlinedButton.icon(
              icon: const Icon(Icons.upload_outlined),
              label: Text(l10n.adminUploadLogo),
              onPressed: state.isSubmitting ? null : _pickLogo,
            ),
            if (hasRemoteLogo || hasPendingLogo)
              TextButton.icon(
                icon: const Icon(Icons.delete_outline),
                label: Text(l10n.adminDeleteLogo),
                style: TextButton.styleFrom(foregroundColor: colorScheme.error),
                onPressed: state.isSubmitting
                    ? null
                    : () => _confirmDeleteLogo(context),
              ),
          ],
        ),
      ],
    );
  }

  Future<void> _pickLogo() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
    );
    if (!mounted || result == null) return;
    final path = result.files.single.path;
    if (path == null) {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.adminFileUploadUnavailable)));
      return;
    }
    ref.read(brandingControllerProvider.notifier).pickLogo(path);
  }

  Future<void> _confirmDeleteLogo(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.image_not_supported_outlined,
        title: l10n.adminDeleteLogoTitle,
        description: l10n.adminDeleteLogoBody,
        destructiveLabel: l10n.adminDeleteLogo,
        keepLabel: l10n.cancel,
        onConfirm: () =>
            ref.read(brandingControllerProvider.notifier).deleteLogo(),
      ),
    );
  }

  Future<void> _saveIdentity() async {
    final formState = _identityFormKey.currentState;
    if (formState == null || !formState.validate()) return;
    await ref
        .read(brandingControllerProvider.notifier)
        .save(
          BrandingInput(
            appName: _appNameController.text.trim(),
            supportUrl: _supportUrlController.text.trim(),
            privacyUrl: _privacyUrlController.text.trim(),
          ),
        );
  }

  String? _validateOptionalUrl(String? value, AppLocalizations l10n) {
    final normalized = value?.trim() ?? '';
    if (normalized.isEmpty) return null;
    final uri = Uri.tryParse(normalized);
    if (uri == null ||
        (!uri.isScheme('http') && !uri.isScheme('https')) ||
        uri.host.isEmpty) {
      return l10n.validHttpsUrlError;
    }
    return null;
  }

  // --- Tab 2: Support & Help Links Form ---
  Widget _buildLinksForm(
    BuildContext context,
    AdminSupportLinksState state,
    AdminSupportLinksController notifier,
  ) {
    final l10n = AppLocalizations.of(context)!;

    return Form(
      key: _linksFormKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        children: [
          HoomiOneUiFormSection(
            title: l10n.adminHelpLinksSection,
            description: l10n.adminHelpLinksDescription,
            focus: true,
            child: Column(
              children: [
                _urlField(
                  controller: _documentationController,
                  label: l10n.adminDocumentationUrl,
                  onChanged: notifier.setDocsUrl,
                  isRequired: false,
                ),
                const SizedBox(height: HoomiOneUi.internalPadding),
                _urlField(
                  controller: _bugController,
                  label: l10n.adminReportBugUrl,
                  onChanged: notifier.setBugUrl,
                  isRequired: false,
                ),
                const SizedBox(height: HoomiOneUi.internalPadding),
                _urlField(
                  controller: _featureController,
                  label: l10n.adminRequestFeatureUrl,
                  onChanged: notifier.setFeatureUrl,
                  isRequired: false,
                ),
              ],
            ),
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),
          HoomiOneUiFormSection(
            title: l10n.adminSupportLinksTitle,
            description: l10n.adminSupportLinksDescription,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (state.supportLinks.isEmpty)
                  Text(
                    l10n.adminSupportLinksEmpty,
                    style: HoomiOneUi.body(context)?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                for (
                  var index = 0;
                  index < state.supportLinks.length;
                  index++
                ) ...[
                  _buildSupportLinkItem(context, index, state, notifier),
                  if (index != state.supportLinks.length - 1)
                    const SizedBox(height: HoomiOneUi.internalPadding),
                ],
                const SizedBox(height: HoomiOneUi.internalPadding),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.add),
                    label: Text(l10n.adminAddSupportLink),
                    onPressed: state.isSaving ? null : notifier.addSupportLink,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSupportLinkItem(
    BuildContext context,
    int index,
    AdminSupportLinksState state,
    AdminSupportLinksController notifier,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final link = state.supportLinks[index];

    return HoomiOneUiInteractionBlock(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stack =
              constraints.maxWidth < 720 || HoomiOneUi.isLargeText(context);
          final labelField = TextFormField(
            controller: _linkLabelControllers[index],
            enabled: !state.isSaving,
            decoration: InputDecoration(labelText: l10n.adminLinkLabel),
            textInputAction: TextInputAction.next,
            validator: (value) => value == null || value.trim().isEmpty
                ? l10n.requiredFieldError
                : null,
            onChanged: (value) =>
                notifier.updateSupportLink(index, link.copyWith(label: value)),
          );
          final urlField = _urlField(
            controller: _linkUrlControllers[index],
            label: l10n.adminLinkUrl,
            onChanged: (value) =>
                notifier.updateSupportLink(index, link.copyWith(url: value)),
            isRequired: true,
            enabled: !state.isSaving,
          );
          final controls = Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: DropdownButtonFormField<String>(
                  initialValue: _iconOptions.contains(link.icon)
                      ? link.icon
                      : 'link',
                  decoration: InputDecoration(labelText: l10n.adminLinkIcon),
                  items: _iconOptions
                      .map(
                        (value) => DropdownMenuItem(
                          value: value,
                          child: Text(_iconLabel(value, l10n)),
                        ),
                      )
                      .toList(),
                  onChanged: state.isSaving
                      ? null
                      : (value) {
                          if (value != null) {
                            notifier.updateSupportLink(
                              index,
                              link.copyWith(icon: value),
                            );
                          }
                        },
                ),
              ),
              IconButton(
                icon: const Icon(Icons.remove_circle_outline),
                tooltip: l10n.adminRemoveSupportLink,
                onPressed: state.isSaving
                    ? null
                    : () => notifier.removeSupportLink(index),
              ),
            ],
          );

          if (stack) {
            return Column(
              children: [
                labelField,
                const SizedBox(height: HoomiOneUi.internalPadding),
                urlField,
                const SizedBox(height: HoomiOneUi.internalPadding),
                controls,
              ],
            );
          }
          return Row(
            children: [
              Expanded(child: labelField),
              const SizedBox(width: HoomiOneUi.internalPadding),
              Expanded(child: urlField),
              const SizedBox(width: HoomiOneUi.internalPadding),
              SizedBox(width: 220, child: controls),
            ],
          );
        },
      ),
    );
  }

  Widget _urlField({
    required TextEditingController controller,
    required String label,
    required ValueChanged<String> onChanged,
    required bool isRequired,
    bool enabled = true,
  }) {
    final l10n = AppLocalizations.of(context)!;
    return TextFormField(
      controller: controller,
      enabled: enabled,
      decoration: InputDecoration(labelText: label),
      keyboardType: TextInputType.url,
      textInputAction: TextInputAction.next,
      onChanged: onChanged,
      validator: (value) {
        final normalized = value?.trim() ?? '';
        if (normalized.isEmpty) {
          return isRequired ? l10n.requiredFieldError : null;
        }
        final uri = Uri.tryParse(normalized);
        return uri != null &&
                uri.host.isNotEmpty &&
                (uri.isScheme('http') || uri.isScheme('https'))
            ? null
            : l10n.validHttpsUrlError;
      },
    );
  }

  Future<void> _saveLinks() async {
    final formState = _linksFormKey.currentState;
    if (formState == null || !formState.validate()) return;
    final notifier = ref.read(adminSupportLinksControllerProvider.notifier);
    await notifier.save();
    if (!mounted) return;
    final state = ref.read(adminSupportLinksControllerProvider);
    if (state.sectionError == null) {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.adminSupportLinksSaved)));
    }
  }

  String _iconLabel(String value, AppLocalizations l10n) => switch (value) {
    'coffee' => l10n.adminSupportIconCoffee,
    'heart' => l10n.adminSupportIconHeart,
    'star' => l10n.adminSupportIconStar,
    'github' => l10n.adminSupportIconGithub,
    'paypal' => l10n.adminSupportIconPaypal,
    _ => l10n.adminSupportIconLink,
  };
}
