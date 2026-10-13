// `/wardrobe/ai/settings` (Wave 7) — owner-only AI provider settings. The
// GET 403s for members (WR52), so a member sees an owner-only state.
//
// PUT is a full replace: the controller always sends the whole object.
// Validation mirrors the backend (`request_timeout_seconds` 5–600, `model`
// required when the provider is on, http(s) `base_url` without
// userinfo/query/fragment) so most mistakes are caught inline before a
// round trip; server field errors are mapped back onto the same fields.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_ai_settings_controller.dart';
import '../../controllers/wardrobe_mutation_status.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_ai_models.dart';
import 'wardrobe_ai_labels.dart';
import 'wardrobe_ai_status_chip.dart';

/// Whether [value] is an acceptable `base_url` (blank is allowed).
bool isValidWardrobeAiBaseUrl(String value) {
  if (value.isEmpty) return true;
  final uri = Uri.tryParse(value);
  return uri != null &&
      (uri.scheme == 'http' || uri.scheme == 'https') &&
      uri.host.isNotEmpty &&
      uri.userInfo.isEmpty &&
      !uri.hasQuery &&
      !uri.hasFragment;
}

class WardrobeAiSettingsScreen extends ConsumerStatefulWidget {
  const WardrobeAiSettingsScreen({super.key});

  @override
  ConsumerState<WardrobeAiSettingsScreen> createState() =>
      _WardrobeAiSettingsScreenState();
}

class _WardrobeAiSettingsScreenState
    extends ConsumerState<WardrobeAiSettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _baseUrlCtrl = TextEditingController();
  final _modelCtrl = TextEditingController();
  final _timeoutCtrl = TextEditingController();
  final _apiKeyCtrl = TextEditingController();
  bool _providerEnabled = false;
  bool _hydrated = false;

  /// Server-side field errors from the last save, keyed by wire field.
  Map<String, List<String>> _serverFieldErrors = const {};

  @override
  void dispose() {
    _baseUrlCtrl.dispose();
    _modelCtrl.dispose();
    _timeoutCtrl.dispose();
    _apiKeyCtrl.dispose();
    super.dispose();
  }

  void _hydrate(WardrobeAiSettings settings) {
    if (_hydrated) return;
    _hydrated = true;
    _baseUrlCtrl.text = settings.baseUrl;
    _modelCtrl.text = settings.model;
    _timeoutCtrl.text = settings.requestTimeoutSeconds.toString();
    _providerEnabled = settings.providerEnabled;
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  String _saveErrorMessage(Object? error, AppLocalizations l10n) {
    if (error is ValidationException) {
      return l10n.wardrobeAiSettingsInvalidInput;
    }
    // 503: an api_key was sent but the host has no credential storage.
    final settings = ref.read(wardrobeAiSettingsControllerProvider).settings;
    if (error is ServerException &&
        settings != null &&
        !settings.credentialStorageAvailable) {
      return l10n.wardrobeAiCredentialStorageUnavailable;
    }
    return l10n.wardrobeAiSettingsSaveError;
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _serverFieldErrors = const {});
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final timeout = int.parse(_timeoutCtrl.text.trim());
    final apiKeyInput = _apiKeyCtrl.text.trim();
    final notifier = ref.read(wardrobeAiSettingsControllerProvider.notifier);
    final ok = await notifier.save(
      baseUrl: _baseUrlCtrl.text.trim(),
      model: _modelCtrl.text.trim(),
      requestTimeoutSeconds: timeout,
      providerEnabled: _providerEnabled,
      apiKey: apiKeyInput.isEmpty ? null : apiKeyInput,
    );
    if (!mounted) return;
    final state = ref.read(wardrobeAiSettingsControllerProvider);
    if (ok) {
      _apiKeyCtrl.clear();
      // The server may have changed flags (e.g. forced off) — mirror it.
      setState(() => _providerEnabled = state.settings!.providerEnabled);
      _showSnack(l10n.wardrobeAiSettingsSaveSuccess);
    } else {
      final error = state.saveError;
      if (error is ValidationException) {
        setState(() => _serverFieldErrors = error.fieldErrors);
        _formKey.currentState?.validate();
      }
      _showSnack(_saveErrorMessage(error, l10n));
    }
    notifier.clearSaveFeedback();
  }

  Future<void> _clearApiKey() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.wardrobeAiSettingsClearKeyConfirmTitle),
        content: Text(l10n.wardrobeAiSettingsClearKeyConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.wardrobeAiSettingsClearKeyAction),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final current = ref.read(wardrobeAiSettingsControllerProvider).settings;
    final notifier = ref.read(wardrobeAiSettingsControllerProvider.notifier);
    final ok = await notifier.save(
      baseUrl: _baseUrlCtrl.text.trim(),
      model: _modelCtrl.text.trim(),
      requestTimeoutSeconds:
          int.tryParse(_timeoutCtrl.text.trim()) ??
          current?.requestTimeoutSeconds ??
          90,
      // The backend forces provider/generative off when the key is cleared.
      providerEnabled: false,
      clearApiKey: true,
    );
    if (!mounted) return;
    final state = ref.read(wardrobeAiSettingsControllerProvider);
    if (ok) {
      setState(() {
        _apiKeyCtrl.clear();
        _providerEnabled = state.settings!.providerEnabled;
      });
      _showSnack(l10n.wardrobeAiSettingsKeyCleared);
    } else {
      _showSnack(_saveErrorMessage(state.saveError, l10n));
    }
    notifier.clearSaveFeedback();
  }

  Future<void> _setFlag(Future<bool> Function() call) async {
    final ok = await call();
    if (!ok && mounted) {
      _showSnack(AppLocalizations.of(context)!.wardrobeAiSettingsFlagError);
    }
  }

  Future<void> _test() async {
    await ref
        .read(wardrobeAiSettingsControllerProvider.notifier)
        .test(
          draftBaseUrl: _baseUrlCtrl.text.trim(),
          draftApiKey: _apiKeyCtrl.text.trim(),
          draftModel: _modelCtrl.text.trim(),
        );
  }

  String? _serverError(String field, String message) =>
      (_serverFieldErrors[field]?.isNotEmpty ?? false) ? message : null;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManageAI;
    // WR52: `GET /ai/settings` 403s for members — never even load it.
    if (!canManage) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.wardrobeAiSettingsTitle)),
        body: EmptyStateView(
          icon: Icons.lock_outline,
          title: l10n.wardrobeAiSettingsOwnerOnly,
        ),
      );
    }
    final state = ref.watch(wardrobeAiSettingsControllerProvider);
    final saving = state.saveStatus == WardrobeMutationStatus.submitting;
    final testing = state.testStatus == WardrobeMutationStatus.submitting;
    final editable = canManage && !saving;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wardrobeAiSettingsTitle)),
      body: SafeArea(
        child: Builder(
          builder: (context) {
            if (state.loading && state.settings == null) {
              return const LoadingView();
            }
            if (state.error != null && state.settings == null) {
              return ErrorView(
                message: l10n.wardrobeAiSettingsLoadError,
                onRetry: () => ref
                    .read(wardrobeAiSettingsControllerProvider.notifier)
                    .load(),
              );
            }
            final settings = state.settings!;
            _hydrate(settings);

            return LayoutBuilder(
              builder: (context, constraints) => Form(
                key: _formKey,
                child: ListView(
                  padding: wardrobeAiListPadding(constraints.maxWidth),
                  children: [
                    if (!settings.credentialStorageAvailable)
                      _Banner(
                        icon: Icons.key_off_outlined,
                        message: l10n.wardrobeAiCredentialStorageUnavailable,
                        isError: true,
                      ),
                    TextFormField(
                      controller: _baseUrlCtrl,
                      enabled: editable,
                      keyboardType: TextInputType.url,
                      autocorrect: false,
                      decoration: InputDecoration(
                        labelText: l10n.wardrobeAiSettingsBaseUrl,
                        hintText: 'https://…',
                      ),
                      validator: (value) =>
                          !isValidWardrobeAiBaseUrl(value?.trim() ?? '')
                          ? l10n.wardrobeAiSettingsBaseUrlInvalid
                          : _serverError(
                              'base_url',
                              l10n.wardrobeAiSettingsBaseUrlInvalid,
                            ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    TextFormField(
                      controller: _modelCtrl,
                      enabled: editable,
                      autocorrect: false,
                      decoration: InputDecoration(
                        labelText: l10n.wardrobeAiSettingsModel,
                      ),
                      validator: (value) =>
                          _providerEnabled && (value?.trim() ?? '').isEmpty
                          ? l10n.wardrobeAiSettingsModelRequired
                          : _serverError(
                              'model',
                              l10n.wardrobeAiSettingsModelRequired,
                            ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    TextFormField(
                      controller: _timeoutCtrl,
                      enabled: editable,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        labelText: l10n.wardrobeAiSettingsTimeout,
                      ),
                      validator: (value) {
                        final parsed = int.tryParse(value?.trim() ?? '');
                        if (parsed == null || parsed < 5 || parsed > 600) {
                          return l10n.wardrobeAiSettingsTimeoutInvalid;
                        }
                        return _serverError(
                          'request_timeout_seconds',
                          l10n.wardrobeAiSettingsTimeoutInvalid,
                        );
                      },
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    TextFormField(
                      controller: _apiKeyCtrl,
                      enabled: editable && settings.credentialStorageAvailable,
                      obscureText: true,
                      autocorrect: false,
                      enableSuggestions: false,
                      decoration: InputDecoration(
                        labelText: settings.apiKeyConfigured
                            ? l10n.wardrobeAiSettingsApiKeyConfigured
                            : l10n.wardrobeAiSettingsApiKey,
                        suffixIcon: settings.apiKeyConfigured && editable
                            ? IconButton(
                                tooltip: l10n.wardrobeAiSettingsClearApiKey,
                                icon: const Icon(Icons.delete_outline),
                                onPressed: _clearApiKey,
                              )
                            : null,
                      ),
                      validator: (_) => _serverError(
                        'api_key',
                        l10n.wardrobeAiSettingsInvalidInput,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      value: _providerEnabled,
                      onChanged: editable
                          ? (v) => setState(() => _providerEnabled = v)
                          : null,
                      title: Text(l10n.wardrobeAiSettingsProviderEnabled),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      value: settings.generativeEnabled,
                      onChanged: editable && !state.flagSubmitting
                          ? (v) => _setFlag(
                              () => ref
                                  .read(
                                    wardrobeAiSettingsControllerProvider
                                        .notifier,
                                  )
                                  .setGenerativeFlag(v),
                            )
                          : null,
                      title: Text(l10n.wardrobeAiSettingsGenerativeEnabled),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      value: settings.perceptionEnabled,
                      onChanged: editable && !state.flagSubmitting
                          ? (v) => _setFlag(
                              () => ref
                                  .read(
                                    wardrobeAiSettingsControllerProvider
                                        .notifier,
                                  )
                                  .setPerceptionFlag(v),
                            )
                          : null,
                      title: Text(l10n.wardrobeAiSettingsPerceptionEnabled),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    _LastCheckRow(lastCheck: settings.lastCheck),
                    const SizedBox(height: HoomiSpacing.md),
                    if (canManage) ...[
                      OutlinedButton.icon(
                        onPressed: testing || saving ? null : _test,
                        icon: testing
                            ? const SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.network_check),
                        label: Text(l10n.wardrobeAiSettingsTestConnection),
                      ),
                      if (state.testStatus == WardrobeMutationStatus.failure &&
                          state.testResult == null) ...[
                        const SizedBox(height: HoomiSpacing.sm),
                        _Banner(
                          icon: Icons.error_outline,
                          message: l10n.wardrobeAiTestRequestError,
                          isError: true,
                        ),
                      ],
                      if (state.testResult != null) ...[
                        const SizedBox(height: HoomiSpacing.sm),
                        _TestResultCard(
                          result: state.testResult!,
                          onUseModel: editable
                              ? (id) => setState(() => _modelCtrl.text = id)
                              : null,
                        ),
                      ],
                      const SizedBox(height: HoomiSpacing.md),
                      FilledButton(
                        onPressed: saving ? null : _save,
                        child: saving
                            ? const SizedBox.square(
                                dimension: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(l10n.wardrobeAiSettingsSave),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({
    required this.icon,
    required this.message,
    this.isError = false,
  });

  final IconData icon;
  final String message;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final background = isError
        ? scheme.errorContainer
        : scheme.surfaceContainerHighest;
    final foreground = isError
        ? scheme.onErrorContainer
        : scheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
      child: Container(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: foreground, size: 20),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Text(message, style: TextStyle(color: foreground)),
            ),
          ],
        ),
      ),
    );
  }
}

class _LastCheckRow extends StatelessWidget {
  const _LastCheckRow({required this.lastCheck});

  final WardrobeAiLastCheck lastCheck;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final ready = lastCheck.status == 'ready';
    final label = switch (lastCheck.status) {
      'ready' => l10n.wardrobeAiLastCheckReady,
      'error' => l10n.wardrobeAiLastCheckError(
        wardrobeAiErrorCodeLabel(l10n, lastCheck.errorCode),
      ),
      _ => l10n.wardrobeAiLastCheckNever,
    };
    final Color color = switch (lastCheck.status) {
      'ready' =>
        theme.extension<HoomiColors>()?.success ?? theme.colorScheme.primary,
      'error' => theme.colorScheme.error,
      _ => theme.colorScheme.outline,
    };
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          ready
              ? Icons.check_circle
              : lastCheck.status == 'error'
              ? Icons.error_outline
              : Icons.info_outline,
          size: 18,
          color: color,
        ),
        const SizedBox(width: HoomiSpacing.xs),
        Expanded(child: Text(label, style: theme.textTheme.bodySmall)),
      ],
    );
  }
}

class _TestResultCard extends StatelessWidget {
  const _TestResultCard({required this.result, this.onUseModel});

  final WardrobeAiConnectionTestResult result;
  final ValueChanged<String>? onUseModel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final ready = result.status == 'ready';
    final foreground = ready
        ? theme.colorScheme.onPrimaryContainer
        : theme.colorScheme.onErrorContainer;
    return Card(
      margin: EdgeInsets.zero,
      color: ready
          ? theme.colorScheme.primaryContainer
          : theme.colorScheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              ready
                  ? l10n.wardrobeAiTestReady
                  : l10n.wardrobeAiTestError(
                      wardrobeAiErrorCodeLabel(l10n, result.errorCode),
                    ),
              style: theme.textTheme.bodyMedium?.copyWith(color: foreground),
            ),
            if (ready && !result.selectedModelAvailable) ...[
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                l10n.wardrobeAiTestSelectedModelMissing,
                style: theme.textTheme.bodySmall?.copyWith(color: foreground),
              ),
            ],
            if (!result.persisted) ...[
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                l10n.wardrobeAiTestSaveHint,
                style: theme.textTheme.bodySmall?.copyWith(color: foreground),
              ),
            ],
            if (result.models.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.sm),
              if (onUseModel != null)
                Text(
                  l10n.wardrobeAiTestUseModelHint,
                  style: theme.textTheme.bodySmall?.copyWith(color: foreground),
                ),
              const SizedBox(height: HoomiSpacing.xs),
              Wrap(
                spacing: HoomiSpacing.xs,
                runSpacing: HoomiSpacing.xs,
                children: [
                  for (final model in result.models)
                    ActionChip(
                      label: Text(
                        model.displayName.isEmpty
                            ? model.id
                            : model.displayName,
                      ),
                      onPressed: onUseModel == null
                          ? null
                          : () => onUseModel!(model.id),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
