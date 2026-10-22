import 'dart:async';

import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/custom_headers.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/server_config_provider.dart';
import '../../../core/api/server_url.dart';
import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/legal_links.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../settings/ui/widgets/custom_headers_sheet.dart';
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
  bool _serverExpanded = false;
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
    final g = context.glass;
    final authState = ref.watch(authControllerProvider);
    final serverConfig = ref.watch(serverConfigControllerProvider);

    serverConfig.whenData((state) {
      if (!_didSeedServer) {
        _serverController.text = state.currentBaseUrl;
        _didSeedServer = true;
      }
    });

    final validation = validateServerUrl(_serverController.text);
    final httpPolicy = insecureServerPolicy(
      validation,
      platform: defaultTargetPlatform,
    );
    final showInsecureWarning = validation.isInsecure;
    final isSubmitting =
        _submitting || authState.status == AuthStatus.authenticating;
    final showBackendError =
        authState.status == AuthStatus.failure &&
        authState.errorMessage == 'login';
    final isChecking = _connectionState == _ConnectionState.checking;
    final customHeaders = ref.watch(customHeadersProvider);
    // The field opens itself when the server is the likely problem, and
    // stays open (latched) so it doesn't vanish while being edited.
    final serverOpen = _serverExpanded =
        _serverExpanded ||
        (_didSeedServer &&
            (!validation.isValid ||
                httpPolicy == InsecureServerPolicy.blockedOnIos)) ||
        _connectionState == _ConnectionState.invalid ||
        (showBackendError && authState.errorKind == AuthErrorKind.network);
    final insecureWarning = Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 4, 0),
      child: Text(
        switch (httpPolicy) {
          InsecureServerPolicy.ok => l10n.insecureHttpWarning,
          InsecureServerPolicy.warnPublicHttp => l10n.serverInsecurePublicHttp,
          InsecureServerPolicy.blockedOnIos => l10n.serverHttpBlockedIos,
        },
        style: hText(
          context,
          13.5,
          color: httpPolicy == InsecureServerPolicy.blockedOnIos
              ? g.danger.fg
              : g.warn.fg,
        ),
      ),
    );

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

              AuthFieldLabel(l10n.email),
              TextFormField(
                key: const Key('login.email'),
                controller: _emailController,
                focusNode: _emailFocus,
                enabled: !isSubmitting,
                style: authFieldStyle(context),
                decoration: authFieldDecoration(context),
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
                style: authFieldStyle(context),
                decoration: authFieldDecoration(
                  context,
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
                    HButton.ghost(
                      label: l10n.forgotPassword,
                      onPressed: isSubmitting ? null : widget.onResetPassword,
                    ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),

              // Server: collapsed to one row under the credentials; most
              // people never change it.
              if (serverOpen) ...[
                AuthFieldLabel(l10n.serverUrl),
                TextFormField(
                  key: const Key('login.server'),
                  controller: _serverController,
                  enabled: !isSubmitting,
                  style: authFieldStyle(context),
                  decoration: authFieldDecoration(context),
                  keyboardType: TextInputType.url,
                  autocorrect: false,
                  enableSuggestions: false,
                  autofillHints: const [AutofillHints.url],
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) => _emailFocus.requestFocus(),
                  validator: (value) {
                    final result = validateServerUrl(value ?? '');
                    if (!result.isValid) return l10n.invalidServerUrlError;
                    final policy = insecureServerPolicy(
                      result,
                      platform: defaultTargetPlatform,
                    );
                    return policy == InsecureServerPolicy.blockedOnIos
                        ? l10n.serverHttpBlockedIos
                        : null;
                  },
                  onChanged: (_) {
                    setState(() => _connectionState = _ConnectionState.idle);
                  },
                ),
                if (showInsecureWarning) insecureWarning,
                const SizedBox(height: HoomiSpacing.sm),
                Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.sm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    HButton.glass(
                      icon: Icons.wifi_find_rounded,
                      loading: isChecking,
                      label: isChecking
                          ? l10n.connectionChecking
                          : l10n.checkServerConnection,
                      onPressed: isSubmitting ? null : _checkConnection,
                    ),
                    HButton.ghost(
                      key: const Key('login.customHeaders'),
                      icon: Icons.tune_rounded,
                      label: customHeaders.isEmpty
                          ? l10n.customHeaders
                          : '${l10n.customHeaders} (${customHeaders.length})',
                      onPressed: isSubmitting ? null : _editCustomHeaders,
                    ),
                    ?_connectionResult(context, l10n),
                  ],
                ),
              ] else ...[
                _ServerRow(
                  host: _hostOf(_serverController.text),
                  enabled: !isSubmitting,
                  onTap: () {
                    setState(() => _serverExpanded = true);
                    _checkConnection();
                  },
                ),
                if (showInsecureWarning) insecureWarning,
              ],
              const SizedBox(height: HoomiSpacing.lg),

              HButton(
                key: const Key('login.submit'),
                full: true,
                onPressed: _cooldownSeconds > 0 || isSubmitting
                    ? null
                    : _submit,
                label: _cooldownSeconds > 0
                    ? l10n.authRetryInSeconds(_cooldownSeconds)
                    : isSubmitting
                    ? l10n.signingIn
                    : l10n.signInToHoomi,
              ),
              const SizedBox(height: HoomiSpacing.sm),

              if (passkeysSupportedPlatform) ...[
                HButton.glass(
                  key: const Key('login.passkey'),
                  full: true,
                  icon: Icons.fingerprint_rounded,
                  label: l10n.authPasskeySignIn,
                  onPressed: _cooldownSeconds > 0 || isSubmitting
                      ? null
                      : _passkeyLogin,
                ),
                const SizedBox(height: HoomiSpacing.sm),
              ],

              ..._socialButtons(l10n, disabled: isSubmitting),

              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    l10n.newToHoomi,
                    style: hText(context, 14.5, color: g.inkSoft),
                  ),
                  HButton.ghost(
                    label: l10n.createAccount,
                    onPressed: isSubmitting ? null : widget.onCreateAccount,
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.xs),
              const LegalFooterLinks(),
            ],
          ),
        ),
      ),
    );
  }

  /// "or continue with" + one button per provider from `GET /status` (A1).
  /// Nothing while loading or when the server offers none.
  List<Widget> _socialButtons(AppLocalizations l10n, {required bool disabled}) {
    final providers =
        ref.watch(socialAuthProvidersProvider).valueOrNull ?? const [];
    if (providers.isEmpty) return const [];
    final g = context.glass;
    return [
      const SizedBox(height: HoomiSpacing.sm),
      Row(
        children: [
          Expanded(child: Divider(color: g.hair)),
          Flexible(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
              child: Text(
                l10n.authSocialDivider,
                textAlign: TextAlign.center,
                style: hText(context, 13.5, color: g.inkSoft),
              ),
            ),
          ),
          Expanded(child: Divider(color: g.hair)),
        ],
      ),
      const SizedBox(height: HoomiSpacing.md),
      for (final provider in providers) ...[
        HButton.glass(
          key: Key('login.social.${provider.slug}'),
          full: true,
          label: _socialLabel(l10n, provider),
          onPressed: disabled ? null : () => _socialLogin(provider),
        ),
        const SizedBox(height: HoomiSpacing.sm),
      ],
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

  /// Host (and explicit port) of [url] for the collapsed server row.
  String _hostOf(String url) {
    final uri = Uri.tryParse(url.trim());
    final host = uri?.host ?? '';
    if (host.isEmpty) return url.trim();
    return uri!.hasPort ? '$host:${uri.port}' : host;
  }

  /// Result of the last connection check: a pill for reachable /
  /// unreachable, a danger line for an unusable URL.
  Widget? _connectionResult(BuildContext context, AppLocalizations l10n) {
    final Widget result = switch (_connectionState) {
      _ConnectionState.connected => HPill(
        tone: HTone.ok,
        icon: Icons.check_circle_rounded,
        label: l10n.connected,
      ),
      _ConnectionState.unreachable => HPill(
        tone: HTone.danger,
        icon: Icons.error_rounded,
        label: l10n.serverNotReachable,
      ),
      _ConnectionState.invalid => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_rounded, size: 18, color: context.glass.danger.fg),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              l10n.invalidServerUrlError,
              style: hText(
                context,
                13.5,
                weight: FontWeight.w700,
                color: context.glass.danger.fg,
              ),
            ),
          ),
        ],
      ),
      _ => const SizedBox.shrink(),
    };
    if (result is SizedBox) return null;
    return Semantics(liveRegion: true, child: result);
  }

  /// Persists the typed server URL and rebuilds the HTTP client for it.
  /// Returns false (and flags the field) when the URL is not usable.
  Future<bool> _applyServerUrl() async {
    final validation = validateServerUrl(_serverController.text);
    if (!validation.isValid ||
        validation.normalizedValue == null ||
        insecureServerPolicy(validation, platform: defaultTargetPlatform) ==
            InsecureServerPolicy.blockedOnIos) {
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

  Future<void> _editCustomHeaders() async {
    await showCustomHeadersSheet(context);
    // The old connection result was for the old headers.
    if (mounted) setState(() => _connectionState = _ConnectionState.idle);
  }

  Future<void> _checkConnection() async {
    if (_connectionState == _ConnectionState.checking) return;
    final checked = _serverController.text;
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
    // Edited meanwhile (which reset the state to idle): the result is for
    // the old URL, so drop it instead of showing a stale pill.
    if (!mounted || _serverController.text != checked) return;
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

/// Collapsed server: "Server: {host} · Change" in a field-style pill.
class _ServerRow extends StatelessWidget {
  const _ServerRow({
    required this.host,
    required this.enabled,
    required this.onTap,
  });

  final String host;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final pill = BorderRadius.circular(999);
    return MergeSemantics(
      child: Semantics(
        button: true,
        enabled: enabled,
        child: Material(
          key: const Key('login.serverRow'),
          color: g.field,
          shape: RoundedRectangleBorder(
            borderRadius: pill,
            side: BorderSide(color: g.hair),
          ),
          child: InkWell(
            borderRadius: pill,
            onTap: enabled ? onTap : null,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 18, 8),
                child: Row(
                  children: [
                    Icon(Icons.dns_rounded, size: 20, color: g.inkMuted),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.loginServerRow(host),
                        style: hText(context, 14.5, color: g.inkSoft),
                      ),
                    ),
                    ExcludeSemantics(
                      child: Text(
                        ' · ',
                        style: hText(context, 14.5, color: g.inkMuted),
                      ),
                    ),
                    Text(
                      l10n.loginServerChange,
                      style: hText(
                        context,
                        14.5,
                        weight: FontWeight.w800,
                        color: g.accentText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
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
    final g = context.glass;
    return MergeSemantics(
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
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
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                side: BorderSide(color: g.inkMuted, width: 1.5),
                fillColor: WidgetStateProperty.resolveWith(
                  (states) =>
                      states.contains(WidgetState.selected) ? g.accent : null,
                ),
                checkColor: g.accentInk,
              ),
              Flexible(
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: HoomiSpacing.sm,
                  ),
                  child: Text(
                    label,
                    style: hText(context, 14.5, color: g.inkSoft),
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
