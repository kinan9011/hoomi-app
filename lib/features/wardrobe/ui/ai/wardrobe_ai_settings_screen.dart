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
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../shell/widgets/glass_top_bar.dart';
import '../../controllers/wardrobe_ai_settings_controller.dart';
import '../../controllers/wardrobe_mutation_status.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_ai_models.dart';
import 'wardrobe_ai_labels.dart';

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

  void _showSnack(String message, {bool error = false}) => showHToast(
    context,
    message,
    icon: error ? Icons.error_outline_rounded : Icons.check_circle_rounded,
  );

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
      _showSnack(_saveErrorMessage(error, l10n), error: true);
    }
    notifier.clearSaveFeedback();
  }

  Future<void> _clearApiKey() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await ConfirmDeleteSheet.show(
      context,
      icon: Icons.key_off_outlined,
      title: l10n.wardrobeAiSettingsClearKeyConfirmTitle,
      description: l10n.wardrobeAiSettingsClearKeyConfirmBody,
      destructiveLabel: l10n.wardrobeAiSettingsClearKeyAction,
      keepLabel: l10n.cancel,
    );
    if (!confirmed || !mounted) return;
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
      _showSnack(_saveErrorMessage(state.saveError, l10n), error: true);
    }
    notifier.clearSaveFeedback();
  }

  Future<void> _setFlag(Future<bool> Function() call) async {
    final ok = await call();
    if (!ok && mounted) {
      _showSnack(
        AppLocalizations.of(context)!.wardrobeAiSettingsFlagError,
        error: true,
      );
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

  /// Label + [HToggle] row; a null [onChanged] shows it disabled.
  Widget _switchRow(String label, bool value, ValueChanged<bool>? onChanged) {
    return HRow(
      title: Text(label),
      onTap: onChanged == null ? null : () => onChanged(!value),
      trailing: IgnorePointer(
        ignoring: onChanged == null,
        child: Opacity(
          opacity: onChanged == null ? 0.5 : 1,
          child: HToggle(
            value: value,
            semanticLabel: label,
            onChanged: onChanged ?? (_) {},
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManageAI;
    final top = shellTopBar(context);
    final title = BigTitle(
      title: l10n.wardrobeAiSettingsTitle,
      module: HoomiModule.wardrobe,
    );
    // WR52: `GET /ai/settings` 403s for members — never even load it.
    if (!canManage) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: GlassScreen(
          top: top,
          children: [
            title,
            EmptyStateView(
              icon: Icons.lock_outline,
              title: l10n.wardrobeAiSettingsOwnerOnly,
            ),
          ],
        ),
      );
    }
    final state = ref.watch(wardrobeAiSettingsControllerProvider);
    final notifier = ref.read(wardrobeAiSettingsControllerProvider.notifier);
    final saving = state.saveStatus == WardrobeMutationStatus.submitting;
    final testing = state.testStatus == WardrobeMutationStatus.submitting;
    final editable = !saving;

    Widget body;
    if (state.loading && state.settings == null) {
      body = const SizedBox(height: 320, child: LoadingView());
    } else if (state.error != null && state.settings == null) {
      body = ErrorView(
        message: l10n.wardrobeAiSettingsLoadError,
        onRetry: notifier.load,
      );
    } else {
      final settings = state.settings!;
      _hydrate(settings);
      body = Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!settings.credentialStorageAvailable)
              HBanner(
                tone: HTone.danger,
                icon: Icons.key_off_outlined,
                title: l10n.wardrobeAiCredentialStorageUnavailable,
                margin: const EdgeInsets.only(bottom: 16),
              ),
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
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
                  const SizedBox(height: 12),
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
                  const SizedBox(height: 12),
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
                  const SizedBox(height: 12),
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
                ],
              ),
            ),
            const SizedBox(height: 16),
            GlassList(
              children: [
                _switchRow(
                  l10n.wardrobeAiSettingsProviderEnabled,
                  _providerEnabled,
                  editable ? (v) => setState(() => _providerEnabled = v) : null,
                ),
                _switchRow(
                  l10n.wardrobeAiSettingsGenerativeEnabled,
                  settings.generativeEnabled,
                  editable && !state.flagSubmitting
                      ? (v) => _setFlag(() => notifier.setGenerativeFlag(v))
                      : null,
                ),
                _switchRow(
                  l10n.wardrobeAiSettingsPerceptionEnabled,
                  settings.perceptionEnabled,
                  editable && !state.flagSubmitting
                      ? (v) => _setFlag(() => notifier.setPerceptionFlag(v))
                      : null,
                ),
              ],
            ),
            const SizedBox(height: 16),
            _LastCheckRow(lastCheck: settings.lastCheck),
            const SizedBox(height: 16),
            HButton.glass(
              full: true,
              icon: Icons.network_check_rounded,
              label: l10n.wardrobeAiSettingsTestConnection,
              loading: testing,
              onPressed: testing || saving ? null : _test,
            ),
            if (state.testStatus == WardrobeMutationStatus.failure &&
                state.testResult == null)
              HBanner(
                tone: HTone.danger,
                icon: Icons.error_outline_rounded,
                title: l10n.wardrobeAiTestRequestError,
              ),
            if (state.testResult != null)
              _TestResultCard(
                result: state.testResult!,
                onUseModel: editable
                    ? (id) => setState(() => _modelCtrl.text = id)
                    : null,
              ),
            const SizedBox(height: 16),
            HButton(
              full: true,
              label: l10n.wardrobeAiSettingsSave,
              loading: saving,
              onPressed: saving ? null : _save,
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(top: top, children: [title, body]),
    );
  }
}

class _LastCheckRow extends StatelessWidget {
  const _LastCheckRow({required this.lastCheck});

  final WardrobeAiLastCheck lastCheck;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final ready = lastCheck.status == 'ready';
    final label = switch (lastCheck.status) {
      'ready' => l10n.wardrobeAiLastCheckReady,
      'error' => l10n.wardrobeAiLastCheckError(
        wardrobeAiErrorCodeLabel(l10n, lastCheck.errorCode),
      ),
      _ => l10n.wardrobeAiLastCheckNever,
    };
    final Color color = switch (lastCheck.status) {
      'ready' => g.ok.fg,
      'error' => g.danger.fg,
      _ => g.inkMuted,
    };
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          ready
              ? Icons.check_circle_rounded
              : lastCheck.status == 'error'
              ? Icons.error_outline_rounded
              : Icons.info_outline_rounded,
          size: 18,
          color: color,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(label, style: hText(context, 13.5, color: g.inkSoft)),
        ),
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
    final g = context.glass;
    final ready = result.status == 'ready';
    final hints = [
      if (ready && !result.selectedModelAvailable)
        l10n.wardrobeAiTestSelectedModelMissing,
      if (!result.persisted) l10n.wardrobeAiTestSaveHint,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HBanner(
          tone: ready ? HTone.ok : HTone.danger,
          icon: ready
              ? Icons.check_circle_rounded
              : Icons.error_outline_rounded,
          title: ready
              ? l10n.wardrobeAiTestReady
              : l10n.wardrobeAiTestError(
                  wardrobeAiErrorCodeLabel(l10n, result.errorCode),
                ),
          subtitle: hints.isEmpty ? null : hints.join('\n'),
        ),
        if (result.models.isNotEmpty) ...[
          const SizedBox(height: 12),
          if (onUseModel != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                l10n.wardrobeAiTestUseModelHint,
                style: hText(context, 13.5, color: g.inkSoft),
              ),
            ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final model in result.models)
                HChip(
                  label: model.displayName.isEmpty
                      ? model.id
                      : model.displayName,
                  onTap: onUseModel == null
                      ? null
                      : () => onUseModel!(model.id),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
