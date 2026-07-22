import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_backup_controller.dart';
import '../data/printing_catalog_controller.dart';
import '../data/printing_dashboard_config_controller.dart';
import '../data/printing_extra_field_defs_controller.dart';
import '../data/printing_repository.dart';
import '../data/printing_settings_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_extra_field_def_form_dialog.dart';

/// Unified Settings for the 3D Printing module.
/// Includes General Settings, Dashboard Configuration, Extra Fields, and Backup/Restore.
class PrintingSettingsScreen extends StatefulWidget {
  const PrintingSettingsScreen({super.key});

  @override
  State<PrintingSettingsScreen> createState() => _PrintingSettingsScreenState();
}

class _PrintingSettingsScreenState extends State<PrintingSettingsScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDesktop = MediaQuery.sizeOf(context).width >= 800;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final destinations = [
      NavigationDestination(
        icon: const Icon(Icons.tune),
        label: l10n.printingSettingsSheetSettingsEntry,
      ),
      NavigationDestination(
        icon: const Icon(Icons.dashboard_customize_outlined),
        label: l10n.printingSettingsSheetDashboardEntry,
      ),
      NavigationDestination(
        icon: const Icon(Icons.extension_outlined),
        label: l10n.printingSettingsExtraFieldsLabel,
      ),
      NavigationDestination(
        icon: const Icon(Icons.backup_outlined),
        label: l10n.printingBackupSettingsSheetEntry,
      ),
    ];

    Widget body = switch (_selectedIndex) {
      0 => const _GeneralSettingsView(),
      1 => const _DashboardConfigView(),
      2 => const _ExtraFieldsView(),
      3 => const _BackupView(),
      _ => const SizedBox.shrink(),
    };

    body = Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: body,
      ),
    );

    if (isDesktop) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingSettingsTitle)),
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
              labelType: NavigationRailLabelType.all,
              backgroundColor: Theme.of(context).colorScheme.surface,
              indicatorColor: colors.accent.withValues(alpha: 0.15),
              destinations: destinations
                  .map((d) => NavigationRailDestination(
                        icon: d.icon,
                        selectedIcon: Icon((d.icon as Icon).icon, color: colors.accent),
                        label: Text(
                          d.label,
                          style: TextStyle(
                            color: _selectedIndex == destinations.indexOf(d)
                                ? colors.accent
                                : colors.inkMuted,
                            fontWeight: _selectedIndex == destinations.indexOf(d)
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                      ))
                  .toList(),
            ),
            VerticalDivider(thickness: 1, width: 1, color: colors.hairline),
            Expanded(child: body),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(destinations[_selectedIndex].label)),
      body: body,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
        destinations: destinations,
        indicatorColor: colors.accent.withValues(alpha: 0.15),
      ),
    );
  }
}

// ─── General Settings View ───────────────────────────────────────────────────

class _GeneralSettingsView extends ConsumerStatefulWidget {
  const _GeneralSettingsView();

  @override
  ConsumerState<_GeneralSettingsView> createState() => _GeneralSettingsViewState();
}

class _GeneralSettingsViewState extends ConsumerState<_GeneralSettingsView> {
  final _formKey = GlobalKey<FormState>();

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

    if (state.status == PrintingSettingsStatus.loading && state.settings == null) {
      return LoadingView(message: l10n.printingSettingsLoading);
    }

    if (state.status == PrintingSettingsStatus.failure && state.settings == null) {
      return ErrorView(
        message: l10n.printingSettingsError,
        retryLabel: l10n.retry,
        onRetry: notifier.refresh,
      );
    }

    final settings = state.settings;
    if (settings == null) {
      return const SizedBox.shrink();
    }

    if (!_seeded) {
      _threshold = settings.lowStockThreshold;
      _analyticsMonths = settings.analyticsWindowMonths;
      _retentionMonths = settings.historyRetentionMonths;
      _autoArchiveEmpty = settings.autoArchiveEmpty;
      _externalCatalogEnabled = settings.externalCatalogEnabled;
      _seeded = true;
    }

    final dirty = _threshold != settings.lowStockThreshold ||
        _analyticsMonths != settings.analyticsWindowMonths ||
        _retentionMonths != settings.historyRetentionMonths ||
        _autoArchiveEmpty != settings.autoArchiveEmpty ||
        _externalCatalogEnabled != settings.externalCatalogEnabled;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.icon(
                onPressed: (_submitting || !dirty) ? null : () => _onSubmit(l10n),
                icon: _submitting
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : const Icon(Icons.save),
                label: Text(l10n.printingSettingsSave),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            HoomiCard(
              child: Padding(
                padding: const EdgeInsets.all(HoomiSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.inventory_2_outlined, color: colors.accent),
                        const SizedBox(width: HoomiSpacing.sm),
                        Text(
                          l10n.printingSettingsTitle,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                    const SizedBox(height: HoomiSpacing.lg),
                    _ThresholdSlider(
                      value: _threshold ?? 0.10,
                      label: l10n.printingSettingsFieldLowStock,
                      helper: l10n.printingSettingsLowStockHelper,
                      enabled: !_submitting,
                      onChanged: (v) => setState(() => _threshold = v),
                    ),
                    const SizedBox(height: HoomiSpacing.xl),
                    Row(
                      children: [
                        Expanded(
                          child: _MonthsField(
                            value: _analyticsMonths ?? 3,
                            label: l10n.printingSettingsFieldAnalyticsWindow,
                            enabled: !_submitting,
                            onChanged: (v) => setState(() => _analyticsMonths = v),
                            validator: _validateMonths,
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.md),
                        Expanded(
                          child: _MonthsField(
                            value: _retentionMonths ?? 12,
                            label: l10n.printingSettingsFieldRetention,
                            enabled: !_submitting,
                            onChanged: (v) => setState(() => _retentionMonths = v),
                            validator: _validateMonths,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            HoomiCard(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                child: Column(
                  children: [
                    _SettingsToggleTile(
                      value: _autoArchiveEmpty ?? true,
                      label: l10n.printingAutoArchiveEmpty,
                      explanation: l10n.printingAutoArchiveExplanation,
                      enabled: !_submitting,
                      onChanged: (v) => setState(() => _autoArchiveEmpty = v),
                      icon: Icons.archive_outlined,
                    ),
                    Divider(color: colors.hairline, height: 1),
                    _SettingsToggleTile(
                      value: _externalCatalogEnabled ?? false,
                      label: l10n.printingSettingsCatalogToggleLabel,
                      explanation: l10n.printingSettingsCatalogToggleHelper,
                      enabled: !_submitting,
                      onChanged: (v) => setState(() => _externalCatalogEnabled = v),
                      icon: Icons.cloud_sync_outlined,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.lg),
            OutlinedButton.icon(
              key: const ValueKey('printingLabelPresetsLink'),
              icon: const Icon(Icons.label_outline),
              label: Text(l10n.printingLabelPresetsSettingsLink),
              onPressed: () => context.push(Routes.printingLabelPresets_),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.all(HoomiSpacing.md),
              ),
            ),
            const SizedBox(height: HoomiSpacing.xl),
            Center(
              child: Text(
                _footerSummary(colors, l10n, settings),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
              ),
            ),
            const SizedBox(height: HoomiSpacing.xl),
          ],
        ),
      ),
    );
  }

  String? _validateMonths(String? v) {
    final l10n = AppLocalizations.of(context)!;
    if (v == null || v.trim().isEmpty) return l10n.printingSettingsMonthsRequired;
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

    if (!previouslyEnabled && externalCatalogEnabled) {
      final accepted = await _showOptInConfirm(l10n);
      if (accepted == null || !accepted) {
        setState(() => _externalCatalogEnabled = false);
        return;
      }
    }

    setState(() => _submitting = true);
    try {
      await ref.read(printingSettingsControllerProvider.notifier).save(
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
        ..showSnackBar(SnackBar(content: Text(l10n.printingSettingsSavedSnackbar)));
      if (!previouslyEnabled && externalCatalogEnabled) {
        await _triggerOptInSync(l10n);
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.printingSettingsSaveError)));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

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
      ref.invalidate(printingCatalogControllerProvider);
      if (!mounted) return;
      context.go(Routes.printingCatalog_);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.printingCatalogOptInSyncFailed(error.toString()))),
        );
    }
  }

  String _footerSummary(HoomiColors colors, AppLocalizations l10n, SettingsOut settings) {
    final pct = (settings.lowStockThreshold * 100).round();
    return '${l10n.printingSettingsFieldLowStock}: $pct% · '
        '${l10n.printingSettingsFieldAnalyticsWindow}: ${settings.analyticsWindowMonths} · '
        '${l10n.printingSettingsFieldRetention}: ${settings.historyRetentionMonths}';
  }
}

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
            Text(label, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: colors.accent.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '$pct%',
                style: theme.textTheme.titleSmall?.copyWith(color: colors.accent, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: colors.accent,
            thumbColor: colors.accent,
            overlayColor: colors.accent.withValues(alpha: 0.2),
          ),
          child: Slider(
            value: value,
            min: 0,
            max: 1,
            divisions: 20,
            label: '$pct%',
            onChanged: enabled ? onChanged : null,
          ),
        ),
        Text(
          helper,
          style: theme.textTheme.bodySmall?.copyWith(color: colors.inkMuted),
        ),
      ],
    );
  }
}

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
    return TextFormField(
      controller: controller,
      enabled: enabled,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
      ),
      validator: validator,
      onChanged: (v) {
        final parsed = int.tryParse(v.trim());
        if (parsed != null) onChanged(parsed);
      },
    );
  }
}

class _SettingsToggleTile extends StatelessWidget {
  const _SettingsToggleTile({
    required this.value,
    required this.label,
    required this.explanation,
    required this.enabled,
    required this.onChanged,
    required this.icon,
  });

  final bool value;
  final String label;
  final String explanation;
  final bool enabled;
  final ValueChanged<bool> onChanged;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    return SwitchListTile(
      title: Text(label, style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4.0),
        child: Text(explanation, style: textTheme.bodySmall?.copyWith(color: colors.inkMuted)),
      ),
      value: value,
      onChanged: enabled ? onChanged : null,
      activeThumbColor: colors.accent,
      secondary: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: colors.accent.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: colors.accent),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.xs),
    );
  }
}

// ─── Dashboard Config View ───────────────────────────────────────────────────

class _DashboardConfigView extends ConsumerWidget {
  const _DashboardConfigView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingDashboardConfigControllerProvider);
    final notifier = ref.read(printingDashboardConfigControllerProvider.notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    ref.listen<PrintingDashboardConfigState>(
      printingDashboardConfigControllerProvider,
      (prev, next) {
        final wasClean = prev?.error == null;
        final nowDirty = next.error != null;
        if (wasClean && nowDirty && context.mounted) {
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(SnackBar(content: Text(l10n.printingDashboardConfigSaveError)));
        }
      },
    );

    if (state.status == PrintingDashboardConfigStatus.loading && state.widgets.isEmpty) {
      return LoadingView(message: l10n.printingDashboardConfigLoading);
    }

    if (state.status == PrintingDashboardConfigStatus.failure && state.widgets.isEmpty) {
      return ErrorView(
        message: l10n.printingDashboardConfigError,
        retryLabel: l10n.retry,
        onRetry: notifier.refresh,
      );
    }

    if (state.widgets.isEmpty) {
      return LoadingView(message: l10n.printingDashboardConfigLoading);
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Text(
            l10n.printingSettingsSheetDashboardEntry,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: ReorderableListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.sm),
            buildDefaultDragHandles: false,
            itemCount: state.widgets.length,
            onReorder: notifier.reorder,
            proxyDecorator: (child, index, animation) => Material(
              color: Colors.transparent,
              child: child,
            ),
            itemBuilder: (context, index) {
              final widget = state.widgets[index];
              return _WidgetRow(
                key: ValueKey(widget.id),
                index: index,
                widget: widget,
                colors: colors,
                title: widgetTitle(l10n, widget.id),
                onToggle: (v) => notifier.setVisible(widget.id, v),
              );
            },
          ),
        ),
      ],
    );
  }

  String widgetTitle(AppLocalizations l10n, String id) {
    switch (id) {
      case 'stat_cards': return l10n.printingWidgetStatCardsTitle;
      case 'consumption_chart': return l10n.printingWidgetConsumptionTitle;
      case 'spend_chart': return l10n.printingWidgetSpendTitle;
      case 'usage_by_type': return l10n.printingWidgetUsageByTypeTitle;
      case 'cost_by_material': return l10n.printingWidgetCostByMaterialTitle;
      case 'time_by_material': return l10n.printingWidgetTimeByMaterialTitle;
      case 'time_by_printer': return l10n.printingWidgetTimeByPrinterTitle;
      default: return id;
    }
  }
}

class _WidgetRow extends StatelessWidget {
  const _WidgetRow({
    super.key,
    required this.index,
    required this.widget,
    required this.colors,
    required this.title,
    required this.onToggle,
  });

  final int index;
  final WidgetConfig widget;
  final HoomiColors colors;
  final String title;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: HoomiCard(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Row(
            children: [
              ReorderableDragStartListener(
                index: index,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.sm),
                  child: Icon(Icons.drag_indicator, color: colors.inkMuted),
                ),
              ),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
              Switch(
                value: widget.visible,
                onChanged: onToggle,
                activeThumbColor: colors.accent,
              ),
              const SizedBox(width: HoomiSpacing.sm),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Extra Fields View ───────────────────────────────────────────────────────

class _ExtraFieldsView extends ConsumerWidget {
  const _ExtraFieldsView();

  static const _entityTypes = <String>['manufacturer', 'filament', 'spool'];

  String _label(AppLocalizations l10n, String entityType) {
    switch (entityType) {
      case 'manufacturer': return l10n.printingExtraFieldsEntityManufacturer;
      case 'filament': return l10n.printingExtraFieldsEntityFilament;
      case 'spool':
      default: return l10n.printingExtraFieldsEntitySpool;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingExtraFieldDefsControllerProvider);
    final notifier = ref.read(printingExtraFieldDefsControllerProvider.notifier);
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (state.status == PrintingExtraFieldDefsStatus.loading && state.defs.isEmpty) {
      return LoadingView(message: l10n.printingExtraFieldsLoading);
    }

    if (state.status == PrintingExtraFieldDefsStatus.failure && state.defs.isEmpty) {
      return ErrorView(
        message: l10n.printingExtraFieldsError,
        retryLabel: l10n.retry,
        onRetry: notifier.load,
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Row(
            children: [
              Expanded(
                child: SegmentedButton<String>(
                  key: const ValueKey('extraFieldSegmented'),
                  segments: [
                    for (final e in _entityTypes)
                      ButtonSegment<String>(
                        value: e,
                        label: Text(_label(l10n, e), overflow: TextOverflow.ellipsis),
                      ),
                  ],
                  selected: {state.entityType},
                  onSelectionChanged: (s) {
                    if (s.first != state.entityType) {
                      notifier.setEntityType(s.first);
                    }
                  },
                  style: SegmentedButton.styleFrom(
                    selectedBackgroundColor: colors.accent.withValues(alpha: 0.15),
                    selectedForegroundColor: colors.accent,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              FilledButton.icon(
                icon: const Icon(Icons.add),
                label: Text(l10n.printingExtraFieldsAddAction),
                onPressed: () => _showCreate(context, state.entityType),
                style: FilledButton.styleFrom(
                  backgroundColor: colors.accent,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
          child: Row(
            children: [
              Text(
                '${_label(l10n, state.entityType)} ${l10n.printingSettingsExtraFieldsLabel.toLowerCase()}',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  l10n.printingExtraFieldsCountLabel(state.defs.length),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colors.inkMuted,
                      ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        Expanded(
          child: RefreshIndicator(
            onRefresh: notifier.load,
            child: state.defs.isEmpty
                ? _buildEmpty(context, l10n, state.entityType)
                : _buildList(context, l10n, ref, state.defs, notifier, density),
          ),
        ),
      ],
    );
  }

  Widget _buildEmpty(BuildContext context, AppLocalizations l10n, String entityType) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xl),
        child: Center(
          child: EmptyStateView(
            icon: Icons.extension_outlined,
            title: l10n.printingExtraFieldsNoDataTitle,
            subtitle: l10n.printingExtraFieldsNoDataSubtitle(_label(l10n, entityType).toLowerCase()),
            action: FilledButton(
              onPressed: () => _showCreate(context, entityType),
              child: Text(l10n.printingExtraFieldsAddAction),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    AppLocalizations l10n,
    WidgetRef ref,
    List<ExtraFieldDefOut> defs,
    PrintingExtraFieldDefsController notifier,
    HoomiDensity density,
  ) {
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      itemCount: defs.length,
      separatorBuilder: (context, index) => SizedBox(height: density.gap),
      itemBuilder: (context, index) {
        final def = defs[index];
        return _DefRow(
          def: def,
          l10n: l10n,
          onEdit: () => _showEdit(context, def),
          onDelete: () => _confirmDelete(context, l10n, ref, notifier, def),
        );
      },
    );
  }

  void _showCreate(BuildContext context, String entityType) {
    showDialog<void>(
      context: context,
      builder: (_) => PrintingExtraFieldDefFormDialog(entityType: entityType),
    );
  }

  void _showEdit(BuildContext context, ExtraFieldDefOut def) {
    showDialog<void>(
      context: context,
      builder: (_) => PrintingExtraFieldDefFormDialog(
        entityType: def.entityType,
        existing: def,
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    AppLocalizations l10n,
    WidgetRef ref,
    PrintingExtraFieldDefsController notifier,
    ExtraFieldDefOut def,
  ) async {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.printingExtraFieldsDeleteConfirmTitle),
        content: Text(l10n.printingExtraFieldsDeleteConfirmBody(def.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(backgroundColor: colors.danger),
            child: Text(l10n.printingExtraFieldsDeleteAction),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    if (!context.mounted) return;
    try {
      await notifier.deleteExtraFieldDef(def.id);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.printingExtraFieldsDeleteSuccess(def.name))),
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.printingExtraFieldsDeleteFailed)),
      );
    }
  }
}

class _DefRow extends StatelessWidget {
  const _DefRow({
    required this.def,
    required this.l10n,
    required this.onEdit,
    required this.onDelete,
  });

  final ExtraFieldDefOut def;
  final AppLocalizations l10n;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final unitSuffix = def.unit != null && def.unit!.isNotEmpty ? ' (${def.unit})' : '';

    return HoomiCard(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.xs),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: colors.accent.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(Icons.extension_outlined, color: colors.accent, size: 24),
        ),
        title: Text(
          def.name,
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  border: Border.all(color: colors.hairline),
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
                ),
                child: Text(
                  '${def.fieldType}$unitSuffix',
                  style: textTheme.labelSmall?.copyWith(color: colors.inkMuted),
                ),
              ),
              if (def.choices.isNotEmpty) ...[
                const SizedBox(width: HoomiSpacing.sm),
                Flexible(
                  child: Text(
                    '· ${l10n.printingExtraFieldsChoicesSuffix(def.choices.length)}',
                    style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          ),
        ),
        trailing: PopupMenuButton<_RowAction>(
          icon: Icon(Icons.more_vert, color: colors.inkMuted),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          onSelected: (a) {
            switch (a) {
              case _RowAction.edit:
                onEdit();
              case _RowAction.delete:
                onDelete();
            }
          },
          itemBuilder: (_) => [
            PopupMenuItem(
              value: _RowAction.edit,
              child: Row(
                children: [
                  const Icon(Icons.edit_outlined, size: 20),
                  const SizedBox(width: HoomiSpacing.sm),
                  Text(l10n.printingExtraFieldsEditAction),
                ],
              ),
            ),
            PopupMenuItem(
              value: _RowAction.delete,
              child: Row(
                children: [
                  Icon(Icons.delete_outline, color: colors.danger, size: 20),
                  const SizedBox(width: HoomiSpacing.sm),
                  Text(l10n.printingExtraFieldsDeleteAction, style: TextStyle(color: colors.danger)),
                ],
              ),
            ),
          ],
        ),
        onTap: onEdit,
      ),
    );
  }
}

enum _RowAction { edit, delete }

// ─── Backup View ─────────────────────────────────────────────────────────────

class _BackupView extends ConsumerStatefulWidget {
  const _BackupView();
  @override
  ConsumerState<_BackupView> createState() => _BackupViewState();
}

class _BackupViewState extends ConsumerState<_BackupView> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(printingBackupControllerProvider);

    return ListView(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      children: [
        _ExportCard(state: state),
        const SizedBox(height: HoomiSpacing.lg),
        _ImportCard(state: state),
      ],
    );
  }
}

class _ExportCard extends ConsumerWidget {
  const _ExportCard({required this.state});
  final PrintingBackupState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return HoomiCard(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: colors.accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.file_download_outlined, color: colors.accent),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: Text(
                    l10n.printingBackupExportSection,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.lg),
            FilledButton.icon(
              icon: const Icon(Icons.download_outlined),
              label: Text(l10n.printingBackupExportButton),
              onPressed: state.isExporting ? null : () => _onExport(context, ref),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.all(HoomiSpacing.md),
              ),
            ),
            if (state.isExporting) ...[
              const SizedBox(height: HoomiSpacing.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)),
                  const SizedBox(width: HoomiSpacing.sm),
                  Text(l10n.printingBackupExporting, style: TextStyle(color: colors.inkMuted)),
                ],
              ),
            ],
            if (state.exportStatus == PrintingBackupExportStatus.failure) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.printingBackupExportFailed,
                style: TextStyle(color: colors.danger, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _onExport(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final response = await ref.read(printingBackupControllerProvider.notifier).exportBackup();
    if (!context.mounted || response == null) return;

    final bytes = Uint8List.fromList(utf8.encode(jsonEncode(response.toJson())));
    final filename = _defaultFilename();

    try {
      final isDesktop = !kIsWeb && (Platform.isMacOS || Platform.isWindows || Platform.isLinux);
      if (isDesktop) {
        final saved = await FilePicker.platform.saveFile(
          dialogTitle: l10n.printingBackupExportButton,
          fileName: filename,
          bytes: bytes,
        );
        if (!context.mounted || saved == null) return;
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(l10n.printingBackupExportSuccess)));
      } else {
        final dir = await getTemporaryDirectory();
        final tempFile = File(p.join(dir.path, filename));
        await tempFile.writeAsBytes(bytes, flush: true);
        if (!context.mounted) return;
        await Share.shareXFiles([XFile(tempFile.path)], subject: l10n.printingBackupExportSuccess);
      }
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.printingBackupExportFailed)));
    }
  }

  String _defaultFilename() {
    final stamp = DateFormat('yyyy-MM-dd').format(DateTime.now());
    return 'printing-export-$stamp.json';
  }
}

class _ImportCard extends ConsumerWidget {
  const _ImportCard({required this.state});
  final PrintingBackupState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return HoomiCard(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: colors.warning.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.file_upload_outlined, color: colors.warning),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: Text(
                    l10n.printingBackupImportSection,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.lg),
            FilledButton.icon(
              icon: const Icon(Icons.upload_outlined),
              label: Text(l10n.printingBackupImportButton),
              onPressed: state.isImporting ? null : () => _onImport(context, ref),
              style: FilledButton.styleFrom(
                backgroundColor: colors.warning,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(HoomiSpacing.md),
              ),
            ),
            if (state.isImporting) ...[
              const SizedBox(height: HoomiSpacing.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)),
                  const SizedBox(width: HoomiSpacing.sm),
                  Text(l10n.printingBackupImporting, style: TextStyle(color: colors.inkMuted)),
                ],
              ),
            ],
            if (state.importStatus == PrintingBackupImportStatus.failure) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                _failureMessage(context, l10n),
                style: TextStyle(color: colors.danger, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
            ],
            if (state.importStatus == PrintingBackupImportStatus.success && state.lastImport != null) ...[
              const SizedBox(height: HoomiSpacing.md),
              Container(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                decoration: BoxDecoration(
                  color: colors.accent.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  border: Border.all(color: colors.accent.withValues(alpha: 0.2)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.check_circle, color: colors.accent, size: 20),
                        const SizedBox(width: HoomiSpacing.sm),
                        Text(
                          l10n.printingBackupImportSuccess(state.lastImport!.imported),
                          style: TextStyle(color: colors.accent, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    if (state.lastImport!.skipped > 0 || state.lastImport!.errors.isNotEmpty)
                      const SizedBox(height: HoomiSpacing.sm),
                    if (state.lastImport!.skipped > 0)
                      Row(
                        children: [
                          Icon(Icons.info_outline, color: colors.inkMuted, size: 16),
                          const SizedBox(width: HoomiSpacing.sm),
                          Text(l10n.printingBackupImportSkipped(state.lastImport!.skipped)),
                        ],
                      ),
                    if (state.lastImport!.errors.isNotEmpty)
                      Row(
                        children: [
                          Icon(Icons.error_outline, color: colors.danger, size: 16),
                          const SizedBox(width: HoomiSpacing.sm),
                          Text(l10n.printingBackupImportErrors(state.lastImport!.errors.length), style: TextStyle(color: colors.danger)),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _failureMessage(BuildContext context, AppLocalizations l10n) {
    final err = state.importError;
    if (err is StateError && err.message.contains('25 MiB')) {
      return l10n.printingBackupFileTooLarge;
    }
    return l10n.printingBackupImportFailed;
  }

  Future<void> _onImport(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (result == null || result.files.isEmpty || result.files.single.path == null) return;
    final file = File(result.files.single.path!);
    if (!context.mounted) return;

    final preview = PrintingBackupController.previewFromBytes(await file.readAsBytes());

    if (!context.mounted) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.printingBackupImportConfirmTitle),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.printingBackupImportConfirmBody(preview.total)),
              const SizedBox(height: HoomiSpacing.md),
              if (preview.filaments > 0) Text(l10n.printingBackupPreviewFilaments(preview.filaments)),
              if (preview.spools > 0) Text(l10n.printingBackupPreviewSpools(preview.spools)),
              if (preview.printJobs > 0) Text(l10n.printingBackupPreviewPrintJobs(preview.printJobs)),
              if (preview.manufacturers > 0) Text(l10n.printingBackupPreviewManufacturers(preview.manufacturers)),
              if (preview.extraFieldDefs > 0) Text(l10n.printingBackupPreviewExtraFieldDefs(preview.extraFieldDefs)),
              if (preview.hasSettings) Text(l10n.printingBackupPreviewSettings),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.printingBackupImportCta)),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    await ref.read(printingBackupControllerProvider.notifier).importBackup(file);
  }
}
