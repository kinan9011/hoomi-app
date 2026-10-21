import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/landing_page_controller.dart';
import '../models/admin_models.dart';
import 'widgets/admin_form_helpers.dart';
import 'widgets/admin_section_body.dart';

const _modeVisual = 'visual';
const _modeCode = 'code';

/// Mirrors the backend's 512 KB limit on the stored document.
const _maxHtmlLength = 500000;

class AdminLandingPageScreen extends ConsumerStatefulWidget {
  const AdminLandingPageScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  ConsumerState<AdminLandingPageScreen> createState() =>
      _AdminLandingPageScreenState();
}

class _AdminLandingPageScreenState
    extends ConsumerState<AdminLandingPageScreen> {
  final _formKey = GlobalKey<FormState>();
  final _htmlController = TextEditingController();
  String _mode = _modeVisual;
  LandingPageContent? _saved;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _htmlController.addListener(_onEdited);
    ref.listenManual(
      landingPageControllerProvider.select((s) => s.content.valueOrNull),
      (_, next) => _apply(next),
      fireImmediately: true,
    );
    _ready = true;
  }

  @override
  void dispose() {
    _htmlController.dispose();
    super.dispose();
  }

  void _onEdited() {
    if (_ready && mounted) setState(() {});
  }

  /// Applies server content (initial load, refresh or the sanitized result
  /// of a save) to the form.
  void _apply(LandingPageContent? content) {
    if (content == null) return;
    _saved = content;
    _mode = content.mode == _modeCode ? _modeCode : _modeVisual;
    _htmlController.text = content.customHtml;
    if (_ready && mounted) setState(() {});
  }

  bool get _dirty {
    final saved = _saved;
    if (saved == null) return false;
    final savedMode = saved.mode == _modeCode ? _modeCode : _modeVisual;
    return _mode != savedMode || _htmlController.text != saved.customHtml;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(landingPageControllerProvider);
    final notifier = ref.read(landingPageControllerProvider.notifier);
    final dirty = _dirty;

    return AdminUnsavedGuard(
      dirty: dirty,
      child: Scaffold(
        // appBar: widget.showAppBar ? _buildAppBar(context) : null,
        bottomNavigationBar: state.content.hasValue
            ? AdminSaveBar(
                dirty: dirty,
                saving: state.isSubmitting,
                onSave: _save,
                onDiscard: () => _apply(_saved),
              )
            : null,
        body: AdminSectionBody(
          title: l10n.adminLandingPageTitle,
          subtitle: l10n.adminLandingPageSubtitle,
          maxWidth: 720,
          errorMessage: state.sectionError == null
              ? null
              : adminErrorText(
                  l10n,
                  state.sectionError,
                  l10n.adminLandingPageSaveError,
                ),
          retryLabel: l10n.retry,
          onRetry: _save,
          onRefresh: () => _refresh(notifier),
          slivers: state.content.when(
            loading: () => const [
              SliverFillRemaining(hasScrollBody: false, child: LoadingView()),
            ],
            error: (_, _) => [
              SliverFillRemaining(
                hasScrollBody: false,
                child: ErrorView(
                  message: l10n.adminLandingPageLoadError,
                  retryLabel: l10n.retry,
                  onRetry: notifier.load,
                ),
              ),
            ],
            data: (_) => [
              SliverToBoxAdapter(child: _buildForm(context, state)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForm(BuildContext context, LandingPageState state) {
    final l10n = AppLocalizations.of(context)!;
    final isCode = _mode == _modeCode;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HoomiOneUiFormSection(
            title: l10n.adminLandingPageModeLabel,
            description: l10n.adminLandingPageModeDescription,
            focus: true,
            child: Column(
              children: [
                AdminChoiceRow(
                  title: l10n.adminLandingPageModeVisual,
                  subtitle: l10n.adminLandingPageVisualHelper,
                  selected: _mode == _modeVisual,
                  onTap: state.isSubmitting
                      ? null
                      : () => setState(() => _mode = _modeVisual),
                ),
                AdminChoiceRow(
                  divider: true,
                  title: l10n.adminLandingPageModeCode,
                  subtitle: l10n.adminLandingPageHtmlHelper,
                  selected: _mode == _modeCode,
                  onTap: state.isSubmitting
                      ? null
                      : () => setState(() => _mode = _modeCode),
                ),
              ],
            ),
          ),
          if (isCode) ...[
            const SizedBox(height: HoomiOneUi.sectionSpacing),
            HoomiOneUiFormSection(
              title: l10n.adminLandingPageHtmlLabel,
              description: l10n.adminLandingPageSanitizedNote,
              child: TextFormField(
                controller: _htmlController,
                enabled: !state.isSubmitting,
                decoration: InputDecoration(
                  labelText: l10n.adminLandingPageHtmlLabel,
                  alignLabelWithHint: true,
                  hintText: '<section>…</section>',
                ),
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontFamilyFallback: const ['Courier New', 'Menlo'],
                  fontSize: 14,
                  height: 1.5,
                  color: context.glass.ink,
                ),
                minLines: 12,
                maxLines: 24,
                maxLength: _maxHtmlLength,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
                autocorrect: false,
                enableSuggestions: false,
                textDirection: TextDirection.ltr,
                validator: (value) => value == null || value.trim().isEmpty
                    ? l10n.requiredFieldError
                    : null,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _save() async {
    if (!_dirty) return;
    final formState = _formKey.currentState;
    if (_mode == _modeCode && (formState == null || !formState.validate())) {
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    FocusScope.of(context).unfocus();
    final saved = await ref
        .read(landingPageControllerProvider.notifier)
        .save(mode: _mode, customHtml: _htmlController.text);
    if (saved != null && mounted) {
      showAdminSnack(context, l10n.adminLandingPageSaved);
    }
  }

  Future<void> _refresh(LandingPageController notifier) async {
    if (_dirty && !await confirmAdminDiscard(context)) return;
    await notifier.load();
  }
}
