import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/logging/logs.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_locations_controller.dart';
import '../data/printing_spool_detail_controller.dart';
import '../data/printing_spools_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_job_form_sheet.dart';
import 'widgets/printing_job_tile.dart';
import 'widgets/printing_label_sheet.dart';
import 'widgets/printing_weight_adjust_sheet.dart';
import 'widgets/printing_weight_gauge.dart';

/// Displays full details for a single filament spool including weight gauge
/// and print job list. Supports adjust weight, add/edit/delete jobs,
/// and delete spool.
class PrintingSpoolDetailScreen extends ConsumerWidget {
  const PrintingSpoolDetailScreen({super.key, required this.spoolId});

  final String spoolId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(printingSpoolDetailControllerProvider(spoolId));

    // ── State guards ─────────────────────────────────────────────────────────

    if (state.status == PrintingSpoolDetailStatus.loading &&
        state.spool == null) {
      return Scaffold(
        body: SafeArea(
          child: LoadingView(
            message: l10n.printingLoadingSpool,
            semanticsLabel: l10n.printingLoadingSpool,
          ),
        ),
      );
    }

    if (state.status == PrintingSpoolDetailStatus.notFound) {
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: ErrorView(
              message: l10n.printingSpoolNotFound,
              retryLabel: l10n.printingSpoolNotFoundAction,
              onRetry: () => Navigator.of(context).maybePop(),
            ),
          ),
        ),
      );
    }

    if (state.status == PrintingSpoolDetailStatus.failure &&
        state.spool == null) {
      return Scaffold(
        body: SafeArea(
          child: ErrorView(
            message: l10n.printingSpoolNotFound,
            retryLabel: l10n.printingSpoolNotFoundAction,
            onRetry: () => Navigator.of(context).maybePop(),
          ),
        ),
      );
    }

    final spool = state.spool!;
    final jobs = state.jobs;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          spool.filament?.name ?? l10n.printingSpoolDetailFallbackTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          // Weight history entry (Phase 91)
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: l10n.printingWeightHistoryTooltip,
            onPressed: () =>
                context.push(Routes.printingSpoolWeightHistory_(id: spoolId)),
          ),
          // Adjust weight icon
          IconButton(
            icon: const Icon(Icons.scale_outlined),
            tooltip: l10n.printingAdjustWeightTooltip,
            onPressed: () => _showWeightAdjustSheet(context, spool),
          ),
          // Popup delete menu
          PopupMenuButton<String>(
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'label',
                child: ListTile(
                  leading: const Icon(Icons.qr_code_2),
                  title: Text(l10n.printingSpoolLabelMenu),
                  dense: true,
                ),
              ),
              PopupMenuItem(
                key: const ValueKey('spoolArchiveMenu'),
                value: spool.archived ? 'unarchive' : 'archive',
                child: ListTile(
                  leading: Icon(
                    spool.archived
                        ? Icons.unarchive_outlined
                        : Icons.archive_outlined,
                  ),
                  title: Text(spool.archived ? 'Unarchive' : 'Archive'),
                  dense: true,
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: ListTile(
                  leading: Icon(Icons.delete_outline, color: colors.danger),
                  title: Text(
                    l10n.printingDeleteSpoolMenu,
                    style: TextStyle(color: colors.danger),
                  ),
                  dense: true,
                ),
              ),
            ],
            onSelected: (v) async {
              if (v == 'label') {
                showPrintingLabelSheet(context, ref, spoolId);
              } else if (v == 'delete') {
                _showDeleteConfirm(context, ref, l10n);
              } else if (v == 'archive' || v == 'unarchive') {
                await _onArchiveToggle(context, ref, l10n, v == 'archive');
              }
            },
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: ref
              .read(printingSpoolDetailControllerProvider(spoolId).notifier)
              .refresh,
          child: CustomScrollView(
            slivers: [
              // Spool header with color swatch, weight gauge, detail grid
              SliverToBoxAdapter(child: _SpoolHeaderSection(spool: spool)),

            // Print jobs section header with add button
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  HoomiSpacing.md,
                  HoomiSpacing.md,
                  HoomiSpacing.md,
                  0,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: SectionHeader(
                        label: l10n.printingPrintJobsSection,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add),
                      tooltip: l10n.printingAddJobTooltip,
                      onPressed: () => _showAddJobSheet(context),
                    ),
                  ],
                ),
              ),
            ),

            // Empty state
            if (jobs.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                    vertical: HoomiSpacing.sm,
                  ),
                  child: Text(
                    l10n.printingEmptyJobs,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                  ),
                ),
              ),

            // Jobs list
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => PrintingJobTile(
                  job: jobs[i],
                  onEdit: () => _showEditJobSheet(context, jobs[i]),
                  onDelete: () =>
                      _showDeleteJobConfirm(context, ref, l10n, jobs[i].id),
                ),
                childCount: jobs.length,
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: HoomiSpacing.xl2)),
          ],
        ),
      ),
      ),
    );
  }

  // ── Sheet helpers ──────────────────────────────────────────────────────────

  void _showWeightAdjustSheet(BuildContext context, SpoolOut spool) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => PrintingWeightAdjustSheet(
        spoolId: spoolId,
        currentWeight: spool.weightRemaining,
      ),
    );
  }

  void _showAddJobSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => PrintingJobFormSheet(spoolId: spoolId),
    );
  }

  void _showEditJobSheet(BuildContext context, PrintJobOut job) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => PrintingJobFormSheet(spoolId: spoolId, existingJob: job),
    );
  }

  void _showDeleteConfirm(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.printingDeleteSpoolMenu,
        description: l10n.printingDeleteSpoolConfirm,
        destructiveLabel: l10n.printingDeleteSpoolMenu,
        keepLabel: l10n.printingSpoolNotFoundAction,
        onConfirm: () async {
          await ref
              .read(printingSpoolsControllerProvider.notifier)
              .deleteSpool(spoolId);
          if (!context.mounted) return;
          context.pop();
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(content: Text(l10n.printingSpoolDeletedSnackbar)),
            );
        },
      ),
    );
  }

  Future<void> _onArchiveToggle(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    bool archive,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(archive ? 'Archive spool' : 'Unarchive spool'),
        content: Text(
          archive
              ? 'Archive this spool? It will be hidden from active lists.'
              : 'Unarchive this spool? It will reappear in active lists.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(archive ? 'Archive' : 'Unarchive'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    if (!context.mounted) return;
    try {
      await ref
          .read(printingSpoolDetailControllerProvider(spoolId).notifier)
          .updateSpool(SpoolUpdate(archived: archive));
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(archive ? 'Spool archived.' : 'Spool unarchived.'),
        ),
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.printingSpoolSaveErrorSnackbar)),
      );
    }
  }

  void _showDeleteJobConfirm(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String jobId,
  ) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.printingJobDeleteMenu,
        description: l10n.printingJobDeleteConfirm,
        destructiveLabel: l10n.printingJobDeleteMenu,
        keepLabel: l10n.printingSpoolNotFoundAction,
        onConfirm: () async {
          await ref
              .read(printingSpoolDetailControllerProvider(spoolId).notifier)
              .deleteJob(jobId);
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.printingJobDeletedSnackbar)),
          );
        },
      ),
    );
  }
}

// ─── Spool Header Section ─────────────────────────────────────────────────────

class _SpoolHeaderSection extends StatelessWidget {
  const _SpoolHeaderSection({required this.spool});

  final SpoolOut spool;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    // WR-01: Robust hex color parsing — handles no-# prefix, 6 and 8 char forms.
    Color swatchColor = colors.info;
    final colorsList = spool.filament?.colors ?? const <String>[];
    final colorHex = colorsList.isNotEmpty ? colorsList.first : null;
    if (colorHex != null && colorHex.isNotEmpty) {
      final h = colorHex.trim().startsWith('#')
          ? colorHex.trim().substring(1)
          : colorHex.trim();
      if (h.length == 6 || h.length == 8) {
        try {
          swatchColor = Color(int.parse(h.length == 6 ? 'FF$h' : h, radix: 16));
        } catch (e) {
          printLog('[PrintingSpoolDetailScreen] operation failed: $e');
        }
      }
    }

    final filamentName = spool.filament?.name ?? '—';
    final materialType = spool.filament?.material ?? '—';

    return Card(
      margin: const EdgeInsets.all(HoomiSpacing.md),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Color swatch + filament name row
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: swatchColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(filamentName, style: textTheme.titleLarge),
                      Text(
                        materialType,
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.inkSoft,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),

            // Weight gauge
            PrintingWeightGauge(
              remaining: spool.weightRemaining,
              initial: spool.weightTotal,
            ),
            const SizedBox(height: HoomiSpacing.md),

            // Detail grid
            _DetailGrid(spool: spool),
          ],
        ),
      ),
    );
  }
}

// ─── Detail Grid ──────────────────────────────────────────────────────────────

class _DetailGrid extends ConsumerWidget {
  const _DetailGrid({required this.spool});

  final SpoolOut spool;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final locations = ref.watch(printingLocationsControllerProvider).locations;
    final resolvedName = spool.locationId == null
        ? null
        : locations
              .where((loc) => loc.id == spool.locationId)
              .map((loc) => loc.name)
              .firstOrNull;

    final rows = <_DetailRow>[
      _DetailRow(
        label: l10n.printingSpoolWeight,
        value: '${spool.weightTotal.toStringAsFixed(0)}g',
      ),
      _DetailRow(
        label: l10n.printingSpoolWeightRemaining,
        value: '${spool.weightRemaining.toStringAsFixed(0)}g',
      ),
      _DetailRow(
        label: l10n.printingSpoolPrice,
        value: spool.price > 0 ? spool.price.toStringAsFixed(2) : '—',
      ),
      _DetailRow(
        label: l10n.printingSpoolLocation,
        value: resolvedName ?? spool.locationId ?? '—',
        locationId: spool.locationId,
      ),
      _DetailRow(
        label: l10n.printingSpoolPurchaseDate,
        value: spool.purchaseDate != null
            ? DateFormat('MMM d, y').format(spool.purchaseDate!)
            : '—',
      ),
      _DetailRow(
        label: l10n.printingSpoolOpenedAt,
        value: spool.openedAt != null
            ? DateFormat('MMM d, y').format(spool.openedAt!)
            : '—',
      ),
      _DetailRow(
        label: l10n.printingConsumptionFirstUsed,
        value: spool.firstUsedAt != null
            ? DateFormat.yMMMd().add_Hm().format(spool.firstUsedAt!)
            : l10n.printingConsumptionNotYetUsed,
      ),
      _DetailRow(
        label: l10n.printingConsumptionLastUsed,
        value: spool.lastUsedAt != null
            ? DateFormat.yMMMd().add_Hm().format(spool.lastUsedAt!)
            : l10n.printingConsumptionNotYetUsed,
      ),
    ];

    return Column(
      children: rows
          .map(
            (r) => _renderRow(context, textTheme, colors, r),
          )
          .toList(),
    );
  }

  Widget _renderRow(
    BuildContext context,
    TextTheme textTheme,
    HoomiColors colors,
    _DetailRow r,
  ) {
    Widget valueWidget;
    if (r.locationId != null) {
      valueWidget = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(r.value, style: textTheme.bodySmall),
          const SizedBox(width: 4),
          Icon(Icons.chevron_right, size: 16, color: colors.inkMuted),
        ],
      );
    } else {
      valueWidget = Text(r.value, style: textTheme.bodySmall);
    }

    final body = Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            r.label,
            style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
          ),
          valueWidget,
        ],
      ),
    );

    if (r.locationId == null) return body;
    return Semantics(
      button: true,
      label: 'Open location ${r.value}',
      child: InkWell(
        key: const Key('spoolDetailLocationCell'),
        onTap: () =>
            context.push(Routes.locationDetail_(id: r.locationId!)),
        child: body,
      ),
    );
  }
}

class _DetailRow {
  const _DetailRow({
    required this.label,
    required this.value,
    this.locationId,
  });
  final String label;
  final String value;
  final String? locationId;
}
