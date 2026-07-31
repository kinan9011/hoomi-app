import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../expenses/models/expenses_models.dart';
import '../data/expenses_templates_page_controller.dart';
import 'widgets/expenses_template_card.dart';
import 'widgets/expenses_template_form_sheet.dart';

class ExpensesTemplatesScreen extends ConsumerStatefulWidget {
  const ExpensesTemplatesScreen({super.key});

  @override
  ConsumerState<ExpensesTemplatesScreen> createState() =>
      _ExpensesTemplatesScreenState();
}

class _ExpensesTemplatesScreenState
    extends ConsumerState<ExpensesTemplatesScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: ref.read(templatesPageControllerProvider).query,
    );

    // Trigger initial load after first frame (D-05 convention).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final state = ref.read(templatesPageControllerProvider);
      if (state.templates.isEmpty && state.error == null && !state.loading) {
        ref.read(templatesPageControllerProvider.notifier).load();
      }
    });

    // Mutation-error snackbar listener (registered in initState so it only
    // fires once per state change, not on every rebuild).
    ref.listenManual<TemplatesPageState>(templatesPageControllerProvider, (
      prev,
      next,
    ) {
      if (next.mutationError != null &&
          prev?.mutationError != next.mutationError) {
        if (!mounted) return;
        final l10n = AppLocalizations.of(context)!;
        final message = next.mutationError is String
            ? next.mutationError as String
            : l10n.templatesCreateError;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _showCreateSheet(BuildContext context) async {
    // Defer to the shared form sheet so the create flow stays in lock-step
    // with the edit action. The full parity form arrives in Task 4.
    final l10n = AppLocalizations.of(context)!;
    final result = await TemplateFormSheet.show(context);
    if (!context.mounted) return;
    if (result == true) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.templatesCreatedSnackbar)));
    }
  }

  Future<void> _showImportDialog(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    final messenger = ScaffoldMessenger.of(context);
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.templatesImportAction),
        content: TextField(
          controller: controller,
          maxLines: 6,
          decoration: InputDecoration(
            hintText: '[{"name":"...","amount":"..."}]',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.templatesDeleteConfirmCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(controller.text),
            child: Text(l10n.templatesImportAction),
          ),
        ],
      ),
    );
    if (result == null || result.isEmpty) return;
    final summary = await ref
        .read(templatesPageControllerProvider.notifier)
        .importFromJson(result);
    if (!context.mounted) return;
    final msg = summary.error != null
        ? l10n.templatesImportFailed
        : l10n.templatesImportSuccess(summary.imported, summary.failed);
    messenger.showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _showExportSnackbar(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final json = ref
        .read(templatesPageControllerProvider.notifier)
        .exportToJson();
    await Clipboard.setData(ClipboardData(text: json));
    if (!context.mounted) return;
    final count = ref.read(templatesPageControllerProvider).templates.length;
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.templatesExportSnackbar(count))),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(templatesPageControllerProvider);
    final notifier = ref.read(templatesPageControllerProvider.notifier);

    // Keep the search field in sync with state.query so external callers
    // (clearFilters, programmatic setQuery) reflect in the TextField.
    ref.listen<TemplatesPageState>(templatesPageControllerProvider, (
      prev,
      next,
    ) {
      if (next.query != _searchController.text) {
        _searchController.text = next.query;
        _searchController.selection = TextSelection.collapsed(
          offset: next.query.length,
        );
      }
    });

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: notifier.refresh,
          child: CustomScrollView(
            slivers: [
              _buildAppBar(context, state, l10n, notifier),
              _buildStatsRow(context, state, l10n),
              _buildTabs(context, state, l10n, notifier),
              _buildToolbar(context, state, l10n, notifier),
              ..._buildBody(context, state, l10n, notifier),
            ],
          ),
        ),
      ),
    );
  }

  // ─── App bar ──────────────────────────────────────────────────────────────

  Widget _buildAppBar(
    BuildContext context,
    TemplatesPageState state,
    AppLocalizations l10n,
    TemplatesPageController notifier,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return SliverAppBar(
      pinned: true,
      backgroundColor: colors.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      title: Text(
        l10n.templatesModule,
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          color: colors.ink,
        ),
      ),
      actions: [
        IconButton(
          tooltip: l10n.templatesImportAction,
          icon: const Icon(Icons.file_upload_outlined),
          onPressed: () => _showImportDialog(context),
        ),
        IconButton(
          tooltip: l10n.templatesExportAction,
          icon: const Icon(Icons.file_download_outlined),
          onPressed: () => _showExportSnackbar(context),
        ),
        IconButton(
          tooltip: l10n.templatesCreateAction,
          icon: const Icon(Icons.add),
          onPressed: () => _showCreateSheet(context),
        ),
        const SizedBox(width: HoomiSpacing.xs),
      ],
    );
  }

  // ─── Stats row ────────────────────────────────────────────────────────────

  Widget _buildStatsRow(
    BuildContext context,
    TemplatesPageState state,
    AppLocalizations l10n,
  ) {
    final stats = state.stats(state.templates);
    final cards = <_StatCardData>[
      _StatCardData(
        label: l10n.templatesStatTotal,
        value: stats.total,
        icon: Icons.layers_outlined,
      ),
      _StatCardData(
        label: l10n.templatesStatNormal,
        value: stats.normalCount,
        icon: Icons.copy_all_outlined,
      ),
      _StatCardData(
        label: l10n.templatesStatScheduled,
        value: stats.scheduledCount,
        icon: Icons.schedule_outlined,
      ),
      _StatCardData(
        label: l10n.templatesStatPaused,
        value: stats.pausedCount,
        icon: Icons.pause_circle_outline,
      ),
    ];

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          HoomiSpacing.md,
          HoomiSpacing.md,
          0,
        ),
        child: Builder(
          builder: (context) {
            final bp = context.breakpoint;
            final crossAxisCount = switch (bp) {
              LayoutBreakpoint.compact => 2,
              LayoutBreakpoint.medium => 4,
              LayoutBreakpoint.expanded => 4,
            };
            return GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: HoomiSpacing.sm,
              crossAxisSpacing: HoomiSpacing.sm,
              childAspectRatio: 2.2,
              children: cards
                  .map((c) => _StatCard(data: c))
                  .toList(growable: false),
            );
          },
        ),
      ),
    );
  }

  // ─── Tabs ─────────────────────────────────────────────────────────────────

  Widget _buildTabs(
    BuildContext context,
    TemplatesPageState state,
    AppLocalizations l10n,
    TemplatesPageController notifier,
  ) {
    final stats = state.stats(state.templates);
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          HoomiSpacing.md,
          HoomiSpacing.md,
          0,
        ),
        child: SegmentedButton<TemplatesPageTab>(
          segments: [
            ButtonSegment(
              value: TemplatesPageTab.normal,
              label: Text('${l10n.templatesTabNormal} · ${stats.normalCount}'),
              icon: const Icon(Icons.copy_all_outlined),
            ),
            ButtonSegment(
              value: TemplatesPageTab.scheduled,
              label: Text(
                '${l10n.templatesTabScheduled} · ${stats.scheduledCount}',
              ),
              icon: const Icon(Icons.schedule_outlined),
            ),
          ],
          selected: <TemplatesPageTab>{state.tab},
          onSelectionChanged: (s) => notifier.setTab(s.first),
        ),
      ),
    );
  }

  // ─── Toolbar (search / filter / sort) ─────────────────────────────────────

  Widget _buildToolbar(
    BuildContext context,
    TemplatesPageState state,
    AppLocalizations l10n,
    TemplatesPageController notifier,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final hasFilters =
        state.query.isNotEmpty ||
        state.filter != TemplatesFilter.none ||
        state.sort != TemplatesSort.name ||
        state.sortDir != TemplatesSortDir.asc;

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          HoomiSpacing.md,
          HoomiSpacing.md,
          0,
        ),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              onChanged: notifier.setQuery,
              decoration: InputDecoration(
                hintText: l10n.templatesSearchHint,
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: colors.surfaceAlt,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.md,
                  vertical: HoomiSpacing.sm,
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: _ToolbarButton(
                    icon: Icons.tune_outlined,
                    label: l10n.templatesFilterLabel,
                    active: state.filter != TemplatesFilter.none,
                    onTap: () =>
                        _showFilterSheet(context, state, l10n, notifier),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: _ToolbarButton(
                    icon: Icons.swap_vert,
                    label: l10n.templatesSortLabel,
                    active:
                        state.sort != TemplatesSort.name ||
                        state.sortDir != TemplatesSortDir.asc,
                    onTap: () => _showSortSheet(context, state, l10n, notifier),
                  ),
                ),
                if (hasFilters) ...[
                  const SizedBox(width: HoomiSpacing.sm),
                  TextButton.icon(
                    onPressed: notifier.clearFilters,
                    icon: const Icon(Icons.clear),
                    label: Text(l10n.templatesClearFilters),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showFilterSheet(
    BuildContext context,
    TemplatesPageState state,
    AppLocalizations l10n,
    TemplatesPageController notifier,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    var selectedFilter = state.filter;
    var selectedAccountId = state.primaryAccountId;
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            final requiresAccount =
                selectedFilter == TemplatesFilter.transferOut ||
                selectedFilter == TemplatesFilter.transferIn;
            return SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
                child: RadioGroup<TemplatesFilter>(
                  groupValue: selectedFilter,
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() => selectedFilter = value);
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.templatesFilterLabel,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: colors.ink,
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.sm),
                      RadioListTile<TemplatesFilter>(
                        value: TemplatesFilter.none,
                        title: Text(l10n.templatesFilterAll),
                      ),
                      RadioListTile<TemplatesFilter>(
                        value: TemplatesFilter.modifyBalance,
                        title: Text(l10n.templatesFilterModifyBalance),
                      ),
                      RadioListTile<TemplatesFilter>(
                        value: TemplatesFilter.income,
                        title: Text(l10n.templatesFilterIncome),
                      ),
                      RadioListTile<TemplatesFilter>(
                        value: TemplatesFilter.expense,
                        title: Text(l10n.templatesFilterExpense),
                      ),
                      RadioListTile<TemplatesFilter>(
                        value: TemplatesFilter.transferOut,
                        title: Text(l10n.templatesFilterTransferOut),
                      ),
                      RadioListTile<TemplatesFilter>(
                        value: TemplatesFilter.transferIn,
                        title: Text(l10n.templatesFilterTransferIn),
                      ),
                      if (requiresAccount)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: HoomiSpacing.md,
                          ),
                          child: DropdownButtonFormField<String>(
                            initialValue: selectedAccountId,
                            decoration: InputDecoration(
                              labelText: l10n.templatesFieldAccount,
                              border: const OutlineInputBorder(),
                            ),
                            items: state.accounts
                                .map(
                                  (account) => DropdownMenuItem<String>(
                                    value: account.id,
                                    child: Text(account.name),
                                  ),
                                )
                                .toList(growable: false),
                            onChanged: (value) =>
                                setState(() => selectedAccountId = value),
                          ),
                        ),
                      const SizedBox(height: HoomiSpacing.sm),
                      FilledButton(
                        onPressed: requiresAccount && selectedAccountId == null
                            ? null
                            : () {
                                notifier.setFilter(
                                  selectedFilter,
                                  primaryAccountId: selectedAccountId,
                                );
                                Navigator.of(ctx).pop();
                              },
                        child: Text(l10n.apply),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _showSortSheet(
    BuildContext context,
    TemplatesPageState state,
    AppLocalizations l10n,
    TemplatesPageController notifier,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.templatesSortLabel,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: colors.ink,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                RadioGroup<TemplatesSort>(
                  groupValue: state.sort,
                  onChanged: (value) {
                    if (value == null) return;
                    notifier.setSort(value);
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      RadioListTile<TemplatesSort>(
                        value: TemplatesSort.name,
                        title: Text(l10n.templatesSortName),
                      ),
                      RadioListTile<TemplatesSort>(
                        value: TemplatesSort.amount,
                        title: Text(l10n.templatesSortAmount),
                      ),
                      RadioListTile<TemplatesSort>(
                        value: TemplatesSort.transactionType,
                        title: Text(l10n.templatesSortTransactionType),
                      ),
                      RadioListTile<TemplatesSort>(
                        value: TemplatesSort.nextRun,
                        title: Text(l10n.templatesSortNextRun),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                RadioGroup<TemplatesSortDir>(
                  groupValue: state.sortDir,
                  onChanged: (value) {
                    if (value == null) return;
                    notifier.setSort(state.sort, dir: value);
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      RadioListTile<TemplatesSortDir>(
                        value: TemplatesSortDir.asc,
                        title: Text(l10n.templatesSortAsc),
                      ),
                      RadioListTile<TemplatesSortDir>(
                        value: TemplatesSortDir.desc,
                        title: Text(l10n.templatesSortDesc),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: Text(l10n.templatesDeleteConfirmCancel),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ─── Body slivers ─────────────────────────────────────────────────────────

  List<Widget> _buildBody(
    BuildContext context,
    TemplatesPageState state,
    AppLocalizations l10n,
    TemplatesPageController notifier,
  ) {
    // Initial load: LoadingView only when there is no cached data yet.
    if (state.loading && state.templates.isEmpty) {
      return const [
        SliverFillRemaining(hasScrollBody: false, child: LoadingView()),
      ];
    }

    // Error state (no cached data).
    if (state.error != null && state.templates.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: SingleChildScrollView(
            child: ErrorView(
              message: l10n.templatesLoadError,
              onRetry: notifier.load,
            ),
          ),
        ),
      ];
    }

    // Empty state — no templates at all.
    if (state.templates.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: SingleChildScrollView(
            child: EmptyStateView(
              icon: Icons.copy_all_outlined,
              title: l10n.templatesEmptyTitle,
              subtitle: l10n.templatesEmptyBody,
              action: FilledButton.icon(
                icon: const Icon(Icons.add),
                onPressed: () => _showCreateSheet(context),
                label: Text(l10n.templatesCreateAction),
              ),
            ),
          ),
        ),
      ];
    }

    // Apply page-state filtering.
    final inTab = state.templatesByTab(state.templates, state.tab);
    final visible = state.filtered(
      inTab,
      query: state.query,
      filter: state.filter,
      sort: state.sort,
      sortDir: state.sortDir,
      accounts: state.accounts,
      categories: state.categories,
    );

    if (visible.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: SingleChildScrollView(
            child: EmptyStateView(
              icon: Icons.search_off,
              title: l10n.templatesNoMatchTitle,
              subtitle: l10n.templatesNoMatchBody,
              action: FilledButton.icon(
                icon: const Icon(Icons.clear),
                onPressed: notifier.clearFilters,
                label: Text(l10n.templatesClearFilters),
              ),
            ),
          ),
        ),
      ];
    }

    return [
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          HoomiSpacing.md,
          HoomiSpacing.md,
          HoomiSpacing.lg,
        ),
        sliver: _TemplatesGrid(templates: visible),
      ),
    ];
  }
}

class _StatCardData {
  const _StatCardData({
    required this.label,
    required this.value,
    required this.icon,
  });
  final String label;
  final int value;
  final IconData icon;
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.data});
  final _StatCardData data;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.hairlineSoft),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: colors.accentSoft,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            ),
            child: Icon(data.icon, size: 18, color: colors.accent),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${data.value}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: colors.ink,
                  ),
                ),
                Text(
                  data.label,
                  style: TextStyle(fontSize: 12, color: colors.inkMuted),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ToolbarButton extends StatelessWidget {
  const _ToolbarButton({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Material(
      color: active ? colors.accentSoft : colors.surfaceAlt,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.sm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: active ? colors.accent : colors.ink),
              const SizedBox(width: HoomiSpacing.xs),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: active ? colors.accent : colors.ink,
                    fontWeight: FontWeight.w600,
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

class _TemplatesGrid extends StatelessWidget {
  const _TemplatesGrid({required this.templates});
  final List<TemplateOut> templates;

  @override
  Widget build(BuildContext context) {
    final bp = context.breakpoint;
    final crossAxisCount = switch (bp) {
      LayoutBreakpoint.compact => 1,
      LayoutBreakpoint.medium => 2,
      LayoutBreakpoint.expanded => 3,
    };
    return SliverGrid(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: HoomiSpacing.sm,
        mainAxisSpacing: HoomiSpacing.sm,
        childAspectRatio: 1.15,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) => TemplateCard(template: templates[index]),
        childCount: templates.length,
      ),
    );
  }
}
