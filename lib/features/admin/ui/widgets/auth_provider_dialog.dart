import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/dio_provider.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/auth_providers_controller.dart';
import '../../models/admin_models.dart';
import 'admin_form_helpers.dart';

/// Provider kinds offered in the editor. `oidc` and `oauth2-custom` carry no
/// backend preset; `google` and `github` use the backend's built-in endpoints.
const _kindOidc = 'oidc';
const _kindGoogle = 'google';
const _kindGithub = 'github';
const _kindCustom = 'oauth2-custom';
const _kinds = [_kindOidc, _kindGoogle, _kindGithub, _kindCustom];

final _slugPattern = RegExp(r'^[a-z0-9][a-z0-9-]{0,63}$');

String authProviderTypeLabel(
  AppLocalizations l10n,
  String? preset,
  String type,
) => switch (preset) {
  _kindGoogle => l10n.adminAuthPresetGoogle,
  _kindGithub => l10n.adminAuthPresetGithub,
  _ => type == 'oidc' ? l10n.adminAuthPresetOidc : l10n.adminAuthPresetCustom,
};

/// Opens the create/edit form. Full screen on phones, a dialog otherwise.
/// Resolves true after a successful save.
Future<bool?> showAuthProviderDialog(
  BuildContext context, {
  AuthProvider? existing,
}) {
  final fullscreen = MediaQuery.sizeOf(context).width < 600;
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) =>
        AuthProviderDialog(existing: existing, fullscreen: fullscreen),
  );
}

class AuthProviderDialog extends ConsumerStatefulWidget {
  const AuthProviderDialog({super.key, this.existing, this.fullscreen = false});

  final AuthProvider? existing;
  final bool fullscreen;

  @override
  ConsumerState<AuthProviderDialog> createState() => _AuthProviderDialogState();
}

class _AuthProviderDialogState extends ConsumerState<AuthProviderDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _slugCtrl;
  late final TextEditingController _nameCtrl;
  late final TextEditingController _clientIdCtrl;
  final _clientSecretCtrl = TextEditingController();
  late final TextEditingController _issuerCtrl;
  late final TextEditingController _authUrlCtrl;
  late final TextEditingController _tokenUrlCtrl;
  late final TextEditingController _userinfoUrlCtrl;
  late final TextEditingController _buttonTextCtrl;
  late final TextEditingController _scopesCtrl;
  late final TextEditingController _domainsCtrl;
  late String _kind;
  late bool _enabled;
  late bool _autoRegister;
  late bool _autoRedirect;
  bool _secretVisible = false;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _kind = switch (e?.preset) {
      _kindGoogle => _kindGoogle,
      _kindGithub => _kindGithub,
      _ => (e == null || e.type == 'oidc') ? _kindOidc : _kindCustom,
    };
    _slugCtrl = TextEditingController(text: e?.slug ?? '')
      ..addListener(_refresh);
    _nameCtrl = TextEditingController(text: e?.displayName ?? '');
    _clientIdCtrl = TextEditingController(text: e?.clientId ?? '');
    _issuerCtrl = TextEditingController(text: e?.issuerUrl ?? '');
    _authUrlCtrl = TextEditingController(text: e?.authUrl ?? '');
    _tokenUrlCtrl = TextEditingController(text: e?.tokenUrl ?? '');
    _userinfoUrlCtrl = TextEditingController(text: e?.userinfoUrl ?? '');
    _buttonTextCtrl = TextEditingController(text: e?.buttonText ?? '');
    _scopesCtrl = TextEditingController(text: e?.scopes.join(' ') ?? '');
    _domainsCtrl = TextEditingController(
      text: e?.allowedDomains.join(', ') ?? '',
    );
    _enabled = e?.enabled ?? true;
    _autoRegister = e?.autoRegister ?? false;
    _autoRedirect = e?.autoRedirect ?? false;
    // A previous failure belongs to the list screen, not this form.
    Future.microtask(() {
      if (mounted) {
        ref.read(authProvidersControllerProvider.notifier).clearError();
      }
    });
  }

  @override
  void dispose() {
    for (final c in [
      _slugCtrl,
      _nameCtrl,
      _clientIdCtrl,
      _clientSecretCtrl,
      _issuerCtrl,
      _authUrlCtrl,
      _tokenUrlCtrl,
      _userinfoUrlCtrl,
      _buttonTextCtrl,
      _scopesCtrl,
      _domainsCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  void _onKindChanged(String? kind) {
    if (kind == null) return;
    setState(() {
      _kind = kind;
      // Suggest the conventional identifier for the well-known presets.
      if (!_isEdit &&
          _slugCtrl.text.isEmpty &&
          (kind == _kindGoogle || kind == _kindGithub)) {
        _slugCtrl.text = kind;
      }
    });
  }

  static List<String> _split(String text) => text
      .split(RegExp(r'[\s,]+'))
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  static String? _nullIfEmpty(String text) {
    final t = text.trim();
    return t.isEmpty ? null : t;
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final notifier = ref.read(authProvidersControllerProvider.notifier);
    final base = widget.existing == null
        ? null
        : authProviderInputFrom(widget.existing!);
    final isPreset = _kind == _kindGoogle || _kind == _kindGithub;
    final input =
        (base ??
                AuthProviderInput(
                  slug: _slugCtrl.text.trim(),
                  displayName: _nameCtrl.text.trim(),
                  clientId: _clientIdCtrl.text.trim(),
                ))
            .copyWith(
              slug: _slugCtrl.text.trim(),
              type: _kind == _kindOidc ? 'oidc' : 'oauth2',
              preset: isPreset ? _kind : null,
              enabled: _enabled,
              displayName: _nameCtrl.text.trim(),
              clientId: _clientIdCtrl.text.trim(),
              // Empty on edit keeps the stored secret.
              clientSecret: _clientSecretCtrl.text.trim(),
              issuerUrl: _kind == _kindOidc
                  ? _nullIfEmpty(_issuerCtrl.text)
                  : null,
              authUrl: _kind == _kindCustom
                  ? _nullIfEmpty(_authUrlCtrl.text)
                  : null,
              tokenUrl: _kind == _kindCustom
                  ? _nullIfEmpty(_tokenUrlCtrl.text)
                  : null,
              userinfoUrl: _kind == _kindCustom
                  ? _nullIfEmpty(_userinfoUrlCtrl.text)
                  : null,
              scopes: _split(_scopesCtrl.text),
              allowedDomains: _split(_domainsCtrl.text),
              autoRegister: _autoRegister,
              autoRedirect: _autoRedirect,
              buttonText: _nullIfEmpty(_buttonTextCtrl.text),
            );

    final ok = _isEdit
        ? await notifier.updateProvider(widget.existing!.slug, input)
        : await notifier.createProvider(input);
    if (ok && mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(authProvidersControllerProvider);
    final submitting = state.isSubmitting;
    final title = _isEdit
        ? l10n.adminAuthEditProvider
        : l10n.adminAuthAddProvider;

    final form = Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: _buildFields(context, l10n, state, submitting),
    );

    final cancel = TextButton(
      onPressed: submitting ? null : () => Navigator.pop(context, false),
      child: Text(l10n.cancel),
    );
    final save = FilledButton(
      onPressed: submitting ? null : _save,
      child: submitting
          ? Semantics(
              label: l10n.adminSave,
              child: const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            )
          : Text(l10n.adminSave),
    );

    if (widget.fullscreen) {
      return Dialog.fullscreen(
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.close),
              tooltip: l10n.cancel,
              onPressed: submitting ? null : () => Navigator.pop(context),
            ),
            title: Text(title),
          ),
          // Bottom, not the app bar: a long localized label would squeeze
          // the title to one letter per line on a 320 px phone.
          bottomNavigationBar: HoomiOneUiBottomActionBar(
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: save,
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              child: form,
            ),
          ),
        ),
      );
    }

    return AlertDialog(
      title: Text(title),
      scrollable: true,
      content: SizedBox(width: 520, child: form),
      actions: [cancel, save],
    );
  }

  Widget _buildFields(
    BuildContext context,
    AppLocalizations l10n,
    AuthProvidersState state,
    bool submitting,
  ) {
    final theme = Theme.of(context);
    const gap = SizedBox(height: HoomiSpacing.md);
    final redirectUrl = _redirectUrl();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButtonFormField<String>(
          initialValue: _kind,
          isExpanded: true,
          decoration: InputDecoration(labelText: l10n.adminAuthProviderType),
          items: [
            for (final kind in _kinds)
              DropdownMenuItem(
                value: kind,
                child: Text(
                  authProviderTypeLabel(
                    l10n,
                    kind == _kindGoogle || kind == _kindGithub ? kind : null,
                    kind == _kindOidc ? 'oidc' : 'oauth2',
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          // The type and identifier are fixed once users can sign in with
          // the provider, matching the web admin.
          onChanged: _isEdit || submitting ? null : _onKindChanged,
        ),
        gap,
        TextFormField(
          controller: _slugCtrl,
          enabled: !_isEdit && !submitting,
          decoration: InputDecoration(
            labelText: l10n.adminAuthSlug,
            helperText: _isEdit ? null : l10n.adminAuthSlugHelper,
            helperMaxLines: 3,
          ),
          autocorrect: false,
          textInputAction: TextInputAction.next,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp('[a-z0-9-]')),
            LengthLimitingTextInputFormatter(64),
          ],
          validator: (v) {
            final value = v?.trim() ?? '';
            if (value.isEmpty) return l10n.requiredFieldError;
            return _slugPattern.hasMatch(value)
                ? null
                : l10n.adminAuthSlugInvalid;
          },
        ),
        gap,
        TextFormField(
          controller: _nameCtrl,
          enabled: !submitting,
          decoration: InputDecoration(labelText: l10n.adminAuthProviderName),
          textInputAction: TextInputAction.next,
          inputFormatters: [LengthLimitingTextInputFormatter(128)],
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? l10n.requiredFieldError : null,
        ),
        gap,
        TextFormField(
          controller: _clientIdCtrl,
          enabled: !submitting,
          autocorrect: false,
          decoration: InputDecoration(labelText: l10n.adminAuthClientId),
          textInputAction: TextInputAction.next,
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? l10n.requiredFieldError : null,
        ),
        gap,
        TextFormField(
          controller: _clientSecretCtrl,
          enabled: !submitting,
          obscureText: !_secretVisible,
          autocorrect: false,
          enableSuggestions: false,
          keyboardType: TextInputType.visiblePassword,
          decoration: InputDecoration(
            labelText: l10n.adminAuthClientSecret,
            helperText: _isEdit ? l10n.adminAuthClientSecretKeep : null,
            helperMaxLines: 2,
            suffixIcon: IconButton(
              tooltip: _secretVisible ? l10n.hidePassword : l10n.showPassword,
              icon: Icon(
                _secretVisible
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
              onPressed: () => setState(() => _secretVisible = !_secretVisible),
            ),
          ),
          textInputAction: TextInputAction.next,
          validator: (v) => !_isEdit && (v == null || v.trim().isEmpty)
              ? l10n.requiredFieldError
              : null,
        ),
        if (_kind == _kindOidc) ...[
          gap,
          _url(_issuerCtrl, l10n.adminAuthIssuerUrl, l10n, submitting, true),
        ],
        if (_kind == _kindCustom) ...[
          gap,
          _url(_authUrlCtrl, l10n.adminAuthAuthUrl, l10n, submitting, true),
          gap,
          _url(_tokenUrlCtrl, l10n.adminAuthTokenUrl, l10n, submitting, true),
          gap,
          _url(
            _userinfoUrlCtrl,
            l10n.adminAuthUserinfoUrl,
            l10n,
            submitting,
            true,
          ),
        ],
        gap,
        TextFormField(
          controller: _scopesCtrl,
          enabled: !submitting,
          autocorrect: false,
          decoration: InputDecoration(
            labelText: l10n.adminAuthScopes,
            helperText: l10n.adminAuthScopesHelper,
            helperMaxLines: 2,
          ),
          textInputAction: TextInputAction.next,
        ),
        gap,
        TextFormField(
          controller: _domainsCtrl,
          enabled: !submitting,
          autocorrect: false,
          keyboardType: TextInputType.url,
          decoration: InputDecoration(
            labelText: l10n.adminAuthAllowedDomains,
            helperText: l10n.adminAuthAllowedDomainsHelper,
            helperMaxLines: 2,
          ),
          textInputAction: TextInputAction.next,
        ),
        gap,
        TextFormField(
          controller: _buttonTextCtrl,
          enabled: !submitting,
          decoration: InputDecoration(labelText: l10n.adminAuthButtonText),
          inputFormatters: [LengthLimitingTextInputFormatter(128)],
          textInputAction: TextInputAction.done,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.adminAuthEnabled),
          value: _enabled,
          onChanged: submitting ? null : (v) => setState(() => _enabled = v),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.adminAuthAutoRegister),
          subtitle: Text(l10n.adminAuthAutoRegisterHelper),
          value: _autoRegister,
          onChanged: submitting
              ? null
              : (v) => setState(() => _autoRegister = v),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.adminAuthAutoRedirect),
          subtitle: Text(l10n.adminAuthAutoRedirectHelper),
          value: _autoRedirect,
          onChanged: submitting
              ? null
              : (v) => setState(() => _autoRedirect = v),
        ),
        if (redirectUrl != null) ...[
          const SizedBox(height: HoomiSpacing.sm),
          _RedirectUrlTile(url: redirectUrl),
        ],
        if (state.sectionError != null) ...[
          const SizedBox(height: HoomiSpacing.sm),
          Semantics(
            liveRegion: true,
            child: Text(
              adminErrorText(
                l10n,
                state.sectionError,
                l10n.adminAuthActionError,
              ),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _url(
    TextEditingController controller,
    String label,
    AppLocalizations l10n,
    bool submitting,
    bool required,
  ) {
    return TextFormField(
      controller: controller,
      enabled: !submitting,
      autocorrect: false,
      keyboardType: TextInputType.url,
      decoration: InputDecoration(labelText: label, hintText: 'https://'),
      textInputAction: TextInputAction.next,
      validator: (v) => validateAdminUrl(v, l10n, required: required),
    );
  }

  /// The callback the identity provider must allow:
  /// `{server}/api/v1/users/login/{slug}/callback`.
  String? _redirectUrl() {
    final slug = _slugCtrl.text.trim();
    if (!_slugPattern.hasMatch(slug)) return null;
    final base = ref.read(dioProvider).options.baseUrl;
    if (base.isEmpty) return null;
    final trimmed = base.endsWith('/')
        ? base.substring(0, base.length - 1)
        : base;
    return '$trimmed/api/v1/users/login/$slug/callback';
  }
}

class _RedirectUrlTile extends StatelessWidget {
  const _RedirectUrlTile({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 4, 8),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.adminAuthRedirectUrl,
                    style: theme.textTheme.labelLarge,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.adminAuthRedirectUrlHelper,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  SelectableText(
                    url,
                    textDirection: TextDirection.ltr,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: l10n.commonCopy,
              icon: const Icon(Icons.copy_outlined),
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: url));
                if (context.mounted) showAdminSnack(context, l10n.commonCopied);
              },
            ),
          ],
        ),
      ),
    );
  }
}
