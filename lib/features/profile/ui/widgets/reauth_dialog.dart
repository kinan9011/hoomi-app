import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/security_controller.dart';
import '../../models/security_models.dart';

/// Runs [action]; when the server answers 403 `reauth_required` (PR2), asks
/// for the password or a 2FA/recovery code and retries until it is accepted
/// or the user cancels. Returns null when cancelled.
///
/// Accounts without a password or 2FA (provider-only sign-in) are never
/// asked: the server accepts their first call as-is.
Future<T?> withReauth<T>(
  BuildContext context,
  Future<T> Function(ReauthCredentials? reauth) action,
) async {
  ReauthCredentials? reauth;
  var rejected = false;
  while (true) {
    try {
      return await action(reauth);
    } catch (error) {
      if (!isReauthRequired(error)) rethrow;
      if (!context.mounted) return null;
      reauth = await showDialog<ReauthCredentials>(
        context: context,
        builder: (_) => _ReauthDialog(rejected: rejected),
      );
      if (reauth == null) return null;
      rejected = true;
    }
  }
}

class _ReauthDialog extends StatefulWidget {
  const _ReauthDialog({required this.rejected});

  /// The previous attempt was wrong.
  final bool rejected;

  @override
  State<_ReauthDialog> createState() => _ReauthDialogState();
}

class _ReauthDialogState extends State<_ReauthDialog> {
  final _controller = TextEditingController();
  bool _useCode = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final value = _controller.text.trim();
    if (value.isEmpty) return;
    Navigator.of(context).pop(
      _useCode
          ? ReauthCredentials.code(value.replaceAll(' ', ''))
          : ReauthCredentials.password(_controller.text),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.profileReauthTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.profileReauthBody),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              key: const Key('reauth.field'),
              controller: _controller,
              autofocus: true,
              obscureText: !_useCode,
              autocorrect: false,
              enableSuggestions: false,
              keyboardType: _useCode
                  ? TextInputType.visiblePassword
                  : TextInputType.text,
              autofillHints: _useCode
                  ? const [AutofillHints.oneTimeCode]
                  : const [AutofillHints.password],
              decoration: InputDecoration(
                labelText: _useCode
                    ? l10n.profileReauthCode
                    : l10n.profileReauthPassword,
                errorText: widget.rejected ? l10n.profileReauthWrong : null,
              ),
              onChanged: (_) => setState(() {}),
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                onPressed: () => setState(() {
                  _useCode = !_useCode;
                  _controller.clear();
                }),
                child: Text(
                  _useCode
                      ? l10n.profileReauthUsePassword
                      : l10n.profileReauthUseCode,
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          key: const Key('reauth.confirm'),
          onPressed: _controller.text.trim().isEmpty ? null : _submit,
          child: Text(l10n.profileReauthConfirm),
        ),
      ],
    );
  }
}
