import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/admin_support_links_controller.dart';
import '../controllers/branding_controller.dart';
import '../models/admin_models.dart';
import 'widgets/admin_form_helpers.dart';
import 'widgets/admin_section_body.dart';

/// Logo formats the backend accepts (magic-byte checked server-side).
const _logoExtensions = ['png', 'jpg', 'jpeg', 'webp'];

/// Narrowest width at which a support link's label and URL sit side by side.
const _linkRowBreakpoint = 560.0;

class AdminBrandingScreen extends ConsumerStatefulWidget {
  const AdminBrandingScreen({
    super.key,
    this.initialTab = 0,
    // this.showAppBar = true,
  });

  /// 0 = identity (name + logo), 1 = help and support links.
  final int initialTab;
  // final bool showAppBar;

  @override
  ConsumerState<AdminBrandingScreen> createState() =>
      _AdminBrandingScreenState();
}

class _AdminBrandingScreenState extends ConsumerState<AdminBrandingScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  // Identity
  final _identityFormKey = GlobalKey<FormState>();
  final _appNameController = TextEditingController();
  String _savedAppName = '';

  // Help & support links
  final _linksFormKey = GlobalKey<FormState>();
  final _documentationController = TextEditingController();
  final _bugController = TextEditingController();
  final _featureController = TextEditingController();
  final List<TextEditingController> _linkLabelControllers = [];
  final List<TextEditingController> _linkUrlControllers = [];
  int _linksGeneration = -1;
  bool _ready = false;

  static const _iconOptions = [
    'link',
    'coffee',
    'heart',
    'star',
    'github',
    'paypal',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.initialTab.clamp(0, 1),
    )..addListener(_onTabChanged);
    _appNameController.addListener(_onIdentityEdited);

    // Text controllers are synced outside build: writing `.text` during build
    // would rebuild mounted fields mid-frame.
    ref.listenManual(
      brandingControllerProvider.select((s) => s.branding.value?.appName),
      (_, next) => _applyAppName(next),
      fireImmediately: true,
    );
    ref.listenManual(
      adminSupportLinksControllerProvider,
      (_, next) => _syncLinkControllers(next),
      fireImmediately: true,
    );
    _ready = true;
  }

  @override
  void dispose() {
    _tabController
      ..removeListener(_onTabChanged)
      ..dispose();
    _appNameController.dispose();
    _documentationController.dispose();
    _bugController.dispose();
    _featureController.dispose();
    for (final c in [..._linkLabelControllers, ..._linkUrlControllers]) {
      c.dispose();
    }
    super.dispose();
  }

  void _onTabChanged() {
    if (mounted && !_tabController.indexIsChanging) setState(() {});
  }

  void _onIdentityEdited() {
    if (_ready && mounted) setState(() {});
  }

  void _applyAppName(String? name) {
    if (name == null) return;
    final wasDirty = _appNameController.text.trim() != _savedAppName;
    _savedAppName = name;
    if (!wasDirty || _appNameController.text.trim() == name) {
      _appNameController.text = name;
    }
  }

  void _syncLinkControllers(AdminSupportLinksState state) {
    if (state.generation == _linksGeneration) return;
    _linksGeneration = state.generation;
    _documentationController.text = state.docsUrl;
    _bugController.text = state.bugUrl;
    _featureController.text = state.featureUrl;
    for (final c in [..._linkLabelControllers, ..._linkUrlControllers]) {
      c.dispose();
    }
    _linkLabelControllers
      ..clear()
      ..addAll(
        state.supportLinks.map((l) => TextEditingController(text: l.label)),
      );
    _linkUrlControllers
      ..clear()
      ..addAll(
        state.supportLinks.map((l) => TextEditingController(text: l.url)),
      );
    if (_ready && mounted) setState(() {});
  }

  bool _identityDirty(BrandingState state) =>
      state.branding.hasValue &&
      (_appNameController.text.trim() != _savedAppName ||
          state.pendingLogo != null);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final branding = ref.watch(brandingControllerProvider);
    final links = ref.watch(adminSupportLinksControllerProvider);
    final isIdentityTab = _tabController.index == 0;
    final identityDirty = _identityDirty(branding);
    final linksDirty = links.isDirty;

    final Widget? saveBar;
    if (isIdentityTab) {
      saveBar = branding.branding.hasValue
          ? AdminSaveBar(
              dirty: identityDirty,
              saving: branding.isSubmitting,
              onSave: _saveIdentity,
              onDiscard: _discardIdentity,
            )
          : null;
    } else {
      saveBar = links.loadFailed || (links.isLoading && links.saved == null)
          ? null
          : AdminSaveBar(
              dirty: linksDirty,
              saving: links.isSaving,
              onSave: _saveLinks,
              onDiscard: _discardLinks,
            );
    }

    final error = isIdentityTab ? branding.sectionError : links.sectionError;
    final showBanner =
        error != null &&
        (isIdentityTab ? branding.branding.hasValue : !links.loadFailed);

    return AdminUnsavedGuard(
      dirty: identityDirty || linksDirty,
      child: Scaffold(
        // appBar: widget.showAppBar ? _buildAppBar(context) : null,
        bottomNavigationBar: saveBar,
        body: AdminSectionBody(
          title: l10n.adminBrandingTitle,
          subtitle: l10n.adminBrandingSubtitle,
          maxWidth: 720,
          errorMessage: showBanner
              ? adminErrorText(
                  l10n,
                  error,
                  isIdentityTab
                      ? l10n.adminBrandingSaveError
                      : l10n.adminSupportLinksSaveError,
                )
              : null,
          retryLabel: l10n.retry,
          onRetry: isIdentityTab
              ? (identityDirty ? _saveIdentity : _reloadIdentity)
              : (linksDirty ? _saveLinks : _reloadLinks),
          onRefresh: isIdentityTab ? _refreshIdentity : _refreshLinks,
          slivers: [
            SliverToBoxAdapter(
              child: TabBar(
                controller: _tabController,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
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
              ...branding.branding.when(
                skipLoadingOnRefresh: true,
                loading: () => const [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: LoadingView(),
                  ),
                ],
                error: (_, _) => [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: ErrorView(
                      message: l10n.adminBrandingLoadError,
                      retryLabel: l10n.retry,
                      onRetry: _reloadIdentity,
                    ),
                  ),
                ],
                data: (settings) => [
                  SliverToBoxAdapter(
                    child: _buildIdentityForm(context, branding, settings),
                  ),
                ],
              )
            else if (links.loadFailed)
              SliverFillRemaining(
                hasScrollBody: false,
                child: ErrorView(
                  message: l10n.adminSupportLinksLoadError,
                  retryLabel: l10n.retry,
                  onRetry: _reloadLinks,
                ),
              )
            else if (links.isLoading && links.saved == null)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: LoadingView(),
              )
            else
              SliverToBoxAdapter(child: _buildLinksForm(context, links)),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Identity tab
  // ---------------------------------------------------------------------------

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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HoomiOneUiFormSection(
            title: l10n.adminBrandingIdentitySection,
            description: l10n.adminBrandingIdentityDescription,
            focus: true,
            child: TextFormField(
              controller: _appNameController,
              enabled: !state.isBusy,
              maxLength: 100,
              decoration: InputDecoration(
                labelText: l10n.adminAppName,
                counterText: '',
              ),
              textInputAction: TextInputAction.done,
              validator: (value) => value == null || value.trim().isEmpty
                  ? l10n.requiredFieldError
                  : null,
              onFieldSubmitted: (_) => _saveIdentity(),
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
    final pending = state.pendingLogo;
    final Uint8List? shown = pending?.bytes ?? state.logoBytes;
    final hasLogo = pending != null || settings.hasCustomLogo;

    final preview = Semantics(
      image: true,
      label: l10n.adminBrandingLogoSemanticLabel,
      child: ExcludeSemantics(
        child: Container(
          width: 112,
          height: 112,
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(HoomiOneUi.mediumGridRadius),
            border: Border.all(color: colorScheme.outlineVariant),
          ),
          clipBehavior: Clip.antiAlias,
          padding: const EdgeInsets.all(12),
          child: shown != null
              ? Image.memory(
                  shown,
                  fit: BoxFit.contain,
                  gaplessPlayback: true,
                  errorBuilder: (_, _, _) => Icon(
                    Icons.broken_image_outlined,
                    color: colorScheme.onSurfaceVariant,
                  ),
                )
              : Icon(
                  Icons.image_outlined,
                  size: 40,
                  color: colorScheme.onSurfaceVariant,
                ),
        ),
      ),
    );

    final actions = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        OutlinedButton.icon(
          icon: const Icon(Icons.upload_outlined),
          label: Text(hasLogo ? l10n.adminReplaceLogo : l10n.adminUploadLogo),
          onPressed: state.isBusy ? null : _pickLogo,
        ),
        if (hasLogo)
          TextButton.icon(
            icon: state.isDeletingLogo
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.delete_outline),
            label: Text(
              pending != null ? l10n.adminDiscard : l10n.adminDeleteLogo,
            ),
            style: TextButton.styleFrom(foregroundColor: colorScheme.error),
            onPressed: state.isBusy ? null : _removeLogo,
          ),
      ],
    );

    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          pending != null
              ? l10n.adminBrandingLogoReady
              : l10n.adminBrandingLogoFormats,
          style: HoomiOneUi.subList(
            context,
          )?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        actions,
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 420 || HoomiOneUi.isLargeText(context)) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [preview, const SizedBox(height: 16), info],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            preview,
            const SizedBox(width: HoomiOneUi.sectionSpacing),
            Expanded(child: info),
          ],
        );
      },
    );
  }

  Future<void> _pickLogo() async {
    final l10n = AppLocalizations.of(context)!;
    final FilePickerResult? result;
    try {
      result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: _logoExtensions,
        withData: true,
      );
    } catch (_) {
      if (mounted) showAdminSnack(context, l10n.adminFileUploadUnavailable);
      return;
    }
    if (!mounted || result == null || result.files.isEmpty) return;
    final file = result.files.single;
    final bytes = file.bytes;
    final ext = file.extension?.toLowerCase() ?? '';
    if (bytes == null) {
      showAdminSnack(context, l10n.adminFileUploadUnavailable);
      return;
    }
    if (!_logoExtensions.contains(ext)) {
      showAdminSnack(context, l10n.adminBrandingLogoFormats);
      return;
    }
    ref.read(brandingControllerProvider.notifier).pickLogo(bytes, file.name);
  }

  Future<void> _removeLogo() async {
    final l10n = AppLocalizations.of(context)!;
    final notifier = ref.read(brandingControllerProvider.notifier);
    final state = ref.read(brandingControllerProvider);
    if (state.pendingLogo != null) {
      notifier.clearPendingLogo();
      return;
    }
    final confirmed = await confirmAdminDanger(
      context,
      title: l10n.adminDeleteLogoTitle,
      body: l10n.adminDeleteLogoBody,
      action: l10n.adminDeleteLogo,
      icon: Icons.image_not_supported_outlined,
    );
    if (!confirmed || !mounted) return;
    final ok = await notifier.deleteLogo();
    if (ok && mounted) showAdminSnack(context, l10n.adminBrandingLogoRemoved);
  }

  Future<void> _saveIdentity() async {
    final formState = _identityFormKey.currentState;
    if (formState == null || !formState.validate()) return;
    final l10n = AppLocalizations.of(context)!;
    FocusScope.of(context).unfocus();
    final ok = await ref
        .read(brandingControllerProvider.notifier)
        .save(BrandingInput(appName: _appNameController.text.trim()));
    if (!mounted || !ok) return;
    _savedAppName = _appNameController.text.trim();
    showAdminSnack(context, l10n.adminBrandingSaved);
    setState(() {});
  }

  void _discardIdentity() {
    _appNameController.text = _savedAppName;
    ref.read(brandingControllerProvider.notifier).clearPendingLogo();
  }

  Future<void> _reloadIdentity() =>
      ref.read(brandingControllerProvider.notifier).load();

  Future<void> _refreshIdentity() async {
    if (_identityDirty(ref.read(brandingControllerProvider)) &&
        !await confirmAdminDiscard(context)) {
      return;
    }
    if (!mounted) return;
    _discardIdentity();
    await _reloadIdentity();
  }

  // ---------------------------------------------------------------------------
  // Help & support links tab
  // ---------------------------------------------------------------------------

  Widget _buildLinksForm(BuildContext context, AdminSupportLinksState state) {
    final l10n = AppLocalizations.of(context)!;
    final notifier = ref.read(adminSupportLinksControllerProvider.notifier);
    final enabled = !state.isSaving;

    return Form(
      key: _linksFormKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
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
                  icon: Icons.menu_book_outlined,
                  enabled: enabled,
                  onChanged: notifier.setDocsUrl,
                ),
                const SizedBox(height: HoomiOneUi.internalPadding),
                _urlField(
                  controller: _bugController,
                  label: l10n.adminReportBugUrl,
                  icon: Icons.bug_report_outlined,
                  enabled: enabled,
                  onChanged: notifier.setBugUrl,
                ),
                const SizedBox(height: HoomiOneUi.internalPadding),
                _urlField(
                  controller: _featureController,
                  label: l10n.adminRequestFeatureUrl,
                  icon: Icons.lightbulb_outline,
                  enabled: enabled,
                  onChanged: notifier.setFeatureUrl,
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
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      l10n.adminSupportLinksEmpty,
                      style: HoomiOneUi.body(context)?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                for (
                  var index = 0;
                  index < state.supportLinks.length &&
                      index < _linkLabelControllers.length;
                  index++
                ) ...[
                  _buildSupportLinkItem(context, index, state),
                  const SizedBox(height: 12),
                ],
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.add),
                    label: Text(l10n.adminAddSupportLink),
                    onPressed: enabled ? _addLink : null,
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
  ) {
    final l10n = AppLocalizations.of(context)!;
    final notifier = ref.read(adminSupportLinksControllerProvider.notifier);
    final link = state.supportLinks[index];
    final enabled = !state.isSaving;

    final labelField = TextFormField(
      controller: _linkLabelControllers[index],
      enabled: enabled,
      decoration: InputDecoration(labelText: l10n.adminLinkLabel),
      textInputAction: TextInputAction.next,
      validator: (value) {
        final url = _linkUrlControllers[index].text.trim();
        return (value ?? '').trim().isEmpty && url.isNotEmpty
            ? l10n.requiredFieldError
            : null;
      },
      onChanged: (value) {
        final current = ref.read(adminSupportLinksControllerProvider);
        if (index < current.supportLinks.length) {
          notifier.updateSupportLink(
            index,
            current.supportLinks[index].copyWith(label: value),
          );
        }
      },
    );
    final urlField = _urlField(
      controller: _linkUrlControllers[index],
      label: l10n.adminLinkUrl,
      enabled: enabled,
      required: _linkLabelControllers[index].text.trim().isNotEmpty,
      onChanged: (value) {
        final current = ref.read(adminSupportLinksControllerProvider);
        if (index < current.supportLinks.length) {
          notifier.updateSupportLink(
            index,
            current.supportLinks[index].copyWith(url: value),
          );
        }
      },
    );
    final iconField = DropdownButtonFormField<String>(
      initialValue: _iconOptions.contains(link.icon) ? link.icon : 'link',
      isExpanded: true,
      decoration: InputDecoration(labelText: l10n.adminLinkIcon),
      items: [
        for (final value in _iconOptions)
          DropdownMenuItem(
            value: value,
            child: Row(
              children: [
                Icon(_iconFor(value), size: 20),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    _iconLabel(value, l10n),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
      ],
      onChanged: enabled
          ? (value) {
              if (value == null) return;
              final current = ref.read(adminSupportLinksControllerProvider);
              if (index < current.supportLinks.length) {
                notifier.updateSupportLink(
                  index,
                  current.supportLinks[index].copyWith(icon: value),
                );
              }
            }
          : null,
    );

    return HoomiOneUiInteractionBlock(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    l10n.adminSupportLinkNumber(index + 1),
                    style: HoomiOneUi.mainList(context),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: l10n.adminRemoveSupportLink,
                onPressed: enabled ? () => _removeLink(index) : null,
              ),
            ],
          ),
          const SizedBox(height: 8),
          LayoutBuilder(
            builder: (context, constraints) {
              final stack =
                  constraints.maxWidth < _linkRowBreakpoint ||
                  HoomiOneUi.isLargeText(context);
              if (stack) {
                return Column(
                  children: [
                    labelField,
                    const SizedBox(height: 12),
                    urlField,
                    const SizedBox(height: 12),
                    iconField,
                  ],
                );
              }
              return Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 2, child: labelField),
                      const SizedBox(width: 12),
                      Expanded(flex: 3, child: urlField),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: SizedBox(width: 240, child: iconField),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _urlField({
    required TextEditingController controller,
    required String label,
    required ValueChanged<String> onChanged,
    required bool enabled,
    bool required = false,
    IconData? icon,
  }) {
    final l10n = AppLocalizations.of(context)!;
    return TextFormField(
      controller: controller,
      enabled: enabled,
      decoration: InputDecoration(
        labelText: label,
        hintText: 'https://',
        prefixIcon: icon == null ? null : Icon(icon),
      ),
      keyboardType: TextInputType.url,
      autocorrect: false,
      textInputAction: TextInputAction.next,
      onChanged: onChanged,
      validator: (value) => validateAdminUrl(value, l10n, required: required),
    );
  }

  void _addLink() {
    _linkLabelControllers.add(TextEditingController());
    _linkUrlControllers.add(TextEditingController());
    ref.read(adminSupportLinksControllerProvider.notifier).addSupportLink();
  }

  void _removeLink(int index) {
    // Drop the controllers at the same index so the remaining fields keep
    // their own text.
    _linkLabelControllers.removeAt(index).dispose();
    _linkUrlControllers.removeAt(index).dispose();
    ref
        .read(adminSupportLinksControllerProvider.notifier)
        .removeSupportLink(index);
  }

  Future<void> _saveLinks() async {
    final formState = _linksFormKey.currentState;
    if (formState == null || !formState.validate()) return;
    final l10n = AppLocalizations.of(context)!;
    FocusScope.of(context).unfocus();
    final ok = await ref
        .read(adminSupportLinksControllerProvider.notifier)
        .save();
    if (ok && mounted) showAdminSnack(context, l10n.adminSupportLinksSaved);
  }

  void _discardLinks() =>
      ref.read(adminSupportLinksControllerProvider.notifier).discard();

  Future<void> _reloadLinks() =>
      ref.read(adminSupportLinksControllerProvider.notifier).load();

  Future<void> _refreshLinks() async {
    if (ref.read(adminSupportLinksControllerProvider).isDirty &&
        !await confirmAdminDiscard(context)) {
      return;
    }
    if (mounted) await _reloadLinks();
  }

  IconData _iconFor(String value) => switch (value) {
    'coffee' => Icons.coffee_outlined,
    'heart' => Icons.favorite_border,
    'star' => Icons.star_border,
    'github' => Icons.code,
    'paypal' => Icons.payments_outlined,
    _ => Icons.link,
  };

  String _iconLabel(String value, AppLocalizations l10n) => switch (value) {
    'coffee' => l10n.adminSupportIconCoffee,
    'heart' => l10n.adminSupportIconHeart,
    'star' => l10n.adminSupportIconStar,
    'github' => l10n.adminSupportIconGithub,
    'paypal' => l10n.adminSupportIconPaypal,
    _ => l10n.adminSupportIconLink,
  };
}
