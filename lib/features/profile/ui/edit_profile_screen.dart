import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/models/auth_models.dart';
import '../data/profile_controller.dart';
import 'widgets/profile_avatar.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  bool _isSubmitting = false;
  bool _didSeedForm = false;
  bool _showSubmissionError = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    final user = ref.read(profileControllerProvider).valueOrNull;
    if (user != null) {
      _nameController.text = user.name;
      _emailController.text = user.email;
      _didSeedForm = true;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final form = _formKey.currentState;
    if (_isSubmitting || form == null || !form.validate()) return;

    setState(() {
      _isSubmitting = true;
      _showSubmissionError = false;
    });

    try {
      await ref
          .read(profileControllerProvider.notifier)
          .save(
            name: _nameController.text.trim(),
            email: _emailController.text.trim(),
          );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.profileSavedNote)),
      );
      Navigator.of(context).pop();
    } catch (e) {
      printLog('[EditProfileScreen] _submit failed: $e');
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _showSubmissionError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    ref.listen<AsyncValue<AuthUser>>(profileControllerProvider, (_, next) {
      next.whenData((user) {
        if (!_didSeedForm) {
          _nameController.text = user.name;
          _emailController.text = user.email;
          _didSeedForm = true;
        }
      });
    });

    final user = ref.read(profileControllerProvider).valueOrNull;

    return ResponsiveScaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      // When optional app bar support is enabled, keep this title and
      // navigation action single-source.
      appBar: AppBar(title: Text(l10n.editProfileTitle)),
      maxContentWidth: 760,
      bottomNavigationBar: HoomiOneUiSubmitBar(
        isSubmitting: _isSubmitting,
        submitLabel: l10n.saveProfileChanges,
        cancelLabel: l10n.cancel,
        onCancel: _isSubmitting ? null : () => Navigator.of(context).maybePop(),
        onSubmit: _isSubmitting ? null : _submit,
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // When optional app bar support is enabled, hide this page header so the
            // title and navigation action remain single-source.
            HoomiOneUiViewingHeader(
              title: l10n.editProfileTitle,
              subtitle: l10n.editProfileSectionDescription,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Form(
              key: _formKey,
              child: HoomiOneUiFormSection(
                title: l10n.settingsSectionAccount,
                description: l10n.editProfileSectionDescription,
                focus: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_showSubmissionError) ...[
                      HoomiInlineErrorBanner(
                        message: l10n.editProfileError,
                        retryLabel: l10n.profileRetry,
                        onRetry: _submit,
                      ),
                      const SizedBox(height: HoomiSpacing.lg),
                    ],
                    if (user != null) ...[
                      Center(child: ProfileAvatar(user: user, size: 80)),
                      const SizedBox(height: HoomiSpacing.xl),
                    ],
                    TextFormField(
                      controller: _nameController,
                      enabled: !_isSubmitting,
                      decoration: InputDecoration(
                        labelText: l10n.displayNameLabel,
                        prefixIcon: Icon(
                          Icons.person_outline,
                          color: colors.inkMuted,
                        ),
                      ),
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.name],
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return l10n.requiredDisplayNameError;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    TextFormField(
                      controller: _emailController,
                      enabled: !_isSubmitting,
                      decoration: InputDecoration(
                        labelText: l10n.emailAddressLabel,
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          color: colors.inkMuted,
                        ),
                      ),
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.email],
                      validator: (v) {
                        final value = v?.trim() ?? '';
                        if (value.isEmpty) {
                          return l10n.requiredEmailError;
                        }
                        if (!RegExp(
                          r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                        ).hasMatch(value)) {
                          return l10n.invalidEmailError;
                        }
                        return null;
                      },
                      onFieldSubmitted: (_) => _submit(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
