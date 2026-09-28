// `/wardrobe/ai/settings` (Wave 7) — owner-only AI provider settings. Any
// member can open this screen (GET is unauthenticated-role, ai.md) but
// every field is read-only for a member; only an owner can save, test, or
// toggle a flag.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_ai_settings_controller.dart';
import '../../controllers/wardrobe_mutation_status.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_ai_models.dart';

class WardrobeAiSettingsScreen extends ConsumerStatefulWidget {
  const WardrobeAiSettingsScreen({super.key});

  @override
  ConsumerState<WardrobeAiSettingsScreen> createState() =>
      _WardrobeAiSettingsScreenState();
}

class _WardrobeAiSettingsScreenState
    extends ConsumerState<WardrobeAiSettingsScreen> {
  final _baseUrlCtrl = TextEditingController();
  final _modelCtrl = TextEditingController();
  final _timeoutCtrl = TextEditingController();
  final _apiKeyCtrl = TextEditingController();
  bool _providerEnabled = false;
  bool _hydrated = false;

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

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final timeout = int.tryParse(_timeoutCtrl.text.trim());
    if (timeout == null || timeout < 5 || timeout > 600) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.wardrobeAiSettingsTimeoutInvalid)),
      );
      return;
    }
    final apiKeyInput = _apiKeyCtrl.text.trim();
    final ok = await ref
        .read(wardrobeAiSettingsControllerProvider.notifier)
        .save(
          baseUrl: _baseUrlCtrl.text.trim(),
          model: _modelCtrl.text.trim(),
          requestTimeoutSeconds: timeout,
          providerEnabled: _providerEnabled,
          apiKey: apiKeyInput.isEmpty ? null : apiKeyInput,
        );
    if (!mounted) return;
    if (ok) _apiKeyCtrl.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok
              ? l10n.wardrobeAiSettingsSaveSuccess
              : l10n.wardrobeAiSettingsSaveError,
        ),
      ),
    );
    ref.read(wardrobeAiSettingsControllerProvider.notifier).clearSaveFeedback();
  }

  Future<void> _clearApiKey() async {
    await ref
        .read(wardrobeAiSettingsControllerProvider.notifier)
        .save(
          baseUrl: _baseUrlCtrl.text.trim(),
          model: _modelCtrl.text.trim(),
          requestTimeoutSeconds: int.tryParse(_timeoutCtrl.text.trim()) ?? 90,
          providerEnabled: _providerEnabled,
          clearApiKey: true,
        );
    if (mounted) setState(() => _apiKeyCtrl.clear());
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeAiSettingsControllerProvider);
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManageAI;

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

            return ListView(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              children: [
                if (!settings.credentialStorageAvailable)
                  Card(
                    color: Theme.of(context).colorScheme.errorContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(HoomiSpacing.md),
                      child: Text(l10n.wardrobeAiCredentialStorageUnavailable),
                    ),
                  ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _baseUrlCtrl,
                  enabled: canManage,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeAiSettingsBaseUrl,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextField(
                  controller: _modelCtrl,
                  enabled: canManage,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeAiSettingsModel,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextField(
                  controller: _timeoutCtrl,
                  enabled: canManage,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeAiSettingsTimeout,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextField(
                  controller: _apiKeyCtrl,
                  enabled: canManage && settings.credentialStorageAvailable,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: settings.apiKeyConfigured
                        ? l10n.wardrobeAiSettingsApiKeyConfigured
                        : l10n.wardrobeAiSettingsApiKey,
                    suffixIcon: settings.apiKeyConfigured && canManage
                        ? IconButton(
                            tooltip: l10n.wardrobeAiSettingsClearApiKey,
                            icon: const Icon(Icons.clear),
                            onPressed: _clearApiKey,
                          )
                        : null,
                  ),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _providerEnabled,
                  onChanged: canManage
                      ? (v) => setState(() => _providerEnabled = v)
                      : null,
                  title: Text(l10n.wardrobeAiSettingsProviderEnabled),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: settings.generativeEnabled,
                  onChanged: canManage
                      ? (v) => ref
                            .read(wardrobeAiSettingsControllerProvider.notifier)
                            .setGenerativeFlag(v)
                      : null,
                  title: Text(l10n.wardrobeAiSettingsGenerativeEnabled),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: settings.perceptionEnabled,
                  onChanged: canManage
                      ? (v) => ref
                            .read(wardrobeAiSettingsControllerProvider.notifier)
                            .setPerceptionFlag(v)
                      : null,
                  title: Text(l10n.wardrobeAiSettingsPerceptionEnabled),
                ),
                const SizedBox(height: HoomiSpacing.md),
                _LastCheckRow(lastCheck: settings.lastCheck, l10n: l10n),
                const SizedBox(height: HoomiSpacing.md),
                if (canManage) ...[
                  OutlinedButton(
                    onPressed:
                        state.testStatus == WardrobeMutationStatus.submitting
                        ? null
                        : _test,
                    child: state.testStatus == WardrobeMutationStatus.submitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(l10n.wardrobeAiSettingsTestConnection),
                  ),
                  if (state.testResult != null) ...[
                    const SizedBox(height: HoomiSpacing.sm),
                    _TestResultCard(result: state.testResult!, l10n: l10n),
                  ],
                  const SizedBox(height: HoomiSpacing.md),
                  FilledButton(
                    onPressed:
                        state.saveStatus == WardrobeMutationStatus.submitting
                        ? null
                        : _save,
                    child: state.saveStatus == WardrobeMutationStatus.submitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(l10n.wardrobeAiSettingsSave),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _LastCheckRow extends StatelessWidget {
  const _LastCheckRow({required this.lastCheck, required this.l10n});

  final WardrobeAiLastCheck lastCheck;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final label = switch (lastCheck.status) {
      'ready' => l10n.wardrobeAiLastCheckReady,
      'error' => l10n.wardrobeAiLastCheckError(lastCheck.errorCode ?? ''),
      _ => l10n.wardrobeAiLastCheckNever,
    };
    return Row(
      children: [
        Icon(
          lastCheck.status == 'ready' ? Icons.check_circle : Icons.info_outline,
          size: 18,
          color: lastCheck.status == 'ready'
              ? Colors.green
              : Theme.of(context).colorScheme.outline,
        ),
        const SizedBox(width: HoomiSpacing.xs),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _TestResultCard extends StatelessWidget {
  const _TestResultCard({required this.result, required this.l10n});

  final WardrobeAiConnectionTestResult result;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final ready = result.status == 'ready';
    return Card(
      color: ready
          ? Theme.of(context).colorScheme.primaryContainer
          : Theme.of(context).colorScheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ready
                  ? l10n.wardrobeAiTestReady
                  : l10n.wardrobeAiTestError(result.errorCode),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (result.models.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.xs),
              Wrap(
                spacing: HoomiSpacing.xs,
                children: [
                  for (final model in result.models)
                    Chip(label: Text(model.displayName)),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
