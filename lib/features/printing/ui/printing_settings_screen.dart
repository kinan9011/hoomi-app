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

import '../../../core/api/app_exception.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/printing_backup_controller.dart';
import '../data/printing_catalog_controller.dart';
import '../data/printing_dashboard_config_controller.dart';
import '../data/printing_extra_field_defs_controller.dart';
import '../data/printing_repository.dart';
import '../data/printing_settings_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_extra_field_def_form_dialog.dart';

/// Unified Settings for the 3D Printing module (Hub / settings pattern):
/// `BigTitle` → tab chips → `SecTitle` groups of `GlassList` rows.
/// Tabs: General Settings, Dashboard Configuration, Extra Fields,
/// Backup/Restore.
class PrintingSettingsScreen extends StatefulWidget {
  const PrintingSettingsScreen({super.key});

  @override
  State<PrintingSettingsScreen> createState() => _PrintingSettingsScreenState();
}

class _PrintingSettingsScreenState extends State<PrintingSettingsScreen> {
  int _selectedIndex = 0;
  final _visited = <int>{};

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tabs = [
      _TabMeta(
        icon: Icons.tune_rounded,
        label: l10n.printingSettingsSheetSettingsEntry,
      ),
      _TabMeta(
        icon: Icons.dashboard_customize_outlined,
        label: l10n.printingSettingsSheetDashboardEntry,
      ),
      _TabMeta(
        icon: Icons.extension_outlined,
        label: l10n.printingSettingsExtraFieldsLabel,
      ),
      _TabMeta(
        icon: Icons.backup_outlined,
        label: l10n.printingBackupSettingsSheetEntry,
      ),
    ];
    final header = _SettingsHeader(
      tabs: tabs,
      selectedIndex: _selectedIndex,
      onSelect: (i) => setState(() => _selectedIndex = i),
    );

    // Tabs stay alive once visited so unsaved General edits survive a
    // round-trip to another tab; unvisited tabs don't load until opened.
    _visited.add(_selectedIndex);
    final views = [
      _GeneralSettingsView(header: header),
      _DashboardConfigView(header: header),
      _ExtraFieldsView(header: header),
      _BackupView(header: header),
    ];
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: IndexedStack(
        index: _selectedIndex,
        sizing: StackFit.expand,
        children: [
          for (var i = 0; i < views.length; i++)
            _visited.contains(i) ? views[i] : const SizedBox.shrink(),
        ],
      ),
    );
  }
}

// ─── Chrome helpers ───────────────────────────────────────────────────────────

class _TabMeta {
  const _TabMeta({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

/// Big title plus the tab switcher, shown at the top of every tab.
class _SettingsHeader extends StatelessWidget {
  const _SettingsHeader({
    required this.tabs,
    required this.selectedIndex,
    required this.onSelect,
  });

  final List<_TabMeta> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BigTitle(
          title: l10n.printingSettingsTitle,
          module: HoomiModule.printing,
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (var i = 0; i < tabs.length; i++)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: HChip(
                    label: tabs[i].label,
                    icon: tabs[i].icon,
                    selected: i == selectedIndex,
                    onTap: () => onSelect(i),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// A tab's page: the shell top bar, an optional pinned [banner], then a
/// scrolling glass screen holding [header] and [children].
class _SettingsPage extends StatelessWidget {
  const _SettingsPage({
    required this.header,
    required this.children,
    this.banner,
    this.onRefresh,
  });

  final Widget header;
  final List<Widget> children;
  final Widget? banner;
  final Future<void> Function()? onRefresh;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        shellTopBar(context),
        ?banner,
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeTop: true,
            child: GlassScreen(
              onRefresh: onRefresh,
              children: [header, ...children],
            ),
          ),
        ),
      ],
    );
  }
}

/// 40 px accent-soft rounded square holding a glyph (hub row leading).
class _IconSquare extends StatelessWidget {
  const _IconSquare(this.icon, {this.dim = false});
  final IconData icon;
  final bool dim;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: dim ? g.hair : g.accentSoft,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 20, color: dim ? g.inkMuted : g.accentText),
    );
  }
}

/// Toggle row: icon square, title, helper text and an [HToggle]; the whole
/// row is the tap target.
class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.enabled,
    required this.onChanged,
    this.divider = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final bool enabled;
  final ValueChanged<bool> onChanged;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    return HRow(
      divider: divider,
      leading: _IconSquare(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      onTap: enabled ? () => onChanged(!value) : null,
      trailing: IgnorePointer(
        ignoring: !enabled,
        child: HToggle(
          value: value,
          semanticLabel: title,
          onChanged: onChanged,
        ),
      ),
    );
  }
}

/// Fixed-height loading / error stand-ins inside a scrolling page.
Widget _stateBox(Widget child) => SizedBox(height: 320, child: child);

// ─── General Settings View ────────────────────────────────────────────────────

class _GeneralSettingsView extends ConsumerStatefulWidget {
  const _GeneralSettingsView({required this.header});
  final Widget header;

  @override
  ConsumerState<_GeneralSettingsView> createState() =>
      _GeneralSettingsViewState();
}

class _GeneralSettingsViewState extends ConsumerState<_GeneralSettingsView> {
  final _formKey = GlobalKey<FormState>();
  final _analyticsController = TextEditingController();
  final _retentionController = TextEditingController();

  double? _threshold;
  int? _analyticsMonths;
  int? _retentionMonths;
  bool? _autoArchiveEmpty;
  bool? _externalCatalogEnabled;
  bool _seeded = false;
  bool _submitting = false;

  @override
  void dispose() {
    _analyticsController.dispose();
    _retentionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingSettingsControllerProvider);
    final notifier = ref.read(printingSettingsControllerProvider.notifier);
    final g = context.glass;

    if (state.status == PrintingSettingsStatus.loading &&
        state.settings == null) {
      return _SettingsPage(
        header: widget.header,
        children: [
          _stateBox(LoadingView(message: l10n.printingSettingsLoading)),
        ],
      );
    }

    if (state.status == PrintingSettingsStatus.failure &&
        state.settings == null) {
      return _SettingsPage(
        header: widget.header,
        children: [
          _stateBox(
            ErrorView(
              message: l10n.printingSettingsError,
              retryLabel: l10n.retry,
              onRetry: notifier.refresh,
            ),
          ),
        ],
      );
    }

    final settings = state.settings;
    if (settings == null) return const SizedBox.shrink();

    if (!_seeded) {
      _threshold = settings.lowStockThreshold;
      _analyticsMonths = settings.analyticsWindowMonths;
      _retentionMonths = settings.historyRetentionMonths;
      _autoArchiveEmpty = settings.autoArchiveEmpty;
      _externalCatalogEnabled = settings.externalCatalogEnabled;
      _analyticsController.text = '${settings.analyticsWindowMonths}';
      _retentionController.text = '${settings.historyRetentionMonths}';
      _seeded = true;
    }

    final dirty =
        _threshold != settings.lowStockThreshold ||
        _analyticsMonths != settings.analyticsWindowMonths ||
        _retentionMonths != settings.historyRetentionMonths ||
        _autoArchiveEmpty != settings.autoArchiveEmpty ||
        _externalCatalogEnabled != settings.externalCatalogEnabled;

    return PopScope(
      canPop: !dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final navigator = Navigator.of(context);
        if (await _confirmDiscard(l10n) && mounted) {
          _discardChanges(settings);
          navigator.pop();
        }
      },
      child: Form(
        key: _formKey,
        child: _SettingsPage(
          header: widget.header,
          // Pinned above the scroll view so Save stays reachable after
          // scrolling down to the Integrations toggle.
          banner: dirty
              ? _UnsavedBanner(
                  l10n: l10n,
                  submitting: _submitting,
                  onSave: () => _onSubmit(l10n),
                  onDiscard: () => _discardChanges(settings),
                )
              : null,
          children: [
            // ── Stock Management ───────────────────────────────────────────
            SecTitle(title: l10n.printingSettingsGeneralSectionStock),
            GlassList(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: HSlider(
                    label: l10n.printingSettingsFieldLowStock,
                    value: (_threshold ?? 0.10) * 100,
                    min: 0,
                    max: 100,
                    step: 5,
                    format: (v) => '${v.round()}%',
                    onChanged: (v) {
                      if (_submitting) return;
                      setState(() => _threshold = v.round() / 100);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 2, right: 2, bottom: 10),
                  child: Text(
                    l10n.printingSettingsLowStockHelper,
                    style: hText(context, 13, color: g.inkMuted),
                  ),
                ),
                _ToggleRow(
                  divider: true,
                  icon: Icons.archive_outlined,
                  title: l10n.printingAutoArchiveEmpty,
                  subtitle: l10n.printingAutoArchiveExplanation,
                  value: _autoArchiveEmpty ?? true,
                  enabled: !_submitting,
                  onChanged: (v) => setState(() => _autoArchiveEmpty = v),
                ),
              ],
            ),

            // ── Analytics & History ────────────────────────────────────────
            SecTitle(title: l10n.printingSettingsGeneralSectionAnalytics),
            GlassCard(
              child: _ResponsiveMonthsRow(
                analyticsValue: _analyticsMonths ?? 3,
                retentionValue: _retentionMonths ?? 12,
                analyticsLabel: l10n.printingSettingsFieldAnalyticsWindow,
                retentionLabel: l10n.printingSettingsFieldRetention,
                enabled: !_submitting,
                analyticsController: _analyticsController,
                retentionController: _retentionController,
                validator: _validateMonths,
                onAnalyticsChanged: (v) => setState(() => _analyticsMonths = v),
                onRetentionChanged: (v) => setState(() => _retentionMonths = v),
              ),
            ),

            // ── Integrations ───────────────────────────────────────────────
            SecTitle(title: l10n.printingSettingsGeneralSectionIntegrations),
            GlassList(
              children: [
                _ToggleRow(
                  icon: Icons.cloud_sync_outlined,
                  title: l10n.printingSettingsCatalogToggleLabel,
                  subtitle: l10n.printingSettingsCatalogToggleHelper,
                  value: _externalCatalogEnabled ?? false,
                  enabled: !_submitting,
                  onChanged: (v) => setState(() => _externalCatalogEnabled = v),
                ),
              ],
            ),

            // ── Quick Links ────────────────────────────────────────────────
            SecTitle(title: l10n.printingSettingsQuickLinks),
            GlassList(
              children: [
                HRow(
                  leading: const _IconSquare(Icons.label_outline),
                  title: Text(l10n.printingLabelPresetsSettingsLink),
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: g.inkMuted,
                    size: 22,
                  ),
                  onTap: () => context.push(Routes.printingLabelPresets_),
                ),
              ],
            ),

            if (!dirty)
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Text(
                  _footerSummary(l10n, settings),
                  style: hText(context, 13, color: g.inkMuted),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<bool> _confirmDiscard(AppLocalizations l10n) async {
    final discard = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.printingSettingsDiscardTitle),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.printingSettingsKeepEditing),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.printingSettingsUnsavedDiscard),
          ),
        ],
      ),
    );
    return discard ?? false;
  }

  void _discardChanges(SettingsOut settings) {
    setState(() {
      _threshold = settings.lowStockThreshold;
      _analyticsMonths = settings.analyticsWindowMonths;
      _retentionMonths = settings.historyRetentionMonths;
      _autoArchiveEmpty = settings.autoArchiveEmpty;
      _externalCatalogEnabled = settings.externalCatalogEnabled;
      _analyticsController.text = '${settings.analyticsWindowMonths}';
      _retentionController.text = '${settings.historyRetentionMonths}';
    });
  }

  String? _validateMonths(String? v) {
    final l10n = AppLocalizations.of(context)!;
    if (v == null || v.trim().isEmpty) {
      return l10n.printingSettingsMonthsRequired;
    }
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
    final previouslyLoaded = ref
        .read(printingSettingsControllerProvider)
        .settings;
    final previouslyEnabled = previouslyLoaded?.externalCatalogEnabled ?? false;

    if (!previouslyEnabled && externalCatalogEnabled) {
      final accepted = await _showOptInConfirm(l10n);
      if (!mounted) return;
      if (accepted != true) {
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
          SnackBar(
            content: Text(
              l10n.printingCatalogOptInSyncFailed(
                error is AppException ? error.message : error.toString(),
              ),
            ),
          ),
        );
    }
  }

  String _footerSummary(AppLocalizations l10n, SettingsOut settings) {
    final pct = (settings.lowStockThreshold * 100).round();
    return '${l10n.printingSettingsFieldLowStock}: $pct% · '
        '${l10n.printingSettingsFieldAnalyticsWindow}: ${settings.analyticsWindowMonths} · '
        '${l10n.printingSettingsFieldRetention}: ${settings.historyRetentionMonths}';
  }
}

class _UnsavedBanner extends StatelessWidget {
  const _UnsavedBanner({
    required this.l10n,
    required this.submitting,
    required this.onSave,
    required this.onDiscard,
  });

  final AppLocalizations l10n;
  final bool submitting;
  final VoidCallback onSave;
  final VoidCallback onDiscard;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: g.accentSoft,
        borderRadius: BorderRadius.circular(g.radius),
      ),
      // Wrap: on narrow phones / long translations the buttons drop under
      // the message instead of squeezing it to one letter per line.
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        runSpacing: 6,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.edit_note_rounded, size: 20, color: g.accentText),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  l10n.printingSettingsUnsavedBanner,
                  style: hText(
                    context,
                    14,
                    weight: FontWeight.w700,
                    color: g.accentText,
                  ),
                ),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              HButton.ghost(
                small: true,
                label: l10n.printingSettingsUnsavedDiscard,
                onPressed: submitting ? null : onDiscard,
              ),
              HButton(
                small: true,
                icon: Icons.save_rounded,
                label: l10n.printingSettingsSave,
                loading: submitting,
                onPressed: submitting ? null : onSave,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Lays out the two month fields side-by-side on wide screens, stacked on narrow.
class _ResponsiveMonthsRow extends StatelessWidget {
  const _ResponsiveMonthsRow({
    required this.analyticsValue,
    required this.retentionValue,
    required this.analyticsLabel,
    required this.retentionLabel,
    required this.enabled,
    required this.analyticsController,
    required this.retentionController,
    required this.validator,
    required this.onAnalyticsChanged,
    required this.onRetentionChanged,
  });

  final int analyticsValue;
  final int retentionValue;
  final String analyticsLabel;
  final String retentionLabel;
  final bool enabled;
  final TextEditingController analyticsController;
  final TextEditingController retentionController;
  final FormFieldValidator<String> validator;
  final ValueChanged<int> onAnalyticsChanged;
  final ValueChanged<int> onRetentionChanged;

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 500;
    final analyticsField = _MonthsField(
      controller: analyticsController,
      label: analyticsLabel,
      icon: Icons.timeline_rounded,
      enabled: enabled,
      onChanged: onAnalyticsChanged,
      validator: validator,
    );
    final retentionField = _MonthsField(
      controller: retentionController,
      label: retentionLabel,
      icon: Icons.history_rounded,
      enabled: enabled,
      onChanged: onRetentionChanged,
      validator: validator,
    );

    if (narrow) {
      return Column(
        children: [analyticsField, const SizedBox(height: 14), retentionField],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: analyticsField),
        const SizedBox(width: 14),
        Expanded(child: retentionField),
      ],
    );
  }
}

class _MonthsField extends StatelessWidget {
  const _MonthsField({
    required this.controller,
    required this.label,
    required this.icon,
    required this.enabled,
    required this.onChanged,
    required this.validator,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final bool enabled;
  final ValueChanged<int> onChanged;
  final FormFieldValidator<String> validator;

  @override
  Widget build(BuildContext context) {
    // Field chrome (fill, pill border) comes from the glass input theme.
    return TextFormField(
      controller: controller,
      enabled: enabled,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 20),
        suffixText: AppLocalizations.of(context)!.printingSettingsMonthsSuffix,
      ),
      validator: validator,
      onChanged: (v) {
        final parsed = int.tryParse(v.trim());
        if (parsed != null) onChanged(parsed);
      },
    );
  }
}

// ─── Dashboard Config View ────────────────────────────────────────────────────

class _DashboardConfigView extends ConsumerWidget {
  const _DashboardConfigView({required this.header});
  final Widget header;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingDashboardConfigControllerProvider);
    final notifier = ref.read(
      printingDashboardConfigControllerProvider.notifier,
    );

    ref.listen<PrintingDashboardConfigState>(
      printingDashboardConfigControllerProvider,
      (prev, next) {
        final wasClean = prev?.error == null;
        final nowDirty = next.error != null;
        if (wasClean && nowDirty && context.mounted) {
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(content: Text(l10n.printingDashboardConfigSaveError)),
            );
        }
      },
    );

    if (state.status == PrintingDashboardConfigStatus.failure &&
        state.widgets.isEmpty) {
      return _SettingsPage(
        header: header,
        children: [
          _stateBox(
            ErrorView(
              message: l10n.printingDashboardConfigError,
              retryLabel: l10n.retry,
              onRetry: notifier.refresh,
            ),
          ),
        ],
      );
    }

    if (state.widgets.isEmpty) {
      return _SettingsPage(
        header: header,
        children: [
          _stateBox(LoadingView(message: l10n.printingDashboardConfigLoading)),
        ],
      );
    }

    return _SettingsPage(
      header: header,
      children: [
        HBanner(
          icon: Icons.info_outline_rounded,
          title: l10n.printingSettingsDashboardHint,
          margin: const EdgeInsets.only(top: 12),
        ),
        Row(
          children: [
            Expanded(
              child: SecTitle(title: l10n.printingSettingsSheetDashboardEntry),
            ),
            const SizedBox(width: 8),
            HPill(
              label:
                  '${state.widgets.where((w) => w.visible).length} / ${state.widgets.length}',
            ),
          ],
        ),
        ReorderableListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          buildDefaultDragHandles: false,
          itemCount: state.widgets.length,
          // ignore: deprecated_member_use, onReorderItem migration pending (newIndex semantics differ)
          onReorder: notifier.reorder,
          proxyDecorator: (child, index, animation) =>
              Material(color: Colors.transparent, child: child),
          itemBuilder: (context, index) {
            final widget = state.widgets[index];
            return _WidgetRow(
              key: ValueKey(widget.id),
              index: index,
              widget: widget,
              title: _widgetTitle(l10n, widget.id),
              subtitle: _widgetSubtitle(l10n, widget.id),
              icon: _widgetIcon(widget.id),
              onToggle: (v) => notifier.setVisible(widget.id, v),
            );
          },
        ),
      ],
    );
  }

  String _widgetTitle(AppLocalizations l10n, String id) {
    switch (id) {
      case 'stat_cards':
        return l10n.printingWidgetStatCardsTitle;
      case 'consumption_chart':
        return l10n.printingWidgetConsumptionTitle;
      case 'spend_chart':
        return l10n.printingWidgetSpendTitle;
      case 'usage_by_type':
        return l10n.printingWidgetUsageByTypeTitle;
      case 'cost_by_material':
        return l10n.printingWidgetCostByMaterialTitle;
      case 'time_by_material':
        return l10n.printingWidgetTimeByMaterialTitle;
      case 'time_by_printer':
        return l10n.printingWidgetTimeByPrinterTitle;
      default:
        return id;
    }
  }

  String _widgetSubtitle(AppLocalizations l10n, String id) {
    return switch (id) {
      'stat_cards' => l10n.printingWidgetStatCardsSubtitle,
      'consumption_chart' => l10n.printingWidgetConsumptionSubtitle,
      'spend_chart' => l10n.printingWidgetSpendSubtitle,
      'usage_by_type' => l10n.printingWidgetUsageByTypeSubtitle,
      'cost_by_material' => l10n.printingWidgetCostByMaterialSubtitle,
      'time_by_material' => l10n.printingWidgetTimeByMaterialSubtitle,
      'time_by_printer' => l10n.printingWidgetTimeByPrinterSubtitle,
      _ => '',
    };
  }

  IconData _widgetIcon(String id) {
    switch (id) {
      case 'stat_cards':
        return Icons.grid_view_rounded;
      case 'consumption_chart':
        return Icons.show_chart_rounded;
      case 'spend_chart':
        return Icons.attach_money_rounded;
      case 'usage_by_type':
        return Icons.donut_small_rounded;
      case 'cost_by_material':
        return Icons.category_outlined;
      case 'time_by_material':
        return Icons.timer_outlined;
      case 'time_by_printer':
        return Icons.print_outlined;
      default:
        return Icons.widgets_outlined;
    }
  }
}

class _WidgetRow extends StatelessWidget {
  const _WidgetRow({
    super.key,
    required this.index,
    required this.widget,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onToggle,
  });

  final int index;
  final WidgetConfig widget;
  final String title;
  final String subtitle;
  final IconData icon;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final isVisible = widget.visible;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Opacity(
        opacity: isVisible ? 1.0 : 0.55,
        child: GlassCard(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 6, 10, 6),
          child: Row(
            children: [
              // Drag handle (44 px hit area).
              ReorderableDragStartListener(
                index: index,
                child: SizedBox(
                  width: 44,
                  height: 44,
                  child: Icon(
                    Icons.drag_indicator_rounded,
                    color: g.inkMuted,
                    size: 22,
                  ),
                ),
              ),
              _IconSquare(icon, dim: !isVisible),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: hText(context, 15, weight: FontWeight.w700),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      subtitle,
                      style: hText(context, 13, color: g.inkSoft),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              HToggle(
                value: isVisible,
                semanticLabel: title,
                onChanged: onToggle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Extra Fields View ────────────────────────────────────────────────────────

class _ExtraFieldsView extends ConsumerWidget {
  const _ExtraFieldsView({required this.header});
  final Widget header;

  static const _entityTypes = <String>['manufacturer', 'filament', 'spool'];

  String _label(AppLocalizations l10n, String entityType) =>
      localizedExtraFieldEntity(entityType, l10n);

  IconData _entityIcon(String entityType) {
    switch (entityType) {
      case 'manufacturer':
        return Icons.factory_outlined;
      case 'filament':
        return Icons.linear_scale_rounded;
      case 'spool':
        return Icons.circle_outlined;
      default:
        return Icons.extension_outlined;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingExtraFieldDefsControllerProvider);
    final notifier = ref.read(
      printingExtraFieldDefsControllerProvider.notifier,
    );

    if (state.status == PrintingExtraFieldDefsStatus.loading &&
        state.defs.isEmpty) {
      return _SettingsPage(
        header: header,
        children: [
          _stateBox(LoadingView(message: l10n.printingExtraFieldsLoading)),
        ],
      );
    }

    if (state.status == PrintingExtraFieldDefsStatus.failure &&
        state.defs.isEmpty) {
      return _SettingsPage(
        header: header,
        children: [
          _stateBox(
            ErrorView(
              message: l10n.printingExtraFieldsError,
              retryLabel: l10n.retry,
              onRetry: notifier.load,
            ),
          ),
        ],
      );
    }

    return _SettingsPage(
      header: header,
      onRefresh: notifier.load,
      children: [
        // ── Entity selector ──────────────────────────────────────────────
        const SizedBox(height: 14),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final e in _entityTypes)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: HChip(
                    label: _label(l10n, e),
                    icon: _entityIcon(e),
                    selected: state.entityType == e,
                    onTap: () {
                      if (e != state.entityType) notifier.setEntityType(e);
                    },
                  ),
                ),
            ],
          ),
        ),

        // ── Field count ──────────────────────────────────────────────────
        Row(
          children: [
            Expanded(child: SecTitle(title: _label(l10n, state.entityType))),
            const SizedBox(width: 8),
            HPill(label: l10n.printingExtraFieldsCountLabel(state.defs.length)),
          ],
        ),

        // ── List ─────────────────────────────────────────────────────────
        if (state.defs.isEmpty)
          EmptyStateView(
            icon: Icons.extension_outlined,
            title: l10n.printingExtraFieldsNoDataTitle,
            subtitle: l10n.printingExtraFieldsNoDataSubtitle(
              _label(l10n, state.entityType),
            ),
            action: HButton(
              icon: Icons.add_rounded,
              label: l10n.printingExtraFieldsAddAction,
              onPressed: () => _showCreate(context, state.entityType),
            ),
          )
        else ...[
          GlassList(
            children: [
              for (final (i, def) in state.defs.indexed)
                _DefRow(
                  def: def,
                  l10n: l10n,
                  divider: i > 0,
                  onEdit: () => _showEdit(context, def),
                  onDelete: () =>
                      _confirmDelete(context, l10n, ref, notifier, def),
                ),
            ],
          ),
          const SizedBox(height: 16),
          HButton.tonal(
            full: true,
            icon: Icons.add_rounded,
            label: l10n.printingExtraFieldsAddAction,
            onPressed: () => _showCreate(context, state.entityType),
          ),
        ],
      ],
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
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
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
        SnackBar(
          content: Text(l10n.printingExtraFieldsDeleteSuccess(def.name)),
        ),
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
    required this.divider,
    required this.onEdit,
    required this.onDelete,
  });

  final ExtraFieldDefOut def;
  final AppLocalizations l10n;
  final bool divider;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final unitSuffix = def.unit != null && def.unit!.isNotEmpty
        ? ' (${def.unit})'
        : '';

    return HRow(
      divider: divider,
      leading: const _IconSquare(Icons.extension_outlined),
      title: Text(def.name),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            HPill(
              label:
                  '${localizedExtraFieldType(def.fieldType, l10n)}$unitSuffix',
            ),
            if (def.choices.isNotEmpty)
              HPill(
                label: l10n.printingExtraFieldsChoicesSuffix(
                  def.choices.length,
                ),
              ),
          ],
        ),
      ),
      onTap: onEdit,
      trailing: PopupMenuButton<_RowAction>(
        icon: Icon(Icons.more_vert_rounded, color: g.inkMuted),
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
                const Icon(Icons.edit_outlined, size: 18),
                const SizedBox(width: 8),
                Text(l10n.printingExtraFieldsEditAction),
              ],
            ),
          ),
          PopupMenuItem(
            value: _RowAction.delete,
            child: Row(
              children: [
                Icon(
                  Icons.delete_outline_rounded,
                  color: g.danger.fg,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  l10n.printingExtraFieldsDeleteAction,
                  style: TextStyle(color: g.danger.fg),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum _RowAction { edit, delete }

// ─── Backup View ──────────────────────────────────────────────────────────────

class _BackupView extends ConsumerWidget {
  const _BackupView({required this.header});
  final Widget header;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingBackupControllerProvider);
    final g = context.glass;

    return _SettingsPage(
      header: header,
      children: [
        // ── Export ─────────────────────────────────────────────────────────
        SecTitle(title: l10n.printingBackupExportSection),
        _ExportCard(state: state),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
          child: Text(
            l10n.printingSettingsBackupNote,
            style: hText(context, 13, color: g.inkMuted),
          ),
        ),

        // ── Import ─────────────────────────────────────────────────────────
        SecTitle(title: l10n.printingBackupImportSection),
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

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Status / progress
          if (state.isExporting)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _ProgressRow(label: l10n.printingBackupExporting),
            ),
          if (state.exportStatus == PrintingBackupExportStatus.failure &&
              !state.isExporting)
            HBanner(
              tone: HTone.danger,
              icon: Icons.error_outline_rounded,
              title: l10n.printingBackupExportFailed,
              margin: const EdgeInsets.only(bottom: 14),
            ),
          HButton(
            full: true,
            icon: Icons.download_rounded,
            label: l10n.printingBackupExportButton,
            loading: state.isExporting,
            onPressed: state.isExporting ? null : () => _onExport(context, ref),
          ),
        ],
      ),
    );
  }

  Future<void> _onExport(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final response = await ref
        .read(printingBackupControllerProvider.notifier)
        .exportBackup();
    if (!context.mounted || response == null) return;

    final bytes = Uint8List.fromList(
      utf8.encode(jsonEncode(response.toJson())),
    );
    final filename = _defaultFilename();

    try {
      final isDesktop =
          !kIsWeb &&
          (Platform.isMacOS || Platform.isWindows || Platform.isLinux);
      if (isDesktop) {
        final saved = await FilePicker.saveFile(
          dialogTitle: l10n.printingBackupExportButton,
          fileName: filename,
          bytes: bytes,
        );
        if (!context.mounted || saved == null) return;
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(content: Text(l10n.printingBackupExportSuccess)),
          );
      } else {
        final dir = await getTemporaryDirectory();
        final tempFile = File(p.join(dir.path, filename));
        await tempFile.writeAsBytes(bytes, flush: true);
        if (!context.mounted) return;
        await SharePlus.instance.share(
          ShareParams(
            files: [XFile(tempFile.path)],
            subject: l10n.printingBackupExportSuccess,
          ),
        );
      }
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.printingBackupExportFailed)));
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

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Progress / failure
          if (state.isImporting)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _ProgressRow(label: l10n.printingBackupImporting),
            ),
          if (state.importStatus == PrintingBackupImportStatus.failure &&
              !state.isImporting)
            HBanner(
              tone: HTone.danger,
              icon: Icons.error_outline_rounded,
              title: _failureMessage(context, l10n),
              margin: const EdgeInsets.only(bottom: 14),
            ),

          // Success result
          if (state.importStatus == PrintingBackupImportStatus.success &&
              state.lastImport != null)
            _ImportSuccessPanel(result: state.lastImport!, l10n: l10n),

          HButton.tonal(
            full: true,
            icon: Icons.upload_rounded,
            label: l10n.printingBackupImportButton,
            loading: state.isImporting,
            onPressed: state.isImporting ? null : () => _onImport(context, ref),
          ),
        ],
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
    final picked = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (picked == null || picked.path == null) {
      return;
    }
    final file = File(picked.path!);
    final preview = PrintingBackupController.previewFromBytes(
      await file.readAsBytes(),
    );
    if (!context.mounted) return;

    // Not JSON / not a printing export: say so instead of offering to
    // "import 0 records".
    if (preview.total == 0 && !preview.hasSettings) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.printingBackupInvalidFile)));
      return;
    }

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
              const SizedBox(height: 16),
              if (preview.filaments > 0)
                Text(l10n.printingBackupPreviewFilaments(preview.filaments)),
              if (preview.spools > 0)
                Text(l10n.printingBackupPreviewSpools(preview.spools)),
              if (preview.printJobs > 0)
                Text(l10n.printingBackupPreviewPrintJobs(preview.printJobs)),
              if (preview.manufacturers > 0)
                Text(
                  l10n.printingBackupPreviewManufacturers(
                    preview.manufacturers,
                  ),
                ),
              if (preview.extraFieldDefs > 0)
                Text(
                  l10n.printingBackupPreviewExtraFieldDefs(
                    preview.extraFieldDefs,
                  ),
                ),
              if (preview.hasSettings) Text(l10n.printingBackupPreviewSettings),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.printingBackupImportCta),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    await ref
        .read(printingBackupControllerProvider.notifier)
        .importBackup(file);
  }
}

class _ImportSuccessPanel extends StatelessWidget {
  const _ImportSuccessPanel({required this.result, required this.l10n});

  final BackupImportResult result;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final notes = [
      if (result.skipped > 0) l10n.printingBackupImportSkipped(result.skipped),
      if (result.errors.isNotEmpty)
        l10n.printingBackupImportErrors(result.errors.length),
    ];
    return HBanner(
      tone: result.errors.isNotEmpty ? HTone.warn : HTone.ok,
      icon: Icons.check_circle_rounded,
      title: l10n.printingBackupImportSuccess(result.imported),
      subtitle: notes.isEmpty ? null : notes.join('\n'),
      margin: const EdgeInsets.only(bottom: 14),
    );
  }
}

class _ProgressRow extends StatelessWidget {
  const _ProgressRow({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Row(
      children: [
        SizedBox(
          width: 18,
          height: 18,
          child: CircularProgressIndicator(strokeWidth: 2, color: g.accent),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Text(label, style: hText(context, 14, color: g.inkSoft)),
        ),
      ],
    );
  }
}
