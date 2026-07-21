import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_catalog_controller.dart';
import '../data/printing_repository.dart';
import '../data/printing_settings_controller.dart';
import '../models/printing_models.dart';

/// Per-group settings for the 3D Printing module.
///
/// Edits three values (low-stock threshold, analytics window, history
/// retention). PUT is partial — omitted fields are kept by the backend — so
/// the form always sends all three on save.
class PrintingSettingsScreen extends ConsumerStatefulWidget {
  const PrintingSettingsScreen({super.key});

  @override
  ConsumerState<PrintingSettingsScreen> createState() =>
      _PrintingSettingsScreenState();
}

class _PrintingSettingsScreenState
    extends ConsumerState<PrintingSettingsScreen> {
  final _formKey = GlobalKey<FormState>();

  // Local form state. Seeded from the loaded settings on first build, then
  // `dirty` is tracked against the loaded snapshot so the save button enables.
  double? _threshold;
  int? _analyticsMonths;
  int? _retentionMonths;
  bool? _autoArchiveEmpty;
  bool? _externalCatalogEnabled;
  bool _seeded = false;
  bool _submitting = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingSettingsControllerProvider);
    final notifier = ref.read(printingSettingsControllerProvider.notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (state.status == PrintingSettingsStatus.loading &&
        state.settings == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingSettingsTitle)),
        body: SafeArea(
          child: LoadingView(message: l10n.printingSettingsLoading),
        ),
      );
    }

    if (state.status == PrintingSettingsStatus.failure &&
        state.settings == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingSettingsTitle)),
        body: SafeArea(
          child: ErrorView(
            message: l10n.printingSettingsError,
            retryLabel: l10n.retry,
            onRetry: notifier.refresh,
          ),
        ),
      );
    }

    final settings = state.settings;
    if (settings == null) {
      return const Scaffold(body: SizedBox.shrink());
    }

    if (!_seeded) {
      _threshold = settings.lowStockThreshold;
      _analyticsMonths = settings.analyticsWindowMonths;
      _retentionMonths = settings.historyRetentionMonths;
      _autoArchiveEmpty = settings.autoArchiveEmpty;
      _externalCatalogEnabled = settings.externalCatalogEnabled;
      _seeded = true;
    }

    final dirty =
        _threshold != settings.lowStockThreshold ||
        _analyticsMonths != settings.analyticsWindowMonths ||
        _retentionMonths != settings.historyRetentionMonths ||
        _autoArchiveEmpty != settings.autoArchiveEmpty ||
        _externalCatalogEnabled != settings.externalCatalogEnabled;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.printingSettingsTitle),
        actions: [
          TextButton(
            onPressed: (_submitting || !dirty) ? null : () => _onSubmit(l10n),
            child: _submitting
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.printingSettingsSave),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _ThresholdSlider(
                  value: _threshold ?? 0.10,
                  label: l10n.printingSettingsFieldLowStock,
                  helper: l10n.printingSettingsLowStockHelper,
                  enabled: !_submitting,
                  onChanged: (v) => setState(() => _threshold = v),
                ),
                const SizedBox(height: HoomiSpacing.lg),
                _MonthsField(
                  value: _analyticsMonths ?? 3,
                  label: l10n.printingSettingsFieldAnalyticsWindow,
                  enabled: !_submitting,
                  onChanged: (v) => setState(() => _analyticsMonths = v),
                  validator: _validateMonths,
                ),
                const SizedBox(height: HoomiSpacing.md),
                _MonthsField(
                  value: _retentionMonths ?? 12,
                  label: l10n.printingSettingsFieldRetention,
                  enabled: !_submitting,
                  onChanged: (v) => setState(() => _retentionMonths = v),
                  validator: _validateMonths,
                ),
                const SizedBox(height: HoomiSpacing.lg),
                _AutoArchiveToggle(
                  value: _autoArchiveEmpty ?? true,
                  label: l10n.printingAutoArchiveEmpty,
                  explanation: l10n.printingAutoArchiveExplanation,
                  enabled: !_submitting,
                  onChanged: (v) => setState(() => _autoArchiveEmpty = v),
                ),
                const SizedBox(height: HoomiSpacing.lg),
                _ExternalCatalogToggle(
                  value: _externalCatalogEnabled ?? false,
                  label: l10n.printingSettingsCatalogToggleLabel,
                  explanation: l10n.printingSettingsCatalogToggleHelper,
                  enabled: !_submitting,
                  onChanged: (v) => setState(() => _externalCatalogEnabled = v),
                ),
                const SizedBox(height: HoomiSpacing.lg),
                Center(
                  child: Text(
                    _footerSummary(colors, l10n, settings),
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.lg),
                OutlinedButton.icon(
                  key: const ValueKey('extraFieldDefsLink'),
                  icon: const Icon(Icons.extension_outlined),
                  label: const Text('Extra field definitions'),
                  onPressed: () => context.push(Routes.printingExtraFieldDefs_),
                ),
                const SizedBox(height: HoomiSpacing.md),
                OutlinedButton.icon(
                  key: const ValueKey('printingLabelPresetsLink'),
                  icon: const Icon(Icons.label_outline),
                  label: Text(l10n.printingLabelPresetsSettingsLink),
                  onPressed: () => context.push(Routes.printingLabelPresets_),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String? _validateMonths(String? v) {
    final l10n = AppLocalizations.of(context)!;
    if (v == null || v.trim().isEmpty)
      return l10n.printingSettingsMonthsRequired;
    final parsed = int.tryParse(v.trim());
    if (parsed == null || parsed < 1 || parsed > 120) {
      return l10n.printingSettingsMonthsRange;
    }
    return null;
  }

  Future<void> _onSubmit(AppLocalizations l10n) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final threshold = _threshold ?? 0.10;
    final analytics = _analyticsMonths ?? 3;
    final retention = _retentionMonths ?? 12;
    final autoArchive = _autoArchiveEmpty ?? true;
    final externalCatalogEnabled = _externalCatalogEnabled ?? false;
    final previouslyLoaded = ref.read(printingSettingsControllerProvider).settings;
    final previouslyEnabled = previouslyLoaded?.externalCatalogEnabled ?? false;

    // Opt-in: turning external catalog ON walks the user through a
    // confirmation dialog before saving. The dialog explains the network
    // implication and offers a Cancel that keeps the toggle OFF.
    if (!previouslyEnabled && externalCatalogEnabled) {
      final accepted = await _showOptInConfirm(l10n);
      if (accepted == null) {
        setState(() => _externalCatalogEnabled = false);
        return;
      }
      if (!accepted) {
        setState(() => _externalCatalogEnabled = false);
        return;
      }
    }

    setState(() => _submitting = true);
    try {
      await ref
          .read(printingSettingsControllerProvider.notifier)
          .save(
            SettingsUpdate(
              lowStockThreshold: threshold,
              analyticsWindowMonths: analytics,
              historyRetentionMonths: retention,
              autoArchiveEmpty: autoArchive,
              externalCatalogEnabled: externalCatalogEnabled,
            ),
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.printingSettingsSavedSnackbar)),
        );
      // After a successful opt-in, kick off the sync and navigate to the
      // catalog so the user lands on populated rows without a 24h wait.
      if (!previouslyEnabled && externalCatalogEnabled) {
        await _triggerOptInSync(l10n);
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.printingSettingsSaveError)));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  /// Returns `true` if confirmed, `false` if rejected, `null` if dismissed
  /// by tapping outside the dialog.
  Future<bool?> _showOptInConfirm(AppLocalizations l10n) {
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.printingCatalogOptInTitle),
        content: Text(l10n.printingCatalogOptInBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.printingCatalogOptInCancel),
          ),
          FilledButton(
            key: const ValueKey('optInConfirm'),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.printingCatalogOptInEnable),
          ),
        ],
      ),
    );
  }

  Future<void> _triggerOptInSync(AppLocalizations l10n) async {
    try {
      await ref.read(printingRepositoryProvider).syncExternalCatalog();
      if (!mounted) return;
      // Bust the catalog provider cache so the next read picks up fresh
      // rows — controller chain `..load()` covers the actual GET.
      ref.invalidate(printingCatalogControllerProvider);
      if (!mounted) return;
      context.go(Routes.printingCatalog_);
    } catch (error) {
      if (!mounted) return;
      // Per the contract: setting is saved, sync failure is surfaced but
      // does not roll back. User can retry by re-opening the catalog.
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              l10n.printingCatalogOptInSyncFailed(error.toString()),
            ),
          ),
        );
    }
  }

  String _footerSummary(
    HoomiColors colors,
    AppLocalizations l10n,
    SettingsOut settings,
  ) {
    final pct = (settings.lowStockThreshold * 100).round();
    return '${l10n.printingSettingsFieldLowStock}: $pct% · '
        '${l10n.printingSettingsFieldAnalyticsWindow}: ${settings.analyticsWindowMonths} · '
        '${l10n.printingSettingsFieldRetention}: ${settings.historyRetentionMonths}';
  }
}

// ─── Threshold slider ─────────────────────────────────────────────────────────

class _ThresholdSlider extends StatelessWidget {
  const _ThresholdSlider({
    required this.value,
    required this.label,
    required this.helper,
    required this.enabled,
    required this.onChanged,
  });

  final double value;
  final String label;
  final String helper;
  final bool enabled;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final pct = (value * 100).round();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: theme.textTheme.titleSmall),
            Text(
              '$pct%',
              style: theme.textTheme.titleSmall?.copyWith(
                color: colors.accent,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.xs),
        Slider(
          value: value,
          min: 0,
          max: 1,
          divisions: 20, // 0.05 step
          label: '$pct%',
          onChanged: enabled ? onChanged : null,
        ),
        Text(
          helper,
          style: theme.textTheme.bodySmall?.copyWith(color: colors.inkMuted),
        ),
      ],
    );
  }
}

// ─── Months input ─────────────────────────────────────────────────────────────

class _MonthsField extends StatelessWidget {
  const _MonthsField({
    required this.value,
    required this.label,
    required this.enabled,
    required this.onChanged,
    required this.validator,
  });

  final int value;
  final String label;
  final bool enabled;
  final ValueChanged<int> onChanged;
  final FormFieldValidator<String> validator;

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: '$value');
    // Keep the controller text in sync with the parent's value while the
    // widget is mounted — for example after the slider mutates _threshold we
    // don't rebuild this, but we DO rebuild on every onChanged. So updating
    // the text inside the formatter below avoids clobbering user input.
    return TextFormField(
      controller: controller,
      enabled: enabled,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      validator: validator,
      onChanged: (v) {
        final parsed = int.tryParse(v.trim());
        if (parsed != null) onChanged(parsed);
      },
    );
  }
}

class _ExternalCatalogToggle extends _AutoArchiveToggle {
  const _ExternalCatalogToggle({
    required super.value,
    required super.label,
    required super.explanation,
    required super.enabled,
    required super.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    return SwitchListTile(
      title: Text(
        label,
        style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        explanation,
        style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
      ),
      value: value,
      onChanged: enabled ? onChanged : null,
      secondary: Icon(Icons.cloud_sync_outlined, color: colors.inkMuted),
      contentPadding: EdgeInsets.zero,
    );
  }
}

class _AutoArchiveToggle extends StatelessWidget {
  const _AutoArchiveToggle({
    required this.value,
    required this.label,
    required this.explanation,
    required this.enabled,
    required this.onChanged,
  });

  final bool value;
  final String label;
  final String explanation;
  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    return SwitchListTile(
      title: Text(
        label,
        style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        explanation,
        style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
      ),
      value: value,
      onChanged: enabled ? onChanged : null,
      secondary: Icon(Icons.archive_outlined, color: colors.inkMuted),
      contentPadding: EdgeInsets.zero,
    );
  }
}
