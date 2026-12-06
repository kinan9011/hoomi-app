import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../../expenses/models/expenses_models.dart';
import '../data/expenses_templates_page_controller.dart';
import 'widgets/expenses_template_card.dart';
import 'widgets/expenses_template_form_sheet.dart';
import 'widgets/expenses_template_tools_dialogs.dart';

/// Templates (List pattern): title, stat cards, Normal / Scheduled segments,
/// search + filter / sort chips, then the template cards.
class ExpensesTemplatesScreen extends ConsumerStatefulWidget {
  const ExpensesTemplatesScreen({super.key, this.embedded = false});

  /// Hosted inside another screen's tabs (expenses settings): keep the
  /// action buttons but drop the title/back so there is no second app bar.
  final bool embedded;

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
        final message = userErrorMessage(
          next.mutationError!,
          l10n.commonActionFailed,
        );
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
    // Creating from the Scheduled tab starts a recurring template.
    final result = await TemplateFormSheet.show(
      context,
      isScheduled:
          ref.read(templatesPageControllerProvider).tab ==
          TemplatesPageTab.scheduled,
    );
    if (!context.mounted) return;
    if (result == true) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.templatesCreatedSnackbar)));
    }
  }

  // File-based JSON import / export (share sheet) — works on phones, where
  // pasting a JSON blob into a text field or reading it off the clipboard
  // is impractical.
  Future<void> _showImportDialog(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final summary = await TemplateImportDialog.show(context);
    if (summary == null) return;
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          l10n.templatesImportSuccess(summary.imported, summary.failed),
        ),
      ),
    );
  }

  Future<void> _showExportDialog(BuildContext context) =>
      TemplateExportDialog.show(context);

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

    final actions = _actions(context, state, l10n);
    final width = MediaQuery.sizeOf(context).width;
    // Same gutters as [GlassScreen].
    final side = width >= 900
        ? math.max(32.0, (width - GlassScreen.maxContentWidth) / 2)
        : 16.0;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BackdropGroup(
        child: Column(
          children: [
            if (!widget.embedded) shellTopBar(context, actions: actions),
            Expanded(
              child: RefreshIndicator(
                onRefresh: notifier.refresh,
                child: CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.symmetric(horizontal: side),
                      sliver: SliverList.list(
                        children: [
                          if (widget.embedded)
                            // Embedded in the settings tabs: no second bar,
                            // the tools sit at the top end instead.
                            Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  for (final (i, a) in actions.indexed) ...[
                                    if (i > 0) const SizedBox(width: 8),
                                    a,
                                  ],
                                ],
                              ),
                            )
                          else
                            BigTitle(
                              title: l10n.templatesModule,
                              module: HoomiModule.expenses,
                            ),
                          _buildStatsRow(context, state, l10n),
                          _buildTabs(context, state, l10n, notifier),
                          _buildToolbar(context, state, l10n, notifier),
                        ],
                      ),
                    ),
                    ..._buildBody(context, state, l10n, notifier, side),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Actions (top bar, or the top row when embedded) ─────────────────────

  List<Widget> _actions(
    BuildContext context,
    TemplatesPageState state,
    AppLocalizations l10n,
  ) {
    return [
      HIconButton(
        label: l10n.templatesImportAction,
        icon: Icons.file_upload_outlined,
        onPressed: () => _showImportDialog(context),
      ),
      HIconButton(
        label: l10n.templatesExportAction,
        icon: Icons.file_download_outlined,
        onPressed: state.templates.isEmpty
            ? null
            : () => _showExportDialog(context),
      ),
      HIconButton(
        label: l10n.templatesCreateAction,
        icon: Icons.add_rounded,
        accent: true,
        onPressed: () => _showCreateSheet(context),
      ),
    ];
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

    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Builder(
        builder: (context) {
          final columns = context.breakpoint == LayoutBreakpoint.compact
              ? 2
              : 4;
          // Rows of equal-width cards that grow with the text (2x text).
          return Column(
            children: [
              for (var i = 0; i < cards.length; i += columns) ...[
                if (i > 0) const SizedBox(height: 10),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var j = i; j < i + columns; j++) ...[
                        if (j > i) const SizedBox(width: 10),
                        Expanded(
                          child: j < cards.length
                              ? _StatCard(data: cards[j])
                              : const SizedBox.shrink(),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          );
        },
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
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: HSeg<TemplatesPageTab>(
        options: [
          HSegOption(
            value: TemplatesPageTab.normal,
            label: '${l10n.templatesTabNormal} · ${stats.normalCount}',
            icon: Icons.copy_all_outlined,
          ),
          HSegOption(
            value: TemplatesPageTab.scheduled,
            label: '${l10n.templatesTabScheduled} · ${stats.scheduledCount}',
            icon: Icons.schedule_outlined,
          ),
        ],
        value: state.tab,
        onChanged: notifier.setTab,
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
    final hasFilters =
        state.query.isNotEmpty ||
        state.filter != TemplatesFilter.none ||
        state.sort != TemplatesSort.name ||
        state.sortDir != TemplatesSortDir.asc;

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HField(
            controller: _searchController,
            onChanged: notifier.setQuery,
            hint: l10n.templatesSearchHint,
            icon: Icons.search_rounded,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              HChip(
                icon: Icons.tune_rounded,
                label: l10n.templatesFilterLabel,
                selected: state.filter != TemplatesFilter.none,
                onTap: () => _showFilterSheet(context, state, l10n, notifier),
              ),
              HChip(
                icon: Icons.swap_vert_rounded,
                label: l10n.templatesSortLabel,
                selected:
                    state.sort != TemplatesSort.name ||
                    state.sortDir != TemplatesSortDir.asc,
                onTap: () => _showSortSheet(context, state, l10n, notifier),
              ),
              if (hasFilters)
                HButton.ghost(
                  small: true,
                  onPressed: notifier.clearFilters,
                  icon: Icons.clear_rounded,
                  label: l10n.templatesClearFilters,
                ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _showFilterSheet(
    BuildContext context,
    TemplatesPageState state,
    AppLocalizations l10n,
    TemplatesPageController notifier,
  ) {
    var selectedFilter = state.filter;
    var selectedAccountId = state.primaryAccountId;
    final options = <(TemplatesFilter, String)>[
      (TemplatesFilter.none, l10n.templatesFilterAll),
      (TemplatesFilter.modifyBalance, l10n.templatesFilterModifyBalance),
      (TemplatesFilter.income, l10n.templatesFilterIncome),
      (TemplatesFilter.expense, l10n.templatesFilterExpense),
      (TemplatesFilter.transferOut, l10n.templatesFilterTransferOut),
      (TemplatesFilter.transferIn, l10n.templatesFilterTransferIn),
    ];
    return showGlassSheet<void>(
      context,
      title: l10n.templatesFilterLabel,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            final requiresAccount =
                selectedFilter == TemplatesFilter.transferOut ||
                selectedFilter == TemplatesFilter.transferIn;
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final (filter, label) in options)
                      HChip(
                        label: label,
                        selected: selectedFilter == filter,
                        onTap: () => setState(() => selectedFilter = filter),
                      ),
                  ],
                ),
                if (requiresAccount) ...[
                  const SizedBox(height: HoomiSpacing.md),
                  DropdownButtonFormField<String>(
                    initialValue: selectedAccountId,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: l10n.templatesFieldAccount,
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
                ],
                const SizedBox(height: HoomiSpacing.lg),
                HButton(
                  full: true,
                  onPressed: requiresAccount && selectedAccountId == null
                      ? null
                      : () {
                          notifier.setFilter(
                            selectedFilter,
                            primaryAccountId: selectedAccountId,
                          );
                          Navigator.of(ctx).pop();
                        },
                  label: l10n.apply,
                ),
              ],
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
    final sorts = <(TemplatesSort, String)>[
      (TemplatesSort.name, l10n.templatesSortName),
      (TemplatesSort.amount, l10n.templatesSortAmount),
      (TemplatesSort.transactionType, l10n.templatesSortTransactionType),
      (TemplatesSort.nextRun, l10n.templatesSortNextRun),
    ];
    final dirs = <(TemplatesSortDir, String)>[
      (TemplatesSortDir.asc, l10n.templatesSortAsc),
      (TemplatesSortDir.desc, l10n.templatesSortDesc),
    ];
    return showGlassSheet<void>(
      context,
      title: l10n.templatesSortLabel,
      // Sorting applies at once, so the chips follow the live state.
      builder: (ctx) => Consumer(
        builder: (context, ref, _) {
          final live = ref.watch(templatesPageControllerProvider);
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (sort, label) in sorts)
                    HChip(
                      label: label,
                      selected: live.sort == sort,
                      onTap: () => notifier.setSort(sort),
                    ),
                ],
              ),
              Divider(height: 32, color: context.glass.hair),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (dir, label) in dirs)
                    HChip(
                      label: label,
                      icon: dir == TemplatesSortDir.asc
                          ? Icons.arrow_upward_rounded
                          : Icons.arrow_downward_rounded,
                      selected: live.sortDir == dir,
                      onTap: () => notifier.setSort(live.sort, dir: dir),
                    ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.lg),
              HButton.glass(
                full: true,
                onPressed: () => Navigator.of(ctx).pop(),
                label: l10n.commonClose,
              ),
            ],
          );
        },
      ),
    );
  }

  // ─── Body slivers ─────────────────────────────────────────────────────────

  List<Widget> _buildBody(
    BuildContext context,
    TemplatesPageState state,
    AppLocalizations l10n,
    TemplatesPageController notifier,
    double side,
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
              subtitle: l10n.expensesTemplatesEmptyBody,
              action: HButton(
                icon: Icons.add_rounded,
                onPressed: () => _showCreateSheet(context),
                label: l10n.templatesCreateAction,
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
              action: HButton(
                icon: Icons.clear_rounded,
                onPressed: notifier.clearFilters,
                label: l10n.templatesClearFilters,
              ),
            ),
          ),
        ),
      ];
    }

    return [
      SliverPadding(
        padding: EdgeInsets.fromLTRB(side, 16, side, 40),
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
    final g = context.glass;
    return GlassCard(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: g.accentSoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(data.icon, size: 20, color: g.accentText),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${data.value}',
                  style: hText(context, 20, weight: FontWeight.w800),
                ),
                Text(
                  data.label,
                  style: hText(context, 12.5, color: g.inkSoft),
                  maxLines: 2,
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
    if (crossAxisCount == 1) {
      // Phones: a list lets each card take its natural height (long names,
      // tags, large text scale) instead of overflowing a fixed-ratio tile.
      return SliverList.separated(
        itemCount: templates.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) =>
            TemplateCard(template: templates[index]),
      );
    }
    // Rows of equal-width cards, each row as tall as its tallest card
    // (scheduled cards with pills, comment and tags are much taller).
    final rows = (templates.length / crossAxisCount).ceil();
    return SliverList.separated(
      itemCount: rows,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, row) {
        final start = row * crossAxisCount;
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = start; i < start + crossAxisCount; i++) ...[
                if (i > start) const SizedBox(width: 12),
                Expanded(
                  child: i < templates.length
                      ? TemplateCard(template: templates[i])
                      : const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
