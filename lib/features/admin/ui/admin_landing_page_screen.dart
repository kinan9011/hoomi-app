import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/landing_page_controller.dart';
import '../models/admin_models.dart';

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
  late TextEditingController _htmlCtrl;

  @override
  void initState() {
    super.initState();
    _htmlCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _htmlCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(landingPageControllerProvider);
    final hoomiColors = Theme.of(context).extension<HoomiColors>();

    ref.listen(landingPageControllerProvider, (prev, next) {
      next.content.whenData((c) {
        if (_htmlCtrl.text.isEmpty) _htmlCtrl.text = c.customHtml;
      });
    });

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final isDirty =
            _htmlCtrl.text != (state.content.value?.customHtml ?? '');
        if (!isDirty) {
          if (context.mounted) Navigator.pop(context);
          return;
        }
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            icon: Icon(
              Icons.warning_amber_rounded,
              color: hoomiColors?.warning,
            ),
            title: Text(l10n.adminUnsavedTitle),
            content: Text(l10n.adminUnsavedBody),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(l10n.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(l10n.adminDiscard),
              ),
            ],
          ),
        );
        if (confirmed == true && context.mounted) Navigator.pop(context);
      },
      child: Scaffold(
        // appBar: widget.showAppBar ? _buildAppBar(context) : null,
        body: SafeArea(
          child: Column(
            children: [
              if (state.sectionError != null)
                AuthErrorBanner(message: state.sectionError!),
              Expanded(
                child: state.content.when(
                  loading: () => const LoadingView(),
                  error: (e, _) =>
                      ErrorView(message: l10n.adminLandingPageLoadError),
                  data: (content) => _buildForm(context, state, content),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForm(
    BuildContext context,
    LandingPageState state,
    LandingPageContent content,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.lg,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.adminLandingPageHtmlLabel,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextFormField(
                controller: _htmlCtrl,
                decoration: InputDecoration(
                  labelText: l10n.adminLandingPageHtmlLabel,
                  helperText: l10n.adminLandingPageHtmlHelper,
                  helperMaxLines: 2,
                  border: const OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 14,
                  height: 1.5,
                ),
                maxLines: null,
                minLines: 12,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: HoomiSpacing.xl),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: state.isSubmitting ? null : _save,
                  child: state.isSubmitting
                      ? SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colorScheme.onPrimary,
                          ),
                        )
                      : Text(l10n.adminSaveChanges),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    await ref.read(landingPageControllerProvider.notifier).save(_htmlCtrl.text);
  }
}
