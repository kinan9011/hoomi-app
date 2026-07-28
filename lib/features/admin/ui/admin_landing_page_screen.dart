import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/landing_page_controller.dart';
import '../models/admin_models.dart';
import 'widgets/admin_section_body.dart';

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
  bool _didInitialize = false;

  @override
  void dispose() {
    _htmlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(landingPageControllerProvider);
    final notifier = ref.read(landingPageControllerProvider.notifier);

    ref.listen(landingPageControllerProvider.select((value) => value.content), (
      previous,
      next,
    ) {
      next.whenData(_initializeController);
    });
    state.content.whenData(_initializeController);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || !mounted) return;
        final original = state.content.value?.customHtml ?? '';
        if (_htmlController.text == original) {
          Navigator.of(context).pop();
          return;
        }
        final discard = await _confirmDiscard(context);
        if (discard == true && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        // appBar: widget.showAppBar ? _buildAppBar(context) : null,
        // When optional app bar support is enabled, do not duplicate the save
        // action provided by this input-related bottom action bar.
        bottomNavigationBar: state.content.hasValue
            ? HoomiOneUiBottomActionBar(
                child: FilledButton(
                  onPressed: state.isSubmitting ? null : _save,
                  child: state.isSubmitting
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l10n.adminSaveChanges),
                ),
              )
            : null,
        body: AdminSectionBody(
          title: l10n.adminLandingPageTitle,
          subtitle: l10n.adminLandingPageSubtitle,
          maxWidth: HoomiOneUi.formMaxContentWidth,
          errorMessage: state.sectionError == null
              ? null
              : l10n.adminLandingPageSaveError,
          retryLabel: l10n.retry,
          onRetry: notifier.load,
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

  void _initializeController(LandingPageContent content) {
    if (_didInitialize) return;
    _htmlController.text = content.customHtml;
    _didInitialize = true;
  }

  Widget _buildForm(BuildContext context, LandingPageState state) {
    final l10n = AppLocalizations.of(context)!;

    return Form(
      key: _formKey,
      child: HoomiOneUiFormSection(
        title: l10n.adminLandingPageHtmlLabel,
        description: l10n.adminLandingPageHtmlHelper,
        focus: true,
        child: TextFormField(
          controller: _htmlController,
          enabled: !state.isSubmitting,
          decoration: InputDecoration(
            labelText: l10n.adminLandingPageHtmlLabel,
            alignLabelWithHint: true,
          ),
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 14,
            height: 1.5,
          ),
          minLines: 12,
          maxLines: null,
          keyboardType: TextInputType.multiline,
          textInputAction: TextInputAction.newline,
          validator: (value) => value == null || value.trim().isEmpty
              ? l10n.requiredFieldError
              : null,
        ),
      ),
    );
  }

  Future<bool?> _confirmDiscard(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: Icon(Icons.warning_amber_rounded, color: colorScheme.error),
        title: Text(l10n.adminUnsavedTitle),
        content: Text(l10n.adminUnsavedBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.adminDiscard),
          ),
        ],
      ),
    );
  }

  Future<void> _save() async {
    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) return;
    await ref
        .read(landingPageControllerProvider.notifier)
        .save(_htmlController.text);
  }
}
