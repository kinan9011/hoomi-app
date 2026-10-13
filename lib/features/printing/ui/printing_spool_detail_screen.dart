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
        appBar: AppBar(),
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
        appBar: AppBar(),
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
        appBar: AppBar(),
        body: SafeArea(
          child: ErrorView(
            message: l10n.printingSpoolLoadError,
            retryLabel: l10n.retry,
            onRetry: ref
                .read(printingSpoolDetailControllerProvider(spoolId).notifier)
                .refresh,
          ),
        ),
      );
    }

    final spool = state.spool!;
    final jobs = state.jobs;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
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
            icon: const Icon(Icons.more_vert),
            tooltip: MaterialLocalizations.of(context).showMenuTooltip,
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'edit',
                child: ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  title: Text(l10n.printingSpoolEditMenu),
                  dense: true,
                ),
              ),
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
                  title: Text(
                    spool.archived
                        ? l10n.printingBulkActionUnarchive
                        : l10n.printingBulkActionArchive,
                  ),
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
              if (v == 'edit') {
                context.push(Routes.printingSpoolEdit_(id: spoolId));
              } else if (v == 'label') {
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
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                    vertical: HoomiSpacing.md,
                  ),
                  child: _SpoolHeaderSection(spool: spool),
                ),
              ),

              // Print jobs section header with add button
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    HoomiSpacing.md,
                    HoomiSpacing.md,
                    HoomiSpacing.md,
                    HoomiSpacing.sm,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: SectionHeader(
                          label: l10n.printingPrintJobsSection,
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      FilledButton.icon(
                        icon: const Icon(Icons.add, size: 20),
                        label: Text(
                          l10n.printingAddJob,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        style: FilledButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              HoomiSpacing.radiusMd,
                            ),
                          ),
                        ),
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
                      vertical: HoomiSpacing.xl,
                    ),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.print_disabled,
                            size: 48,
                            color: colors.inkMuted.withValues(alpha: 0.5),
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                          Text(
                            l10n.printingEmptyJobs,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: colors.inkMuted),
                          ),
                        ],
                      ),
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

              const SliverToBoxAdapter(
                child: SizedBox(height: HoomiSpacing.xl2),
              ),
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
        keepLabel: l10n.cancel,
        onConfirm: () async {
          final messenger = ScaffoldMessenger.of(context);
          try {
            await ref
                .read(printingSpoolsControllerProvider.notifier)
                .deleteSpool(spoolId);
          } catch (_) {
            messenger
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(content: Text(l10n.printingSpoolDeleteError)),
              );
            return;
          }
          if (!context.mounted) return;
          context.pop();
          messenger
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
        title: Text(
          archive
              ? l10n.printingSpoolArchiveConfirmTitle
              : l10n.printingSpoolUnarchiveConfirmTitle,
        ),
        content: Text(
          archive
              ? l10n.printingSpoolArchiveConfirmBody
              : l10n.printingSpoolUnarchiveConfirmBody,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(
              archive
                  ? l10n.printingBulkActionArchive
                  : l10n.printingBulkActionUnarchive,
            ),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    if (!context.mounted) return;
    final provider = printingSpoolDetailControllerProvider(spoolId);
    // updateSpool rethrows after setting mutationStatus; the status below
    // decides the feedback.
    try {
      await ref
          .read(provider.notifier)
          .updateSpool(SpoolUpdate(archived: archive));
    } catch (_) {}
    if (!context.mounted) return;
    final failed =
        ref.read(provider).mutationStatus == PrintingMutationStatus.failure;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          failed
              ? l10n.printingSpoolSaveErrorSnackbar
              : archive
              ? l10n.printingSpoolArchivedSnackbar
              : l10n.printingSpoolUnarchivedSnackbar,
        ),
      ),
    );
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
        keepLabel: l10n.cancel,
        onConfirm: () async {
          final provider = printingSpoolDetailControllerProvider(spoolId);
          // deleteJob reports failure via mutationStatus, it never throws.
          await ref.read(provider.notifier).deleteJob(jobId);
          if (!context.mounted) return;
          final failed =
              ref.read(provider).mutationStatus ==
              PrintingMutationStatus.failure;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                failed
                    ? l10n.printingJobDeleteError
                    : l10n.printingJobDeletedSnackbar,
              ),
            ),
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

    // WR-01: Robust hex color parsing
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
          printLog('[PrintingSpoolDetailScreen] color parse failed: $e');
        }
      }
    }

    final filamentName = spool.filament?.name ?? '—';
    final materialType = spool.filament?.material ?? '—';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top visual card
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
            border: Border.all(color: colors.outline.withValues(alpha: 0.1)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              // Gradient header line based on filament color
              Container(
                height: 8,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [swatchColor.withValues(alpha: 0.7), swatchColor],
                    begin: AlignmentDirectional.centerStart,
                    end: AlignmentDirectional.centerEnd,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.lg),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: swatchColor,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Theme.of(context).scaffoldBackgroundColor,
                              width: 3,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: swatchColor.withValues(alpha: 0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.lg),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                filamentName,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: colors.surfaceAlt,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  materialType,
                                  style: textTheme.labelMedium?.copyWith(
                                    color: colors.inkSoft,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: HoomiSpacing.xl),
                    PrintingWeightGauge(
                      remaining: spool.weightRemaining,
                      initial: spool.weightTotal,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.xl),

        // Detail list
        _DetailGrid(spool: spool),
      ],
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
    final locale = Localizations.localeOf(context).toString();
    final date = DateFormat.yMMMd(locale);
    final dateTime = DateFormat.yMMMd(locale).add_Hm();
    final locations = ref.watch(printingLocationsControllerProvider).locations;
    final resolvedName = spool.locationId == null
        ? null
        : locations
              .where((loc) => loc.id == spool.locationId)
              .map((loc) => loc.name)
              .firstOrNull;

    final rows = <_DetailRow>[
      _DetailRow(
        icon: Icons.scale,
        label: l10n.printingSpoolWeight,
        value: '${spool.weightTotal.toStringAsFixed(0)}g',
      ),
      _DetailRow(
        icon: Icons.payments_outlined,
        label: l10n.printingSpoolPrice,
        value: spool.price > 0
            ? NumberFormat.decimalPatternDigits(
                locale: locale,
                decimalDigits: 2,
              ).format(spool.price)
            : '—',
      ),
      _DetailRow(
        icon: Icons.place_outlined,
        label: l10n.printingSpoolLocation,
        value: resolvedName ?? spool.locationId ?? '—',
        locationId: spool.locationId,
      ),
      _DetailRow(
        icon: Icons.shopping_bag_outlined,
        label: l10n.printingSpoolPurchaseDate,
        value: spool.purchaseDate != null
            ? date.format(spool.purchaseDate!)
            : '—',
      ),
      _DetailRow(
        icon: Icons.inventory_2_outlined,
        label: l10n.printingSpoolOpenedAt,
        value: spool.openedAt != null ? date.format(spool.openedAt!) : '—',
      ),
      _DetailRow(
        icon: Icons.play_arrow_outlined,
        label: l10n.printingConsumptionFirstUsed,
        value: spool.firstUsedAt != null
            ? dateTime.format(spool.firstUsedAt!)
            : l10n.printingConsumptionNotYetUsed,
      ),
      _DetailRow(
        icon: Icons.update,
        label: l10n.printingConsumptionLastUsed,
        value: spool.lastUsedAt != null
            ? dateTime.format(spool.lastUsedAt!)
            : l10n.printingConsumptionNotYetUsed,
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        border: Border.all(color: colors.outline.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            _renderRow(context, textTheme, colors, rows[i]),
            if (i < rows.length - 1)
              Divider(
                height: 1,
                indent: 48,
                endIndent: 16,
                color: colors.outline.withValues(alpha: 0.1),
              ),
          ],
        ],
      ),
    );
  }

  Widget _renderRow(
    BuildContext context,
    TextTheme textTheme,
    HoomiColors colors,
    _DetailRow r,
  ) {
    final valueText = Text(
      r.value,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.end,
      style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
    );

    final body = Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.md,
      ),
      child: Row(
        children: [
          Icon(r.icon, size: 20, color: colors.inkMuted),
          const SizedBox(width: HoomiSpacing.md),
          // Label and value share the row so neither collapses into a
          // one-letter-per-line column on narrow screens or long values.
          Expanded(
            child: Text(
              r.label,
              style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Flexible(child: valueText),
          if (r.locationId != null) ...[
            const SizedBox(width: 4),
            Icon(Icons.chevron_right, size: 18, color: colors.inkMuted),
          ],
        ],
      ),
    );

    if (r.locationId == null) return body;
    return Semantics(
      button: true,
      label: AppLocalizations.of(
        context,
      )!.printingSpoolOpenLocationSemantics(r.value),
      child: InkWell(
        key: const Key('spoolDetailLocationCell'),
        onTap: () => context.push(Routes.locationDetail_(id: r.locationId!)),
        child: body,
      ),
    );
  }
}

class _DetailRow {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.locationId,
  });
  final IconData icon;
  final String label;
  final String value;
  final String? locationId;
}
