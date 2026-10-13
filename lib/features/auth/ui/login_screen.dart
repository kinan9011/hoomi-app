import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/api/server_config_provider.dart';
import '../../../core/api/server_url.dart';
import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../auth_controller.dart';
import '../data/auth_repository.dart';
import '../../../core/auth/passkeys.dart';
import '../data/social_login.dart';
import '../models/auth_models.dart';
import 'auth_error_banner.dart';
import 'auth_fields.dart';
import 'auth_form_shell.dart';

enum _ConnectionState { idle, checking, connected, unreachable, invalid }

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({
    super.key,
    required this.onCreateAccount,
    this.onResetPassword,
  });

  final VoidCallback onCreateAccount;
  final VoidCallback? onResetPassword;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _serverController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  bool _didSeedServer = false;
  bool _keepSignedIn = false;
  bool _obscurePassword = true;
  bool _submitting = false;
  _ConnectionState _connectionState = _ConnectionState.idle;
  int _failureCount = 0;
  int _cooldownSeconds = 0;
  Timer? _cooldownTimer;

  @override
  void initState() {
    super.initState();
    // Coming back from registration (or a cancelled 2FA): keep the email.
    final pending = ref.read(authControllerProvider).pendingEmail;
    if (pending != null) _emailController.text = pending;
  }

  int _cooldownFor(int failures) {
    if (failures >= 10) return 30;
    if (failures >= 5) return 10;
    if (failures >= 3) return 5;
    return 0;
  }

  void _startCooldown(int seconds) {
    _cooldownTimer?.cancel();
    setState(() => _cooldownSeconds = seconds);
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        _cooldownSeconds--;
        if (_cooldownSeconds <= 0) {
          timer.cancel();
          _cooldownTimer = null;
        }
      });
    });
  }

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    _serverController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final authState = ref.watch(authControllerProvider);
    final serverConfig = ref.watch(serverConfigControllerProvider);

    serverConfig.whenData((state) {
      if (!_didSeedServer) {
        _serverController.text = state.currentBaseUrl;
        _didSeedServer = true;
      }
    });

    final validation = validateServerUrl(_serverController.text);
    final showInsecureWarning =
        validation.status == ServerUrlStatus.validHttpInsecure;
    final isSubmitting =
        _submitting || authState.status == AuthStatus.authenticating;
    final showBackendError =
        authState.status == AuthStatus.failure &&
        authState.errorMessage == 'login';
    final isChecking = _connectionState == _ConnectionState.checking;

    return AuthFormShell(
      title: l10n.loginHeading,
      subtitle: l10n.loginBody,
      child: AutofillGroup(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (showBackendError) ...[
                AuthErrorBanner(
                  message: authErrorText(
                    l10n,
                    authState.errorKind,
                    fallback: l10n.loginBackendError,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
              ],

              AuthFieldLabel(l10n.serverUrl),
              TextFormField(
                key: const Key('login.server'),
                controller: _serverController,
                enabled: !isSubmitting,
                style: _fieldStyle(colors),
                decoration: authInputDecoration(colors),
                keyboardType: TextInputType.url,
                autocorrect: false,
                enableSuggestions: false,
                autofillHints: const [AutofillHints.url],
                textInputAction: TextInputAction.next,
                onFieldSubmitted: (_) => _emailFocus.requestFocus(),
                validator: (value) => validateServerUrl(value ?? '').isValid
                    ? null
                    : l10n.invalidServerUrlError,
                onChanged: (_) {
                  setState(() => _connectionState = _ConnectionState.idle);
                },
              ),
              if (showInsecureWarning) ...[
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  l10n.insecureHttpWarning,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: colors.inkSoft),
                ),
              ],
              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                spacing: HoomiSpacing.sm,
                runSpacing: HoomiSpacing.sm,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  OutlinedButton(
                    onPressed: isSubmitting || isChecking
                        ? null
                        : _checkConnection,
                    child: Text(
                      isChecking
                          ? l10n.connectionChecking
                          : l10n.checkServerConnection,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  if (_connectionLabel(l10n) case final label?)
                    Semantics(
                      liveRegion: true,
                      child: Chip(
                        avatar: Icon(
                          _connectionState == _ConnectionState.connected
                              ? Icons.check_circle_outline
                              : Icons.error_outline,
                          size: 18,
                          color: _connectionState == _ConnectionState.connected
                              ? colors.success
                              : colors.danger,
                        ),
                        label: Text(label),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),

              AuthFieldLabel(l10n.email),
              TextFormField(
                key: const Key('login.email'),
                controller: _emailController,
                focusNode: _emailFocus,
                enabled: !isSubmitting,
                style: _fieldStyle(colors),
                decoration: authInputDecoration(colors),
                keyboardType: TextInputType.emailAddress,
                autocorrect: false,
                enableSuggestions: false,
                autofillHints: const [
                  AutofillHints.username,
                  AutofillHints.email,
                ],
                textInputAction: TextInputAction.next,
                onFieldSubmitted: (_) => _passwordFocus.requestFocus(),
                validator: (value) {
                  final trimmed = value?.trim() ?? '';
                  if (trimmed.isEmpty) return l10n.loginEmailRequired;
                  if (!isPlausibleEmail(trimmed)) {
                    return l10n.emailInvalidFormat;
                  }
                  return null;
                },
              ),
              const SizedBox(height: HoomiSpacing.md),

              AuthFieldLabel(l10n.password),
              TextFormField(
                key: const Key('login.password'),
                controller: _passwordController,
                focusNode: _passwordFocus,
                enabled: !isSubmitting,
                style: _fieldStyle(colors),
                decoration: authInputDecoration(
                  colors,
                  suffixIcon: PasswordVisibilityButton(
                    obscured: _obscurePassword,
                    showTooltip: l10n.showPassword,
                    hideTooltip: l10n.hidePassword,
                    onPressed: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                  ),
                ),
                obscureText: _obscurePassword,
                autocorrect: false,
                enableSuggestions: false,
                autofillHints: const [AutofillHints.password],
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _submit(),
                validator: (value) => (value == null || value.isEmpty)
                    ? l10n.loginPasswordRequired
                    : null,
              ),
              const SizedBox(height: HoomiSpacing.sm),

              // Keep me signed in + Forgot password. A Wrap, so long
              // translations drop the link onto its own line instead of
              // squeezing either label into a sliver.
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                runSpacing: HoomiSpacing.xs,
                children: [
                  _KeepSignedInToggle(
                    value: _keepSignedIn,
                    label: l10n.keepMeSignedIn,
                    onChanged: isSubmitting
                        ? null
                        : (v) => setState(() => _keepSignedIn = v),
                  ),
                  if (widget.onResetPassword != null)
                    TextButton(
                      onPressed: isSubmitting ? null : widget.onResetPassword,
                      child: Text(
                        l10n.forgotPassword,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),

              FilledButton(
                key: const Key('login.submit'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                onPressed: _cooldownSeconds > 0 || isSubmitting
                    ? null
                    : _submit,
                child: Text(
                  _cooldownSeconds > 0
                      ? l10n.authRetryInSeconds(_cooldownSeconds)
                      : isSubmitting
                      ? l10n.signingIn
                      : l10n.signInToHoomi,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),

              if (passkeysSupportedPlatform) ...[
                OutlinedButton.icon(
                  key: const Key('login.passkey'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: _cooldownSeconds > 0 || isSubmitting
                      ? null
                      : _passkeyLogin,
                  icon: const Icon(Icons.fingerprint),
                  label: Text(
                    l10n.authPasskeySignIn,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
              ],

              ..._socialButtons(l10n, colors, disabled: isSubmitting),

              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    l10n.newToHoomi,
                    style: TextStyle(fontSize: 13, color: colors.inkSoft),
                  ),
                  TextButton(
                    onPressed: isSubmitting ? null : widget.onCreateAccount,
                    child: Text(
                      l10n.createAccount,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// "or continue with" + one button per provider from `GET /status` (A1).
  /// Nothing while loading or when the server offers none.
  List<Widget> _socialButtons(
    AppLocalizations l10n,
    HoomiColors colors, {
    required bool disabled,
  }) {
    final providers =
        ref.watch(socialAuthProvidersProvider).valueOrNull ?? const [];
    if (providers.isEmpty) return const [];
    return [
      Row(
        children: [
          const Expanded(child: Divider()),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
            child: Text(
              l10n.authSocialDivider,
              style: TextStyle(fontSize: 13, color: colors.inkSoft),
            ),
          ),
          const Expanded(child: Divider()),
        ],
      ),
      const SizedBox(height: HoomiSpacing.md),
      for (final provider in providers) ...[
        OutlinedButton(
          key: Key('login.social.${provider.slug}'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
          ),
          onPressed: disabled ? null : () => _socialLogin(provider),
          child: Text(
            _socialLabel(l10n, provider),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
      ],
      const SizedBox(height: HoomiSpacing.sm),
    ];
  }

  String _socialLabel(AppLocalizations l10n, AuthProviderInfo provider) {
    final text = provider.buttonText?.trim() ?? '';
    if (text.isNotEmpty) return text;
    final name = provider.displayName.trim();
    return name.isEmpty
        ? l10n.authSocialSso
        : l10n.authSocialContinueWith(name);
  }

  Future<void> _passkeyLogin() async {
    if (_submitting) return;
    setState(() => _submitting = true);
    try {
      if (!await _applyServerUrl()) return;
      await ref
          .read(authControllerProvider.notifier)
          .loginWithPasskey(keepSignedIn: _keepSignedIn);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _socialLogin(AuthProviderInfo provider) async {
    if (_submitting) return;
    setState(() => _submitting = true);
    try {
      if (!await _applyServerUrl()) return;
      final uri = ref
          .read(authControllerProvider.notifier)
          .beginSocialLogin(provider.slug, keepSignedIn: _keepSignedIn);
      final opened = await ref.read(externalUrlLauncherProvider)(uri);
      if (!opened && mounted) {
        ScaffoldMessenger.maybeOf(context)?.showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.authSocialOpenFailed),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  TextStyle _fieldStyle(HoomiColors colors) =>
      TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: colors.ink);

  String? _connectionLabel(AppLocalizations l10n) {
    return switch (_connectionState) {
      _ConnectionState.connected => l10n.connected,
      _ConnectionState.unreachable => l10n.serverNotReachable,
      _ConnectionState.invalid => l10n.invalidServerUrlError,
      _ => null,
    };
  }

  /// Persists the typed server URL and rebuilds the HTTP client for it.
  /// Returns false (and flags the field) when the URL is not usable.
  Future<bool> _applyServerUrl() async {
    final validation = validateServerUrl(_serverController.text);
    if (!validation.isValid || validation.normalizedValue == null) {
      setState(() => _connectionState = _ConnectionState.invalid);
      return false;
    }
    await ref
        .read(serverConfigControllerProvider.notifier)
        .saveServerUrl(validation.normalizedValue!);
    if (!mounted) return false;
    ref.invalidate(dioProvider);
    ref.invalidate(authRepositoryProvider);
    return true;
  }

  Future<void> _checkConnection() async {
    if (_connectionState == _ConnectionState.checking) return;
    setState(() => _connectionState = _ConnectionState.checking);
    if (!await _applyServerUrl()) return;

    bool connected;
    try {
      connected = await ref.read(authRepositoryProvider).checkServerStatus();
    } catch (e) {
      // Offline, DNS failure, TLS error, not a Hoomi server…
      printLog('[LoginScreen] server check failed: $e');
      connected = false;
    }
    if (!mounted) return;
    setState(() {
      _connectionState = connected
          ? _ConnectionState.connected
          : _ConnectionState.unreachable;
    });
  }

  Future<void> _submit() async {
    if (_submitting ||
        _cooldownSeconds > 0 ||
        ref.read(authControllerProvider).status == AuthStatus.authenticating) {
      return;
    }
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _submitting = true);
    try {
      if (!await _applyServerUrl()) return;
      await ref
          .read(authControllerProvider.notifier)
          .login(
            email: _emailController.text.trim(),
            password: _passwordController.text,
            keepSignedIn: _keepSignedIn,
          );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
    // A successful sign-in navigates away and disposes this screen.
    if (!mounted) return;

    final result = ref.read(authControllerProvider);
    if (result.status != AuthStatus.failure) {
      // Signed in (or on to 2FA / blocked): let password managers save.
      TextInput.finishAutofillContext();
      return;
    }
    switch (result.errorKind) {
      case AuthErrorKind.rateLimited:
        _startCooldown(result.retryAfter?.inSeconds.clamp(1, 300) ?? 30);
      case AuthErrorKind.invalidCredentials:
        _failureCount++;
        final delay = _cooldownFor(_failureCount);
        if (delay > 0) _startCooldown(delay);
      default:
        break;
    }
  }
}

/// "Keep me signed in" checkbox whose label is part of the tap target.
class _KeepSignedInToggle extends StatelessWidget {
  const _KeepSignedInToggle({
    required this.value,
    required this.label,
    required this.onChanged,
  });

  final bool value;
  final String label;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return MergeSemantics(
      child: InkWell(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        onTap: onChanged == null ? null : () => onChanged!(!value),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Checkbox(
                value: value,
                onChanged: onChanged == null
                    ? null
                    : (v) => onChanged!(v ?? false),
                fillColor: WidgetStateProperty.resolveWith(
                  (states) => states.contains(WidgetState.selected)
                      ? colors.accent
                      : null,
                ),
              ),
              Flexible(
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: HoomiSpacing.sm,
                  ),
                  child: Text(
                    label,
                    style: TextStyle(fontSize: 13, color: colors.inkSoft),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
