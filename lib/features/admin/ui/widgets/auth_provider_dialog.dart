import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/auth_providers_controller.dart';
import '../../models/admin_models.dart';

class AuthProviderDialog extends ConsumerStatefulWidget {
  const AuthProviderDialog({super.key, this.existing});

  final AuthProvider? existing;

  @override
  ConsumerState<AuthProviderDialog> createState() => _AuthProviderDialogState();
}

class _AuthProviderDialogState extends ConsumerState<AuthProviderDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _clientIdCtrl;
  late final TextEditingController _clientSecretCtrl;
  late final TextEditingController _callbackUrlCtrl;
  bool _enabled = true;
  bool _secretVisible = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameCtrl = TextEditingController(text: e?.name ?? '');
    _clientIdCtrl = TextEditingController(text: e?.clientId ?? '');
    _clientSecretCtrl = TextEditingController(text: e?.clientSecret ?? '');
    _callbackUrlCtrl = TextEditingController(text: e?.callbackUrl ?? '');
    _enabled = e?.enabled ?? true;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _clientIdCtrl.dispose();
    _clientSecretCtrl.dispose();
    _callbackUrlCtrl.dispose();
    super.dispose();
  }

  Future<void> _save(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;

    final callbackText = _callbackUrlCtrl.text.trim();
    final input = AuthProviderInput(
      name: _nameCtrl.text.trim(),
      clientId: _clientIdCtrl.text.trim(),
      clientSecret: _clientSecretCtrl.text.trim(),
      callbackUrl: callbackText.isEmpty ? null : callbackText,
      enabled: _enabled,
    );

    final notifier = ref.read(authProvidersControllerProvider.notifier);
    if (widget.existing != null) {
      await notifier.updateProvider(widget.existing!.id, input);
    } else {
      await notifier.createProvider(input);
    }

    if (!context.mounted) return;
    final error = ref.read(authProvidersControllerProvider).sectionError;
    if (error == null) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(authProvidersControllerProvider);
    final isSubmitting = state.isSubmitting;
    final isEdit = widget.existing != null;
    final sectionError = state.sectionError;
    final theme = Theme.of(context);

    return AlertDialog(
      title: Text(
        isEdit ? l10n.adminAuthEditProvider : l10n.adminAuthAddProvider,
      ),
      content: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width - 48 < 480
              ? MediaQuery.sizeOf(context).width - 48
              : 480,
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _nameCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.adminAuthProviderName,
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? l10n.requiredFieldError
                      : null,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _clientIdCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.adminAuthClientId,
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? l10n.requiredFieldError
                      : null,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _clientSecretCtrl,
                  obscureText: !_secretVisible,
                  decoration: InputDecoration(
                    labelText: l10n.adminAuthClientSecret,
                    suffixIcon: IconButton(
                      tooltip: _secretVisible
                          ? l10n.hidePassword
                          : l10n.showPassword,
                      icon: Icon(
                        _secretVisible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                      onPressed: () =>
                          setState(() => _secretVisible = !_secretVisible),
                    ),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? l10n.requiredFieldError
                      : null,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _callbackUrlCtrl,
                  keyboardType: TextInputType.url,
                  decoration: InputDecoration(
                    labelText: l10n.adminAuthCallbackUrl,
                  ),
                  validator: (value) {
                    final normalized = value?.trim() ?? '';
                    if (normalized.isEmpty) return null;
                    final uri = Uri.tryParse(normalized);
                    if (uri == null ||
                        uri.host.isEmpty ||
                        (!uri.isScheme('http') && !uri.isScheme('https'))) {
                      return l10n.validHttpsUrlError;
                    }
                    return null;
                  },
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: HoomiSpacing.md),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.adminAuthEnabled),
                  value: _enabled,
                  onChanged: isSubmitting
                      ? null
                      : (v) => setState(() => _enabled = v),
                ),
                if (sectionError != null) ...[
                  const SizedBox(height: HoomiSpacing.sm),
                  Text(
                    l10n.adminAuthActionError,
                    semanticsLabel: l10n.adminAuthActionError,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: isSubmitting ? null : () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: isSubmitting ? null : () => _save(context),
          child: isSubmitting
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.adminSave),
        ),
      ],
    );
  }
}
