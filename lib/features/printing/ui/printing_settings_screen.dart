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
import '../../../core/routing/adaptive_shell.dart';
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

class _PrintingSettingsScreenState extends State<PrintingSettingsScreen>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  final _visited = <int>{};
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this)
      ..addListener(() {
        if (_tabController.indexIsChanging) return;
        setState(() => _selectedIndex = _tabController.index);
      });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDesktop = MediaQuery.sizeOf(context).width >= 800;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    // Tab metadata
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

    // Tabs stay alive once visited so unsaved General edits survive a
    // round-trip to another tab; unvisited tabs don't load until opened.
    _visited.add(_selectedIndex);
    const views = [
      _GeneralSettingsView(),
      _DashboardConfigView(),
      _ExtraFieldsView(),
      _BackupView(),
    ];
    final body = Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: IndexedStack(
          index: _selectedIndex,
          sizing: StackFit.expand,
          children: [
            for (var i = 0; i < views.length; i++)
              _visited.contains(i) ? views[i] : const SizedBox.shrink(),
          ],
        ),
      ),
    );

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerLowest,
      appBar: AppBar(
        title: Text(l10n.printingSettingsTitle),
        centerTitle: false,
        leading: shellLeading(context),
        // Desktop navigates via the side rail; a second tab bar duplicated it.
        bottom: isDesktop
            ? null
            : PreferredSize(
                preferredSize: const Size.fromHeight(48),
                child: _MobileTabBar(
                  controller: _tabController,
                  tabs: tabs,
                  colors: colors,
                ),
              ),
      ),
      body: isDesktop
          ? Row(
              children: [
                _DesktopNav(
                  selectedIndex: _selectedIndex,
                  tabs: tabs,
                  colors: colors,
                  onSelect: (i) {
                    setState(() => _selectedIndex = i);
                    _tabController.index = i;
                  },
                ),
                Expanded(child: body),
              ],
            )
          : body,
    );
  }
}

// ─── Navigation helpers ───────────────────────────────────────────────────────

class _TabMeta {
  const _TabMeta({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

class _DesktopNav extends StatelessWidget {
  const _DesktopNav({
    required this.selectedIndex,
    required this.tabs,
    required this.colors,
    required this.onSelect,
  });

  final int selectedIndex;
  final List<_TabMeta> tabs;
  final HoomiColors colors;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 220,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: BorderDirectional(
          end: BorderSide(color: colors.hairline, width: 1),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: HoomiSpacing.xs),
            for (int i = 0; i < tabs.length; i++)
              _DesktopNavItem(
                tab: tabs[i],
                selected: selectedIndex == i,
                colors: colors,
                onTap: () => onSelect(i),
              ),
          ],
        ),
      ),
    );
  }
}

class _DesktopNavItem extends StatelessWidget {
  const _DesktopNavItem({
    required this.tab,
    required this.selected,
    required this.colors,
    required this.onTap,
  });

  final _TabMeta tab;
  final bool selected;
  final HoomiColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: selected
              ? colors.accent.withValues(alpha: 0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: 14,
              ),
              child: Row(
                children: [
                  Icon(
                    tab.icon,
                    size: 20,
                    color: selected ? colors.accent : colors.inkMuted,
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: Text(
                      tab.label,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: selected ? colors.accent : colors.inkSoft,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MobileTabBar extends StatelessWidget {
  const _MobileTabBar({
    required this.controller,
    required this.tabs,
    required this.colors,
  });

  final TabController controller;
  final List<_TabMeta> tabs;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: controller,
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      indicatorColor: colors.accent,
      labelColor: colors.accent,
      unselectedLabelColor: colors.inkMuted,
      dividerHeight: 0,
      tabs: tabs
          .map(
            (t) => Tab(
              height: 48,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(t.icon, size: 18),
                  const SizedBox(width: HoomiSpacing.xs),
                  Text(t.label),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

// ─── General Settings View ────────────────────────────────────────────────────

class _GeneralSettingsView extends ConsumerStatefulWidget {
  const _GeneralSettingsView();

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
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (state.status == PrintingSettingsStatus.loading &&
        state.settings == null) {
      return LoadingView(message: l10n.printingSettingsLoading);
    }

    if (state.status == PrintingSettingsStatus.failure &&
        state.settings == null) {
      return ErrorView(
        message: l10n.printingSettingsError,
        retryLabel: l10n.retry,
        onRetry: notifier.refresh,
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Unsaved Changes Banner ─────────────────────────────────────
            // Pinned above the scroll view so Save stays reachable after
            // scrolling down to the Integrations toggle.
            AnimatedCrossFade(
              firstChild: const SizedBox(width: double.infinity),
              secondChild: _UnsavedBanner(
                l10n: l10n,
                colors: colors,
                submitting: _submitting,
                onSave: () => _onSubmit(l10n),
                onDiscard: () => _discardChanges(settings),
              ),
              crossFadeState: dirty
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 250),
            ),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    sliver: SliverList.list(
                      children: [
                        // ── Stock Management ─────────────────────────────────────
                        _SectionHeader(
                          icon: Icons.inventory_2_outlined,
                          label: l10n.printingSettingsGeneralSectionStock,
                          colors: colors,
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        HoomiCard(
                          child: Padding(
                            padding: const EdgeInsets.all(HoomiSpacing.lg),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _ThresholdSlider(
                                  value: _threshold ?? 0.10,
                                  label: l10n.printingSettingsFieldLowStock,
                                  helper: l10n.printingSettingsLowStockHelper,
                                  enabled: !_submitting,
                                  onChanged: (v) =>
                                      setState(() => _threshold = v),
                                  colors: colors,
                                ),
                                Divider(
                                  color: colors.hairline,
                                  height: HoomiSpacing.xl,
                                ),
                                _ToggleRow(
                                  icon: Icons.archive_outlined,
                                  title: l10n.printingAutoArchiveEmpty,
                                  subtitle: l10n.printingAutoArchiveExplanation,
                                  value: _autoArchiveEmpty ?? true,
                                  enabled: !_submitting,
                                  colors: colors,
                                  onChanged: (v) =>
                                      setState(() => _autoArchiveEmpty = v),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: HoomiSpacing.lg),

                        // ── Analytics & History ──────────────────────────────────
                        _SectionHeader(
                          icon: Icons.bar_chart_rounded,
                          label: l10n.printingSettingsGeneralSectionAnalytics,
                          colors: colors,
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        HoomiCard(
                          child: Padding(
                            padding: const EdgeInsets.all(HoomiSpacing.lg),
                            child: _ResponsiveMonthsRow(
                              analyticsValue: _analyticsMonths ?? 3,
                              retentionValue: _retentionMonths ?? 12,
                              analyticsLabel:
                                  l10n.printingSettingsFieldAnalyticsWindow,
                              retentionLabel:
                                  l10n.printingSettingsFieldRetention,
                              enabled: !_submitting,
                              analyticsController: _analyticsController,
                              retentionController: _retentionController,
                              validator: _validateMonths,
                              onAnalyticsChanged: (v) =>
                                  setState(() => _analyticsMonths = v),
                              onRetentionChanged: (v) =>
                                  setState(() => _retentionMonths = v),
                            ),
                          ),
                        ),

                        const SizedBox(height: HoomiSpacing.lg),

                        // ── Integrations ─────────────────────────────────────────
                        _SectionHeader(
                          icon: Icons.cloud_sync_outlined,
                          label:
                              l10n.printingSettingsGeneralSectionIntegrations,
                          colors: colors,
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        HoomiCard(
                          child: Padding(
                            padding: const EdgeInsets.all(HoomiSpacing.md),
                            child: _ToggleRow(
                              icon: Icons.cloud_sync_outlined,
                              title: l10n.printingSettingsCatalogToggleLabel,
                              subtitle:
                                  l10n.printingSettingsCatalogToggleHelper,
                              value: _externalCatalogEnabled ?? false,
                              enabled: !_submitting,
                              colors: colors,
                              onChanged: (v) =>
                                  setState(() => _externalCatalogEnabled = v),
                            ),
                          ),
                        ),

                        const SizedBox(height: HoomiSpacing.lg),

                        // ── Quick Links ──────────────────────────────────────────
                        _SectionHeader(
                          icon: Icons.link_rounded,
                          label: l10n.printingSettingsQuickLinks,
                          colors: colors,
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        HoomiCard(
                          onTap: () =>
                              context.push(Routes.printingLabelPresets_),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: HoomiSpacing.md,
                              vertical: HoomiSpacing.sm + 2,
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(
                                    HoomiSpacing.sm,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colors.accent.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(
                                      HoomiSpacing.radiusMd,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.label_outline,
                                    color: colors.accent,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: HoomiSpacing.md),
                                Expanded(
                                  child: Text(
                                    l10n.printingLabelPresetsSettingsLink,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(fontWeight: FontWeight.w500),
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  color: colors.inkMuted,
                                  size: 20,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.xl),

                        // ── Save Button (bottom fallback for mobile) ─────────────
                        if (!dirty)
                          Center(
                            child: Text(
                              _footerSummary(l10n, settings),
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: colors.inkMuted),
                              textAlign: TextAlign.center,
                            ),
                          ),

                        const SizedBox(height: HoomiSpacing.xl),
                      ],
                    ),
                  ),
                ],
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

// ─── Reusable sub-widgets ─────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.icon,
    required this.label,
    required this.colors,
  });

  final IconData icon;
  final String label;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: colors.accent),
        const SizedBox(width: HoomiSpacing.xs),
        Flexible(
          child: Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: colors.inkSoft,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ],
    );
  }
}

class _UnsavedBanner extends StatelessWidget {
  const _UnsavedBanner({
    required this.l10n,
    required this.colors,
    required this.submitting,
    required this.onSave,
    required this.onDiscard,
  });

  final AppLocalizations l10n;
  final HoomiColors colors;
  final bool submitting;
  final VoidCallback onSave;
  final VoidCallback onDiscard;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: colors.accent.withValues(alpha: 0.08),
        border: Border(
          bottom: BorderSide(color: colors.accent.withValues(alpha: 0.2)),
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      // Wrap: on narrow phones / long translations the buttons drop under
      // the message instead of squeezing it to one letter per line.
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: HoomiSpacing.sm,
        runSpacing: HoomiSpacing.xs,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.edit_note_rounded, size: 18, color: colors.accent),
              const SizedBox(width: HoomiSpacing.sm),
              Flexible(
                child: Text(
                  l10n.printingSettingsUnsavedBanner,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.accent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          Wrap(
            spacing: HoomiSpacing.xs,
            children: [
              TextButton(
                onPressed: submitting ? null : onDiscard,
                style: TextButton.styleFrom(foregroundColor: colors.inkSoft),
                child: Text(l10n.printingSettingsUnsavedDiscard),
              ),
              FilledButton.icon(
                onPressed: submitting ? null : onSave,
                icon: submitting
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save_rounded, size: 16),
                label: Text(l10n.printingSettingsSave),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.enabled,
    required this.colors,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final bool enabled;
  final HoomiColors colors;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    // SwitchListTile: whole row is the tap target and is announced as one
    // labelled switch by screen readers.
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      secondary: Container(
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        decoration: BoxDecoration(
          color: colors.accent.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: Icon(icon, color: colors.accent, size: 20),
      ),
      title: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(subtitle),
      value: value,
      onChanged: enabled ? onChanged : null,
    );
  }
}

class _ThresholdSlider extends StatelessWidget {
  const _ThresholdSlider({
    required this.value,
    required this.label,
    required this.helper,
    required this.enabled,
    required this.onChanged,
    required this.colors,
  });

  final double value;
  final String label;
  final String helper;
  final bool enabled;
  final ValueChanged<double> onChanged;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pct = (value * 100).round();

    // Color the badge based on threshold: low% = green, high% = red
    final badgeColor = pct <= 15
        ? colors.success
        : pct <= 35
        ? colors.warning
        : colors.danger;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    helper,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: HoomiSpacing.md),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: badgeColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
                border: Border.all(color: badgeColor.withValues(alpha: 0.3)),
              ),
              child: Text(
                '$pct%',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: badgeColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: colors.accent,
            inactiveTrackColor: colors.accent.withValues(alpha: 0.15),
            thumbColor: colors.accent,
            overlayColor: colors.accent.withValues(alpha: 0.12),
            trackHeight: 4,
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
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '0%',
              style: theme.textTheme.labelSmall?.copyWith(
                color: colors.inkMuted,
              ),
            ),
            Text(
              '50%',
              style: theme.textTheme.labelSmall?.copyWith(
                color: colors.inkMuted,
              ),
            ),
            Text(
              '100%',
              style: theme.textTheme.labelSmall?.copyWith(
                color: colors.inkMuted,
              ),
            ),
          ],
        ),
      ],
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
        children: [
          analyticsField,
          const SizedBox(height: HoomiSpacing.md),
          retentionField,
        ],
      );
    }
    return Row(
      children: [
        Expanded(child: analyticsField),
        const SizedBox(width: HoomiSpacing.md),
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
    return TextFormField(
      controller: controller,
      enabled: enabled,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        filled: true,
        fillColor: Theme.of(
          context,
        ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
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
  const _DashboardConfigView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingDashboardConfigControllerProvider);
    final notifier = ref.read(
      printingDashboardConfigControllerProvider.notifier,
    );
    final colors = Theme.of(context).extension<HoomiColors>()!;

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

    if (state.status == PrintingDashboardConfigStatus.loading &&
        state.widgets.isEmpty) {
      return LoadingView(message: l10n.printingDashboardConfigLoading);
    }

    if (state.status == PrintingDashboardConfigStatus.failure &&
        state.widgets.isEmpty) {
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
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ── Hint banner ──────────────────────────────────────────────────
        Container(
          margin: const EdgeInsets.fromLTRB(
            HoomiSpacing.md,
            HoomiSpacing.md,
            HoomiSpacing.md,
            0,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: colors.info.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            border: Border.all(color: colors.info.withValues(alpha: 0.2)),
          ),
          child: Row(
            children: [
              Icon(Icons.info_outline_rounded, size: 16, color: colors.info),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  l10n.printingSettingsDashboardHint,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: colors.info),
                ),
              ),
            ],
          ),
        ),

        // ── Widget count ─────────────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(
            HoomiSpacing.md,
            HoomiSpacing.md,
            HoomiSpacing.md,
            HoomiSpacing.xs,
          ),
          child: Row(
            children: [
              Expanded(
                child: _SectionHeader(
                  icon: Icons.dashboard_customize_outlined,
                  label: l10n.printingSettingsSheetDashboardEntry,
                  colors: colors,
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              _CountBadge(
                count: state.widgets.where((w) => w.visible).length,
                total: state.widgets.length,
                colors: colors,
              ),
            ],
          ),
        ),

        // ── Reorderable list ─────────────────────────────────────────────
        Expanded(
          child: ReorderableListView.builder(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.xs,
            ),
            buildDefaultDragHandles: false,
            itemCount: state.widgets.length,
            onReorder: notifier.reorder,
            proxyDecorator: (child, index, animation) =>
                Material(color: Colors.transparent, child: child),
            itemBuilder: (context, index) {
              final widget = state.widgets[index];
              return _WidgetRow(
                key: ValueKey(widget.id),
                index: index,
                widget: widget,
                colors: colors,
                title: _widgetTitle(l10n, widget.id),
                subtitle: _widgetSubtitle(l10n, widget.id),
                icon: _widgetIcon(widget.id),
                onToggle: (v) => notifier.setVisible(widget.id, v),
              );
            },
          ),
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

class _CountBadge extends StatelessWidget {
  const _CountBadge({
    required this.count,
    required this.total,
    required this.colors,
  });
  final int count;
  final int total;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: colors.accent.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Text(
        '$count / $total',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: colors.accent,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _WidgetRow extends StatelessWidget {
  const _WidgetRow({
    super.key,
    required this.index,
    required this.widget,
    required this.colors,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onToggle,
  });

  final int index;
  final WidgetConfig widget;
  final HoomiColors colors;
  final String title;
  final String subtitle;
  final IconData icon;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isVisible = widget.visible;

    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: isVisible ? 1.0 : 0.55,
        child: HoomiCard(
          child: Row(
            children: [
              // Drag handle
              ReorderableDragStartListener(
                index: index,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.sm,
                    vertical: HoomiSpacing.md,
                  ),
                  child: Icon(
                    Icons.drag_indicator_rounded,
                    color: colors.inkMuted,
                    size: 20,
                  ),
                ),
              ),
              // Icon
              Container(
                padding: const EdgeInsets.all(HoomiSpacing.sm),
                margin: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                decoration: BoxDecoration(
                  color: isVisible
                      ? colors.accent.withValues(alpha: 0.1)
                      : colors.hairlineSoft,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                child: Icon(
                  icon,
                  size: 18,
                  color: isVisible ? colors.accent : colors.inkMuted,
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              // Title + subtitle
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.sm,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkMuted,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
              // Toggle
              Semantics(
                label: title,
                child: Switch(
                  value: isVisible,
                  onChanged: onToggle,
                  activeTrackColor: colors.accent,
                ),
              ),
              const SizedBox(width: HoomiSpacing.xs),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Extra Fields View ────────────────────────────────────────────────────────

class _ExtraFieldsView extends ConsumerWidget {
  const _ExtraFieldsView();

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
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (state.status == PrintingExtraFieldDefsStatus.loading &&
        state.defs.isEmpty) {
      return LoadingView(message: l10n.printingExtraFieldsLoading);
    }

    if (state.status == PrintingExtraFieldDefsStatus.failure &&
        state.defs.isEmpty) {
      return ErrorView(
        message: l10n.printingExtraFieldsError,
        retryLabel: l10n.retry,
        onRetry: notifier.load,
      );
    }

    return Column(
      children: [
        // ── Entity selector + Add button ─────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(
            HoomiSpacing.md,
            HoomiSpacing.md,
            HoomiSpacing.md,
            0,
          ),
          child: Row(
            children: [
              // Entity chip selector
              Expanded(
                flex: 3,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final e in _entityTypes)
                        Padding(
                          padding: const EdgeInsetsDirectional.only(
                            end: HoomiSpacing.sm,
                          ),
                          child: _EntityChip(
                            label: _label(l10n, e),
                            icon: _entityIcon(e),
                            selected: state.entityType == e,
                            colors: colors,
                            onTap: () {
                              if (e != state.entityType) {
                                notifier.setEntityType(e);
                              }
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              // Flexible so a long translation ellipsizes instead of
              // overflowing the row on phones.
              Flexible(
                flex: 2,
                child: FilledButton.icon(
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: Text(
                    l10n.printingExtraFieldsAddAction,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onPressed: () => _showCreate(context, state.entityType),
                  style: FilledButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.md,
                      vertical: HoomiSpacing.sm,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // ── Field count ──────────────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(
            HoomiSpacing.md,
            HoomiSpacing.md,
            HoomiSpacing.md,
            HoomiSpacing.xs,
          ),
          child: Row(
            children: [
              Expanded(
                child: _SectionHeader(
                  icon: _entityIcon(state.entityType),
                  label: _label(l10n, state.entityType),
                  colors: colors,
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colors.surfaceAlt,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
                  border: Border.all(color: colors.hairline),
                ),
                child: Text(
                  l10n.printingExtraFieldsCountLabel(state.defs.length),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.inkMuted,
                  ),
                ),
              ),
            ],
          ),
        ),

        // ── List ─────────────────────────────────────────────────────────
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

  Widget _buildEmpty(
    BuildContext context,
    AppLocalizations l10n,
    String entityType,
  ) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xl),
        child: Center(
          child: EmptyStateView(
            icon: Icons.extension_outlined,
            title: l10n.printingExtraFieldsNoDataTitle,
            subtitle: l10n.printingExtraFieldsNoDataSubtitle(
              _label(l10n, entityType),
            ),
            action: FilledButton.icon(
              icon: const Icon(Icons.add_rounded, size: 18),
              onPressed: () => _showCreate(context, entityType),
              label: Text(l10n.printingExtraFieldsAddAction),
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

class _EntityChip extends StatelessWidget {
  const _EntityChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.colors,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final HoomiColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(
        color: selected
            ? colors.accent.withValues(alpha: 0.12)
            : colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
        border: Border.all(
          color: selected
              ? colors.accent.withValues(alpha: 0.4)
              : colors.hairline,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.sm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 16,
                color: selected ? colors.accent : colors.inkMuted,
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: selected ? colors.accent : colors.inkSoft,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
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
    final unitSuffix = def.unit != null && def.unit!.isNotEmpty
        ? ' (${def.unit})'
        : '';

    return HoomiCard(
      onTap: onEdit,
      child: Row(
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(10),
            margin: const EdgeInsetsDirectional.only(end: HoomiSpacing.md),
            decoration: BoxDecoration(
              color: colors.accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            ),
            child: Icon(
              Icons.extension_outlined,
              color: colors.accent,
              size: 20,
            ),
          ),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  def.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.xs,
                  children: [
                    _FieldTypeBadge(
                      label:
                          '${localizedExtraFieldType(def.fieldType, l10n)}$unitSuffix',
                      colors: colors,
                    ),
                    if (def.choices.isNotEmpty)
                      _FieldTypeBadge(
                        label: l10n.printingExtraFieldsChoicesSuffix(
                          def.choices.length,
                        ),
                        colors: colors,
                      ),
                  ],
                ),
              ],
            ),
          ),

          // Actions menu
          PopupMenuButton<_RowAction>(
            icon: Icon(Icons.more_vert_rounded, color: colors.inkMuted),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
            ),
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
                    const SizedBox(width: HoomiSpacing.sm),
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
                      color: colors.danger,
                      size: 18,
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Text(
                      l10n.printingExtraFieldsDeleteAction,
                      style: TextStyle(color: colors.danger),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FieldTypeBadge extends StatelessWidget {
  const _FieldTypeBadge({required this.label, required this.colors});
  final String label;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        border: Border.all(color: colors.hairline),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.labelSmall?.copyWith(color: colors.inkMuted),
      ),
    );
  }
}

enum _RowAction { edit, delete }

// ─── Backup View ──────────────────────────────────────────────────────────────

class _BackupView extends ConsumerStatefulWidget {
  const _BackupView();

  @override
  ConsumerState<_BackupView> createState() => _BackupViewState();
}

class _BackupViewState extends ConsumerState<_BackupView> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingBackupControllerProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return ListView(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      children: [
        // ── Export ───────────────────────────────────────────────────────
        _SectionHeader(
          icon: Icons.file_download_outlined,
          label: l10n.printingBackupExportSection,
          colors: colors,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        _ExportCard(state: state),
        const SizedBox(height: HoomiSpacing.xs),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.xs),
          child: Text(
            l10n.printingSettingsBackupNote,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
          ),
        ),
        const SizedBox(height: HoomiSpacing.xl),

        // ── Import ───────────────────────────────────────────────────────
        _SectionHeader(
          icon: Icons.file_upload_outlined,
          label: l10n.printingBackupImportSection,
          colors: colors,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        _ImportCard(state: state),
        const SizedBox(height: HoomiSpacing.xl),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Status / progress
          if (state.isExporting)
            Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
              child: _ProgressRow(
                label: l10n.printingBackupExporting,
                colors: colors,
              ),
            ),
          if (state.exportStatus == PrintingBackupExportStatus.failure &&
              !state.isExporting)
            Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
              child: _StatusBanner(
                icon: Icons.error_outline_rounded,
                label: l10n.printingBackupExportFailed,
                color: colors.danger,
              ),
            ),
          // Action button
          FilledButton.icon(
            icon: state.isExporting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.download_rounded, size: 20),
            label: Text(l10n.printingBackupExportButton),
            onPressed: state.isExporting ? null : () => _onExport(context, ref),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.all(HoomiSpacing.md),
            ),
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
        final saved = await FilePicker.platform.saveFile(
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
        await Share.shareXFiles([
          XFile(tempFile.path),
        ], subject: l10n.printingBackupExportSuccess);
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
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Progress / failure
          if (state.isImporting)
            Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
              child: _ProgressRow(
                label: l10n.printingBackupImporting,
                colors: colors,
              ),
            ),
          if (state.importStatus == PrintingBackupImportStatus.failure &&
              !state.isImporting)
            Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
              child: _StatusBanner(
                icon: Icons.error_outline_rounded,
                label: _failureMessage(context, l10n),
                color: colors.danger,
              ),
            ),

          // Success result
          if (state.importStatus == PrintingBackupImportStatus.success &&
              state.lastImport != null)
            Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
              child: _ImportSuccessPanel(
                result: state.lastImport!,
                colors: colors,
                l10n: l10n,
              ),
            ),

          // Action button
          FilledButton.icon(
            icon: state.isImporting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.upload_rounded, size: 20),
            label: Text(l10n.printingBackupImportButton),
            onPressed: state.isImporting ? null : () => _onImport(context, ref),
            style: FilledButton.styleFrom(
              backgroundColor: colors.warning,
              // Readable on the amber fill in both themes.
              foregroundColor:
                  ThemeData.estimateBrightnessForColor(colors.warning) ==
                      Brightness.dark
                  ? Colors.white
                  : Colors.black,
              padding: const EdgeInsets.all(HoomiSpacing.md),
            ),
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
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (result == null ||
        result.files.isEmpty ||
        result.files.single.path == null) {
      return;
    }
    final file = File(result.files.single.path!);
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
              const SizedBox(height: HoomiSpacing.md),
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
  const _ImportSuccessPanel({
    required this.result,
    required this.colors,
    required this.l10n,
  });

  final BackupImportResult result;
  final HoomiColors colors;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colors.success.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.success.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.check_circle_rounded, color: colors.success, size: 18),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  l10n.printingBackupImportSuccess(result.imported),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.success,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          if (result.skipped > 0 || result.errors.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.sm),
            if (result.skipped > 0)
              Row(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: colors.inkMuted,
                    size: 14,
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  Flexible(
                    child: Text(
                      l10n.printingBackupImportSkipped(result.skipped),
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                    ),
                  ),
                ],
              ),
            if (result.errors.isNotEmpty)
              Row(
                children: [
                  Icon(
                    Icons.error_outline_rounded,
                    color: colors.danger,
                    size: 14,
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  Flexible(
                    child: Text(
                      l10n.printingBackupImportErrors(result.errors.length),
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: colors.danger),
                    ),
                  ),
                ],
              ),
          ],
        ],
      ),
    );
  }
}

class _ProgressRow extends StatelessWidget {
  const _ProgressRow({required this.label, required this.colors});
  final String label;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 18,
          height: 18,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: colors.accent,
          ),
        ),
        const SizedBox(width: HoomiSpacing.sm),
        Flexible(
          child: Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
          ),
        ),
      ],
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({
    required this.icon,
    required this.label,
    required this.color,
  });
  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
