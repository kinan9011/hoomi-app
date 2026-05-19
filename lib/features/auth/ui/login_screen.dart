import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/api/server_config_provider.dart';
import '../../../core/api/server_url.dart';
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
  List<OidcProvider> _oidcProviders = [];

  @override
  void initState() {
    super.initState();
    _loadOidcProviders();
  }

  Future<void> _loadOidcProviders() async {
    try {
      final providers =
          await ref.read(authRepositoryProvider).fetchOidcProviders();
      if (mounted) setState(() => _oidcProviders = providers);
    } catch (_) {
      // Silent failure — OIDC section simply won't appear
    }
  }

  Future<void> _launchOidc(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  void dispose() {
    _serverController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
            TextFormField(
              controller: _serverController,
              decoration: InputDecoration(
                labelText: l10n.serverUrl,
                helperText: l10n.serverUrlHelper,
              ),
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
            if (showInsecureWarning) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.insecureHttpWarning,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            const SizedBox(height: HoomiSpacing.md),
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
                if (_connectionLabel(l10n) case final label?)
                  Chip(label: Text(label)),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _emailController,
              decoration: InputDecoration(labelText: l10n.email),
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: (value) {
                final trimmed = value?.trim() ?? '';
                if (trimmed.isEmpty) return l10n.loginEmailRequired;
                if (!trimmed.contains('@')) return l10n.loginEmailInvalid;
                return null;
              },
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _passwordController,
              decoration: InputDecoration(
                labelText: l10n.password,
                suffixIcon: IconButton(
                  tooltip: _obscurePassword
                      ? l10n.showPassword
                      : l10n.hidePassword,
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
              obscureText: _obscurePassword,
              validator: (value) {
                if (value == null || value.isEmpty) return l10n.loginPasswordRequired;
                return null;
              },
            ),
            const SizedBox(height: HoomiSpacing.sm),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _keepSignedIn,
              onChanged: isSubmitting
                  ? null
                  : (value) {
                      setState(() {
                        _keepSignedIn = value ?? false;
                      });
                    },
              title: Text(l10n.keepMeSignedIn),
              controlAffinity: ListTileControlAffinity.leading,
            ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                onPressed: widget.onResetPassword,
                child: Text(l10n.resetPassword),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            FilledButton(
              onPressed: isSubmitting ? null : _submit,
              child: Text(isSubmitting ? l10n.signingIn : l10n.signInToHoomi),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(child: Text(l10n.newToHoomi)),
                TextButton(
                  onPressed: isSubmitting ? null : widget.onCreateAccount,
                  child: Text(l10n.createAccount),
                ),
              ],
            ),
            if (_oidcProviders.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.md),
              _OrContinueWithDivider(label: l10n.orContinueWith),
              const SizedBox(height: HoomiSpacing.sm),
              ..._oidcProviders.map(
                (p) => Padding(
                  padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                  child: OutlinedButton(
                    onPressed: isSubmitting ? null : () => _launchOidc(p.redirectUrl),
                    child: Text(p.name),
                  ),
                ),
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
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}
