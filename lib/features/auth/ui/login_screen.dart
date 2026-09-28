import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/api/server_config_provider.dart';
import '../../../core/api/server_url.dart';
import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../auth_controller.dart';
import '../data/auth_repository.dart';
import '../models/auth_models.dart';
import 'auth_error_banner.dart';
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

  bool _didSeedServer = false;
  bool _keepSignedIn = false;
  bool _obscurePassword = true;
  _ConnectionState _connectionState = _ConnectionState.idle;
  int _failureCount = 0;
  int _cooldownSeconds = 0;
  Timer? _cooldownTimer;
  List<OidcProvider> _oidcProviders = [];

  @override
  void initState() {
    super.initState();
    _loadOidcProviders();
  }

  Future<void> _loadOidcProviders() async {
    try {
      final providers = await ref
          .read(authRepositoryProvider)
          .fetchOidcProviders();
      if (mounted) setState(() => _oidcProviders = providers);
    } catch (e) {
      // Silent failure — OIDC section simply won't appear
      printLog('[LoginScreen] OIDC providers load failed: $e');
    }
  }

  Future<void> _launchOidc(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  int _cooldownFor(int failures) {
    if (failures >= 10) return 30;
    if (failures >= 5) return 10;
    if (failures >= 3) return 5;
    return 0;
  }

  void _startCooldown(int seconds) {
    setState(() => _cooldownSeconds = seconds);
    _cooldownTimer?.cancel();
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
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
    super.dispose();
  }

  InputDecoration _fieldDecoration(HoomiColors colors, {Widget? suffixIcon}) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: colors.hairlineSoft),
    );
    return InputDecoration(
      filled: true,
      fillColor: colors.surfaceAlt,
      floatingLabelBehavior: FloatingLabelBehavior.never,
      labelText: null,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      border: border,
      enabledBorder: border,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colors.accent, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colors.danger),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colors.danger, width: 1.5),
      ),
      suffixIcon: suffixIcon,
    );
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
    final isSubmitting = authState.status == AuthStatus.authenticating;
    final showBackendError =
        authState.status == AuthStatus.failure &&
        authState.errorMessage == 'login';

    final eyeButton = IconButton(
      tooltip: _obscurePassword ? l10n.showPassword : l10n.hidePassword,
      onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
      icon: Icon(
        _obscurePassword
            ? Icons.visibility_off_outlined
            : Icons.visibility_outlined,
        color: colors.inkMuted,
      ),
    );

    return AuthFormShell(
      title: l10n.loginHeading,
      subtitle: l10n.loginBody,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (showBackendError) ...[
              AuthErrorBanner(message: l10n.loginBackendError),
              const SizedBox(height: HoomiSpacing.md),
            ],

            // SERVER URL field
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.serverUrl.toUpperCase(),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                    color: colors.inkMuted,
                  ),
                ),
                const SizedBox(height: 4),
                TextFormField(
                  key: const Key('login.server'),
                  controller: _serverController,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: colors.ink,
                  ),
                  decoration: _fieldDecoration(colors),
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    final result = validateServerUrl(value ?? '');
                    if (!result.isValid) {
                      return l10n.invalidServerUrlError;
                    }
                    return null;
                  },
                  onChanged: (_) {
                    setState(() {
                      _connectionState = _ConnectionState.idle;
                    });
                  },
                ),
              ],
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
                  onPressed: isSubmitting ? null : _checkConnection,
                  child: Text(
                    _connectionState == _ConnectionState.checking
                        ? l10n.connectionChecking
                        : l10n.checkServerConnection,
                  ),
                ),
                if (_connectionState == _ConnectionState.connected)
                  Chip(
                    label: Text(
                      l10n.connected,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: colors.success,
                      ),
                    ),
                    backgroundColor: colors.success.withValues(alpha: 0.15),
                    padding: EdgeInsets.zero,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  )
                else if (_connectionLabel(l10n) case final label?)
                  Chip(label: Text(label)),
              ],
            ),
            const SizedBox(height: 8),

            // EMAIL ADDRESS field
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.email.toUpperCase(),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                    color: colors.inkMuted,
                  ),
                ),
                const SizedBox(height: 4),
                TextFormField(
                  key: const Key('login.email'),
                  controller: _emailController,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: colors.ink,
                  ),
                  decoration: _fieldDecoration(colors),
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) return l10n.loginEmailRequired;
                    if (!RegExp(
                      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                    ).hasMatch(trimmed))
                      return l10n.emailInvalidFormat;
                    return null;
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),

            // PASSWORD field
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.password.toUpperCase(),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                    color: colors.inkMuted,
                  ),
                ),
                const SizedBox(height: 4),
                TextFormField(
                  key: const Key('login.password'),
                  controller: _passwordController,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: colors.ink,
                  ),
                  decoration: _fieldDecoration(colors, suffixIcon: eyeButton),
                  obscureText: _obscurePassword,
                  validator: (value) {
                    return (value == null || value.isEmpty)
                        ? l10n.loginPasswordRequired
                        : null;
                  },
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),

            // Remember me + Forgot? row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        value: _keepSignedIn,
                        onChanged: isSubmitting
                            ? null
                            : (v) => setState(() => _keepSignedIn = v ?? false),
                        fillColor: WidgetStateProperty.resolveWith(
                          (states) => states.contains(WidgetState.selected)
                              ? colors.accent
                              : null,
                        ),
                      ),
                      Flexible(
                        child: Text(
                          l10n.keepMeSignedIn,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: colors.inkSoft,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: widget.onResetPassword,
                  child: Text(
                    'Forgot?',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: colors.accent,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Sign In CTA
            SizedBox(
              width: double.infinity,
              height: 44,
              child: FilledButton(
                key: const Key('login.submit'),
                onPressed: _cooldownSeconds > 0 || isSubmitting
                    ? null
                    : _submit,
                child: Text(
                  _cooldownSeconds > 0
                      ? 'Try again in ${_cooldownSeconds}s'
                      : isSubmitting
                      ? l10n.signingIn
                      : l10n.signInToHoomi,
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),

            // Footer
            Center(
              child: RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: colors.inkSoft,
                  ),
                  children: [
                    TextSpan(text: '${l10n.newToHoomi} '),
                    TextSpan(
                      text: l10n.createAccount,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: colors.accent,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = isSubmitting ? null : widget.onCreateAccount,
                    ),
                  ],
                ),
              ),
            ),

            // OIDC grid
            if (_oidcProviders.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.md),
              _OrContinueWithDivider(label: l10n.orContinueWith),
              const SizedBox(height: 16),
              if (_oidcProviders.length == 2)
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: isSubmitting
                            ? null
                            : () => _launchOidc(_oidcProviders[0].redirectUrl),
                        child: Text(_oidcProviders[0].name),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: isSubmitting
                            ? null
                            : () => _launchOidc(_oidcProviders[1].redirectUrl),
                        child: Text(_oidcProviders[1].name),
                      ),
                    ),
                  ],
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _oidcProviders
                      .map(
                        (p) => FractionallySizedBox(
                          widthFactor: 0.48,
                          child: OutlinedButton(
                            onPressed: isSubmitting
                                ? null
                                : () => _launchOidc(p.redirectUrl),
                            child: Text(p.name),
                          ),
                        ),
                      )
                      .toList(),
                ),
            ],
          ],
        ),
      ),
    );
  }

  String? _connectionLabel(AppLocalizations l10n) {
    return switch (_connectionState) {
      _ConnectionState.connected => l10n.connected,
      _ConnectionState.unreachable => l10n.serverNotReachable,
      _ConnectionState.invalid => l10n.invalidServerUrlError,
      _ => null,
    };
  }

  Future<void> _checkConnection() async {
    final l10n = AppLocalizations.of(context)!;
    final validation = validateServerUrl(_serverController.text);
    if (!validation.isValid || validation.normalizedValue == null) {
      setState(() {
        _connectionState = _ConnectionState.invalid;
      });
      return;
    }

    setState(() {
      _connectionState = _ConnectionState.checking;
    });

    await ref
        .read(serverConfigControllerProvider.notifier)
        .saveServerUrl(validation.normalizedValue!);
    ref.invalidate(dioProvider);
    ref.invalidate(authRepositoryProvider);

    final connected = await ref
        .read(authRepositoryProvider)
        .checkServerStatus();
    if (!mounted) {
      return;
    }

    setState(() {
      _connectionState = connected
          ? _ConnectionState.connected
          : _ConnectionState.unreachable;
    });

    if (!connected && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.serverNotReachable)));
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final validation = validateServerUrl(_serverController.text);
    if (!validation.isValid || validation.normalizedValue == null) {
      setState(() {
        _connectionState = _ConnectionState.invalid;
      });
      return;
    }

    await ref
        .read(serverConfigControllerProvider.notifier)
        .saveServerUrl(validation.normalizedValue!);
    ref.invalidate(dioProvider);
    ref.invalidate(authRepositoryProvider);

    await ref
        .read(authControllerProvider.notifier)
        .login(
          email: _emailController.text.trim(),
          password: _passwordController.text,
          keepSignedIn: _keepSignedIn,
        );

    final result = ref.read(authControllerProvider);
    if (result.status == AuthStatus.failure ||
        result.status == AuthStatus.blocked) {
      _failureCount++;
      final delay = _cooldownFor(_failureCount);
      if (delay > 0) _startCooldown(delay);
    }
  }
}

class _OrContinueWithDivider extends StatelessWidget {
  const _OrContinueWithDivider({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
          child: Text(label, style: Theme.of(context).textTheme.bodySmall),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}
