import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/admin_support_links_controller.dart';
import '../models/admin_models.dart';

/// Admin screen to manage Help Links (docs/bug/feature URLs) and
/// Support Links (dynamic label/url/icon entries). Requirement: ADMIN-01.
class AdminSupportLinksScreen extends ConsumerStatefulWidget {
  const AdminSupportLinksScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  ConsumerState<AdminSupportLinksScreen> createState() =>
      _AdminSupportLinksScreenState();
}

class _AdminSupportLinksScreenState
    extends ConsumerState<AdminSupportLinksScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _docsCtrl;
  late TextEditingController _bugCtrl;
  late TextEditingController _featureCtrl;

  // Controllers for support link rows — rebuilt when list length changes.
  final List<TextEditingController> _labelCtrls = [];
  final List<TextEditingController> _urlCtrls = [];

  @override
  void initState() {
    super.initState();
    _docsCtrl = TextEditingController();
    _bugCtrl = TextEditingController();
    _featureCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _docsCtrl.dispose();
    _bugCtrl.dispose();
    _featureCtrl.dispose();
    for (final c in _labelCtrls) {
      c.dispose();
    }
    for (final c in _urlCtrls) {
      c.dispose();
    }
    super.dispose();
  }

  void _syncHelpLinksControllers(AdminSupportLinksState state) {
    if (_docsCtrl.text.isEmpty && state.docsUrl.isNotEmpty) {
      _docsCtrl.text = state.docsUrl;
    }
    if (_bugCtrl.text.isEmpty && state.bugUrl.isNotEmpty) {
      _bugCtrl.text = state.bugUrl;
    }
    if (_featureCtrl.text.isEmpty && state.featureUrl.isNotEmpty) {
      _featureCtrl.text = state.featureUrl;
    }
  }

  void _syncSupportLinkControllers(List<SupportLink> links) {
    // Grow/shrink label & url controller lists to match link count.
    while (_labelCtrls.length < links.length) {
      _labelCtrls.add(TextEditingController());
      _urlCtrls.add(TextEditingController());
    }
    while (_labelCtrls.length > links.length) {
      _labelCtrls.removeLast().dispose();
      _urlCtrls.removeLast().dispose();
    }
    for (var i = 0; i < links.length; i++) {
      if (_labelCtrls[i].text != links[i].label) {
        _labelCtrls[i].text = links[i].label;
      }
      if (_urlCtrls[i].text != links[i].url) {
        _urlCtrls[i].text = links[i].url;
      }
    }
  }

  static const _iconOptions = [
    'coffee',
    'heart',
    'star',
    'github',
    'paypal',
    'link',
  ];

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(adminSupportLinksControllerProvider);
    final controller = ref.read(adminSupportLinksControllerProvider.notifier);

    // Populate help-links text fields when data first arrives.
    ref.listen(adminSupportLinksControllerProvider, (prev, next) {
      _syncHelpLinksControllers(next);
    });

    // Sync on initial build too.
    _syncHelpLinksControllers(state);
    _syncSupportLinkControllers(state.supportLinks);

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      body: SafeArea(
        child: Column(
          children: [
            if (state.sectionError != null)
              AuthErrorBanner(message: state.sectionError!),
            Expanded(
              child: state.isLoading
                  ? const LoadingView()
                  : _buildForm(context, state, controller, theme, colorScheme),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForm(
    BuildContext context,
    AdminSupportLinksState state,
    AdminSupportLinksController controller,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    final l10n = AppLocalizations.of(context)!;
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
                l10n.adminHelpLinksSection,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextFormField(
                controller: _docsCtrl,
                decoration: InputDecoration(
                  labelText: l10n.adminDocumentationUrl,
                ),
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.next,
                onChanged: controller.setDocsUrl,
                validator: (value) => _validateOptionalUrl(value, l10n),
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _bugCtrl,
                decoration: InputDecoration(labelText: l10n.adminReportBugUrl),
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.next,
                onChanged: controller.setBugUrl,
                validator: (value) => _validateOptionalUrl(value, l10n),
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _featureCtrl,
                decoration: InputDecoration(
                  labelText: l10n.adminRequestFeatureUrl,
                ),
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.done,
                onChanged: controller.setFeatureUrl,
                validator: (value) => _validateOptionalUrl(value, l10n),
              ),
              const SizedBox(height: HoomiSpacing.xl),

              // ── Section 2: Support Links ──────────────────────────────────
              Text(
                l10n.adminSupportLinksTitle,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: HoomiSpacing.sm),

              // Support link rows.
              for (var i = 0; i < state.supportLinks.length; i++)
                _buildSupportLinkRow(
                  context,
                  i,
                  state.supportLinks[i],
                  controller,
                ),

              TextButton.icon(
                icon: const Icon(Icons.add),
                label: Text(l10n.adminAddSupportLink),
                onPressed: controller.addSupportLink,
              ),

              const SizedBox(height: HoomiSpacing.xl),

              // ── Save Changes ──────────────────────────────────────────────
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: (state.isLoading || state.isSaving)
                      ? null
                      : () {
                          if (_formKey.currentState!.validate()) {
                            controller.save();
                          }
                        },
                  child: state.isSaving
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
              const SizedBox(height: HoomiSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSupportLinkRow(
    BuildContext context,
    int index,
    SupportLink link,
    AdminSupportLinksController controller,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: HoomiSpacing.sm),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 700;
          final labelField = TextFormField(
            controller: _labelCtrls[index],
            decoration: InputDecoration(labelText: l10n.adminLinkLabel),
            textInputAction: TextInputAction.next,
            validator: (value) => value == null || value.trim().isEmpty
                ? l10n.requiredFieldError
                : null,
            onChanged: (v) =>
                controller.updateSupportLink(index, link.copyWith(label: v)),
          );
          final urlField = TextFormField(
            controller: _urlCtrls[index],
            decoration: InputDecoration(labelText: l10n.adminLinkUrl),
            keyboardType: TextInputType.url,
            textInputAction: TextInputAction.done,
            validator: (value) => _validateRequiredUrl(value, l10n),
            onChanged: (v) =>
                controller.updateSupportLink(index, link.copyWith(url: v)),
          );
          final trailing = Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButton<String>(
                value: _iconOptions.contains(link.icon) ? link.icon : 'link',
                underline: const SizedBox(),
                items: _iconOptions
                    .map(
                      (value) => DropdownMenuItem(
                        value: value,
                        child: Text(_iconLabel(value, l10n)),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) {
                    controller.updateSupportLink(index, link.copyWith(icon: v));
                  }
                },
              ),
              IconButton(
                icon: const Icon(Icons.remove_circle_outline),
                tooltip: l10n.adminRemoveSupportLink,
                onPressed: () => controller.removeSupportLink(index),
              ),
            ],
          );
          if (compact) {
            return Column(
              children: [
                labelField,
                const SizedBox(height: HoomiSpacing.sm),
                urlField,
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: trailing,
                ),
              ],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Label field.
              Expanded(child: labelField),
              const SizedBox(width: HoomiSpacing.sm),
              // URL field.
              Expanded(child: urlField),
              const SizedBox(width: HoomiSpacing.sm),
              trailing,
            ],
          );
        },
      ),
    );
  }

  String? _validateOptionalUrl(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) return null;
    return _isValidWebUrl(value) ? null : l10n.validHttpsUrlError;
  }

  String? _validateRequiredUrl(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) return l10n.requiredFieldError;
    return _isValidWebUrl(value) ? null : l10n.validHttpsUrlError;
  }

  bool _isValidWebUrl(String value) {
    final uri = Uri.tryParse(value.trim());
    return uri != null &&
        uri.host.isNotEmpty &&
        (uri.isScheme('http') || uri.isScheme('https'));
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
