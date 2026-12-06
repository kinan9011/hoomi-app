import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/models/auth_models.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/profile_controller.dart';
import 'widgets/profile_avatar.dart';
import 'widgets/reauth_dialog.dart';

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
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  bool _isSubmitting = false;
  bool _showSubmissionError = false;
  String? _nameServerError;
  String? _emailServerError;

  /// The values the form was seeded with; null until the profile is known.
  AuthUser? _original;

  @override
  void initState() {
    super.initState();
    final user = ref.read(profileControllerProvider).valueOrNull;
    if (user != null) _seed(user);
  }

  void _seed(AuthUser user) {
    _original = user;
    _nameController.text = user.name;
    _emailController.text = user.email;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  bool get _isDirty {
    final original = _original;
    if (original == null) return false;
    return _nameController.text.trim() != original.name.trim() ||
        _emailController.text.trim() != original.email.trim();
  }

  Future<void> _submit() async {
    final form = _formKey.currentState;
    if (_isSubmitting || form == null || !form.validate()) return;

    // Nothing changed: no request, just leave.
    if (!_isDirty) {
      Navigator.of(context).maybePop();
      return;
    }

    setState(() {
      _isSubmitting = true;
      _showSubmissionError = false;
    });

    final l10n = AppLocalizations.of(context)!;
    final notifier = ref.read(profileControllerProvider.notifier);
    try {
      // An email change asks for the password or a 2FA code (PR2).
      final saved = await withReauth(context, (reauth) async {
        await notifier.save(
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
          reauth: reauth,
        );
        return true;
      });

      if (!mounted) return;
      if (saved == null) {
        setState(() => _isSubmitting = false); // cancelled at the prompt
        return;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.profileSavedNote)));
      Navigator.of(context).pop();
    } catch (e) {
      printLog('[EditProfileScreen] _submit failed: $e');
      if (!mounted) return;
      final (nameError, emailError) = _fieldErrors(e, l10n);
      setState(() {
        _isSubmitting = false;
        _nameServerError = nameError;
        _emailServerError = emailError;
        _showSubmissionError = nameError == null && emailError == null;
      });
    }
  }

  /// Server field errors (PR3): 409 `email_taken`, or 422 `fields` with
  /// `name: required`, `email: required|invalid|taken`.
  static (String?, String?) _fieldErrors(Object error, AppLocalizations l10n) {
    if (error is ConflictException && error.code == 'email_taken') {
      return (null, l10n.profileEmailTaken);
    }
    if (error is! ValidationException) return (null, null);
    String? first(String field) {
      final errors = error.fieldErrors[field];
      return errors == null || errors.isEmpty ? null : errors.first;
    }

    final name = first('name') == null ? null : l10n.requiredDisplayNameError;
    final email = switch (first('email')) {
      null => null,
      'taken' => l10n.profileEmailTaken,
      'required' => l10n.requiredEmailError,
      _ => l10n.invalidEmailError,
    };
    return (name, email);
  }

  Future<bool> _confirmDiscard() async {
    final l10n = AppLocalizations.of(context)!;
    final discard = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.editProfileDiscardTitle),
        content: Text(l10n.editProfileDiscardBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.editProfileKeepEditing),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.editProfileDiscard),
          ),
        ],
      ),
    );
    return discard ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final profile = ref.watch(profileControllerProvider);

    // Seed once, when the profile arrives after the screen opened.
    ref.listen<AsyncValue<AuthUser>>(profileControllerProvider, (_, next) {
      final user = next.valueOrNull;
      if (user != null && _original == null) setState(() => _seed(user));
    });

    // Form top bar (close + title). The screen draws it itself, kept in
    // loading / error too, so the old Material appBar stays out:
    // appBar: widget.showAppBar ? _buildAppBar(context) : null,
    final bar = shellTopBar(
      context,
      leading: TopBarLeading.close,
      title: l10n.editProfileTitle,
      actions: const [],
    );

    final Widget body;
    if (_original == null) {
      body = Column(
        children: [
          bar,
          Expanded(
            child: profile.hasError
                ? ErrorView(
                    message: l10n.profileError,
                    retryLabel: l10n.profileRetry,
                    onRetry: () =>
                        ref.read(profileControllerProvider.notifier).load(),
                  )
                : LoadingView(
                    message: l10n.profileLoading,
                    semanticsLabel: l10n.profileLoading,
                  ),
          ),
        ],
      );
    } else {
      body = Column(
        children: [
          Expanded(
            child: GlassScreen(top: bar, children: [_buildForm(l10n)]),
          ),
          _buildActions(l10n),
        ],
      );
    }

    return PopScope(
      canPop: _isSubmitting || !_isDirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || _isSubmitting) return;
        // Navigator.pop (unlike maybePop) skips this PopScope guard.
        if (await _confirmDiscard() && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(backgroundColor: Colors.transparent, body: body),
    );
  }

  /// Cancel + Save Changes, pinned under the form. Stacked (Save first) when
  /// the width is tight or the text large, so long labels never truncate.
  Widget _buildActions(AppLocalizations l10n) {
    final mq = MediaQuery.of(context);
    final stack = mq.size.width / mq.textScaler.scale(1) < 460;
    final save = HButton(
      label: l10n.saveProfileChanges,
      full: true,
      loading: _isSubmitting,
      onPressed: _isSubmitting ? null : _submit,
    );
    final cancel = HButton.glass(
      label: l10n.cancel,
      full: true,
      onPressed: _isSubmitting ? null : () => Navigator.of(context).maybePop(),
    );
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        16,
        8,
        16,
        12 + mq.padding.bottom,
      ),
      child: stack
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [save, const SizedBox(height: 8), cancel],
            )
          : Row(
              children: [
                Expanded(child: cancel),
                const SizedBox(width: 12),
                Expanded(child: save),
              ],
            ),
    );
  }

  Widget _buildForm(AppLocalizations l10n) {
    final g = context.glass;
    return Form(
      key: _formKey,
      // Rebuild on edits so the avatar preview and pop guard stay current.
      onChanged: () => setState(() {}),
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
          Center(
            child: ExcludeSemantics(
              child: ProfileAvatar(
                user: _original!.copyWith(
                  name: _nameController.text,
                  email: _emailController.text,
                ),
                size: 88,
              ),
            ),
          ),
          SecTitle(title: l10n.settingsSectionAccount),
          Padding(
            padding: const EdgeInsets.only(bottom: 12, left: 4, right: 4),
            child: Text(
              l10n.editProfileSectionDescription,
              style: hText(context, 14, color: g.inkSoft),
            ),
          ),
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _nameController,
                  enabled: !_isSubmitting,
                  decoration: InputDecoration(
                    labelText: l10n.displayNameLabel,
                    prefixIcon: const Icon(Icons.person_outline),
                  ),
                  forceErrorText: _nameServerError,
                  onChanged: (_) {
                    if (_nameServerError != null) _nameServerError = null;
                  },
                  textCapitalization: TextCapitalization.words,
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
                    prefixIcon: const Icon(Icons.email_outlined),
                  ),
                  forceErrorText: _emailServerError,
                  onChanged: (_) {
                    if (_emailServerError != null) _emailServerError = null;
                  },
                  keyboardType: TextInputType.emailAddress,
                  autocorrect: false,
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
        ],
      ),
    );
  }
}
