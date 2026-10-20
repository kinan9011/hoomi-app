import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/pantry/pantry_enums.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../../shopping/ui/widgets/add_to_shopping_list_sheet.dart';
import '../data/printing_locations_controller.dart';
import '../data/printing_printers_controller.dart';
import '../data/printing_repository.dart';
import '../data/printing_spool_detail_controller.dart';
import '../data/printing_spools_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_job_form_sheet.dart';
import 'widgets/printing_job_tile.dart';
import 'widgets/printing_label_sheet.dart';
import 'widgets/printing_number_input.dart';
import 'widgets/printing_spool_card.dart';
import 'widgets/printing_weight_adjust_sheet.dart';

/// Empty spool weight used to tare a scale reading: the spool's own, else
/// the material's, else its manufacturer's. Null when none is known.
double? printingSpoolTare(SpoolOut spool) =>
    spool.emptySpoolWeight ??
    spool.filament?.spoolWeight ??
    spool.filament?.manufacturer?.emptySpoolWeight;

/// Spool detail (`SpoolDetail`, `hoomi-details2.jsx:10-49`): remaining ring,
/// low banner, actions, "Weigh the spool", print settings, used-for (print
/// jobs + weight history) and the spool's details.
class PrintingSpoolDetailScreen extends ConsumerWidget {
  const PrintingSpoolDetailScreen({super.key, required this.spoolId});

  final String spoolId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingSpoolDetailControllerProvider(spoolId));
    final notifier = ref.read(
      printingSpoolDetailControllerProvider(spoolId).notifier,
    );

    // ── State guards (each keeps a bar with Back) ──────────────────────────

    Widget plain(Widget child) => Scaffold(
      backgroundColor: Colors.transparent,
      appBar: shellTopBar(context, actions: const []),
      body: SafeArea(child: child),
    );

    if (state.status == PrintingSpoolDetailStatus.loading &&
        state.spool == null) {
      return plain(
        LoadingView(
          message: l10n.printingLoadingSpool,
          semanticsLabel: l10n.printingLoadingSpool,
        ),
      );
    }

    if (state.status == PrintingSpoolDetailStatus.notFound) {
      return plain(
        Center(
          child: ErrorView(
            message: l10n.printingSpoolNotFound,
            retryLabel: l10n.printingSpoolNotFoundAction,
            onRetry: () => Navigator.of(context).maybePop(),
          ),
        ),
      );
    }

    if (state.status == PrintingSpoolDetailStatus.failure &&
        state.spool == null) {
      return plain(
        ErrorView(
          message: l10n.printingSpoolLoadError,
          retryLabel: l10n.retry,
          onRetry: notifier.refresh,
        ),
      );
    }

    final spool = state.spool!;
    final jobs = state.jobs;
    final g = context.glass;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final name = spool.filament?.name ?? l10n.printingSpoolDetailFallbackTitle;
    final low = printingSpoolIsLow(spool);
    final diameter = spool.filament?.diameter;
    final sub = [
      spool.filament?.manufacturer?.name,
      spool.filament?.material,
      if (diameter != null)
        l10n.printingSpoolDiameterValue(_num(context, diameter)),
    ].whereType<String>().where((s) => s.isNotEmpty).join(' · ');

    final hero = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GlassCard(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: HRing(
              value: printingSpoolFraction(spool),
              color: low ? g.danger.fg : g.accent,
              // Scales down inside the fixed circle at large text sizes.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      margin: const EdgeInsets.only(bottom: 6),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: printingSpoolColor(spool, g.accentSoft),
                        border: Border.all(color: g.hair),
                      ),
                    ),
                    FitLongWordsText(
                      l10n.printingSpoolGrams(
                        spool.weightRemaining.toStringAsFixed(0),
                      ),
                      maxLines: 1,
                      style: hText(
                        context,
                        24,
                        weight: FontWeight.w800,
                        color: g.ink,
                      ),
                    ),
                    Text(
                      l10n.printingSpoolRingOf(
                        spool.weightTotal.toStringAsFixed(0),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: hText(context, 12.5, color: g.inkSoft),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        HeroTitle(
          title: name,
          subtitle: sub.isEmpty ? null : sub,
          chips: [
            if (spool.archived || spool.autoArchived)
              HPill(
                tone: HTone.info,
                icon: Icons.archive_outlined,
                label: spool.autoArchived && !spool.archived
                    ? l10n.printingSpoolCardAutoArchived
                    : l10n.printingSpoolCardUserArchived,
              ),
          ],
        ),
        if (low) _LowBanner(spool: spool, name: name),
        HActions(
          actions: [
            HAction(
              label: l10n.printingSpoolPrintLabel,
              icon: Icons.qr_code_2_rounded,
              onTap: () => showPrintingLabelSheet(context, ref, spoolId),
            ),
            HAction(
              label: l10n.printingSpoolLoad,
              icon: Icons.input_rounded,
              onTap: () => _loadIntoPrinter(context, ref, spool),
            ),
            HAction(
              label: spool.archived
                  ? l10n.printingBulkActionUnarchive
                  : l10n.printingBulkActionArchive,
              icon: spool.archived
                  ? Icons.unarchive_outlined
                  : Icons.archive_outlined,
              onTap: () =>
                  _onArchiveToggle(context, ref, l10n, !spool.archived),
            ),
          ],
        ),
      ],
    );

    final facts = _printFacts(context, l10n, spool.filament);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        onRefresh: notifier.refresh,
        top: shellTopBar(
          context,
          actions: [
            // Weight history entry (Phase 91)
            HIconButton(
              icon: Icons.history_rounded,
              label: l10n.printingWeightHistoryTooltip,
              onPressed: () =>
                  context.push(Routes.printingSpoolWeightHistory_(id: spoolId)),
            ),
            const SizedBox(width: 8),
            HIconButton(
              icon: Icons.scale_outlined,
              label: l10n.printingAdjustWeightTooltip,
              onPressed: () => _showWeightAdjustSheet(context, spool),
            ),
            const SizedBox(width: 4),
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_horiz_rounded),
              tooltip: l10n.printingSpoolMoreActions,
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
        children: [
          DetailLayout(
            hero: hero,
            body: [
              SecTitle(title: l10n.printingWeighTitle),
              _WeighCard(spool: spool),
              if (facts.isNotEmpty) ...[
                SecTitle(title: l10n.printingSpoolPrintSettings),
                HFacts(facts: facts),
              ],
              SecTitle(
                title: l10n.printingSpoolUsedFor,
                actionLabel: l10n.printingWeightHistoryTitle,
                onAction: () => context.push(
                  Routes.printingSpoolWeightHistory_(id: spoolId),
                ),
              ),
              GlassCard(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (jobs.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(HoomiSpacing.lg),
                        child: Text(
                          l10n.printingEmptyJobs,
                          textAlign: TextAlign.center,
                          style: hText(context, 14, color: g.inkMuted),
                        ),
                      ),
                    for (final job in jobs)
                      PrintingJobTile(
                        job: job,
                        onEdit: () => _showEditJobSheet(context, job),
                        onDelete: () =>
                            _showDeleteJobConfirm(context, ref, l10n, job.id),
                      ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 6, 12, 8),
                      child: HButton.tonal(
                        small: true,
                        icon: Icons.add_rounded,
                        label: l10n.printingAddJob,
                        onPressed: () => _showAddJobSheet(context),
                      ),
                    ),
                  ],
                ),
              ),
              SecTitle(title: l10n.printingSpoolDetailsSection),
              _DetailGrid(spool: spool),
            ],
          ),
        ],
      ),
    );
  }

  static String _num(BuildContext context, num v) =>
      NumberFormat.decimalPattern(
        Localizations.localeOf(context).toString(),
      ).format(v);

  /// "Print settings" from the material (filament) data; only facts that
  /// have a value. "Good for" is design-only (no field, D8).
  List<HFact> _printFacts(
    BuildContext context,
    AppLocalizations l10n,
    FilamentOut? f,
  ) {
    if (f == null) return const [];
    String? range(int? min, int? max) {
      if (min == null && max == null) return null;
      if (min == null || max == null || min == max) {
        return l10n.printingSpoolTemp('${min ?? max}');
      }
      return l10n.printingSpoolTempRange('$min', '$max');
    }

    final nozzle = range(f.printTempMin, f.printTempMax);
    final bed = range(f.bedTempMin, f.bedTempMax);
    return [
      if (nozzle != null)
        HFact(
          label: l10n.printingSpoolNozzle,
          value: nozzle,
          icon: Icons.device_thermostat_rounded,
        ),
      if (bed != null)
        HFact(label: l10n.printingSpoolBed, value: bed, icon: Icons.heat_pump),
      if (f.diameter != null)
        HFact(
          label: l10n.printingSpoolDiameter,
          value: l10n.printingSpoolDiameterValue(_num(context, f.diameter!)),
          icon: Icons.straighten_rounded,
        ),
    ];
  }

  /// "Load" (design `input` action): sets this spool as a printer's active
  /// spool through the existing printer update (`PUT /printers/{id}`).
  Future<void> _loadIntoPrinter(
    BuildContext context,
    WidgetRef ref,
    SpoolOut spool,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final repo = ref.read(printingRepositoryProvider);
    List<PrinterOut> printers;
    try {
      printers = await repo.fetchPrinters();
    } catch (_) {
      if (context.mounted) {
        showHToast(context, l10n.printingSpoolLoadError, icon: Icons.error);
      }
      return;
    }
    if (!context.mounted) return;
    if (printers.isEmpty) {
      showHToast(
        context,
        l10n.printingPrintersEmptyHeading,
        icon: Icons.print_disabled_outlined,
      );
      return;
    }
    final picked = await showGlassSheet<PrinterOut>(
      context,
      title: l10n.printingSpoolLoadTitle,
      builder: (ctx) => GlassList(
        children: [
          for (var i = 0; i < printers.length; i++)
            HRow(
              divider: i > 0,
              leading: HThumb(
                icon: Icons.print_rounded,
                hue: HoomiModule.printing.hue,
                size: 40,
              ),
              title: Text(printers[i].name),
              subtitle: Text(
                printers[i].activeSpoolName.isNotEmpty
                    ? l10n.printingHomeLoaded(printers[i].activeSpoolName)
                    : l10n.printingPrinterNoActiveSpool,
              ),
              trailing: printers[i].activeSpoolId == spool.id
                  ? Icon(Icons.check_rounded, color: ctx.glass.accent)
                  : null,
              onTap: () => Navigator.of(ctx).pop(printers[i]),
            ),
        ],
      ),
    );
    if (picked == null || !context.mounted) return;
    // Captured before the PUT: [ref] is unusable once the user has left.
    final container = ProviderScope.containerOf(context, listen: false);
    try {
      await repo.updatePrinter(
        picked.id,
        PrinterUpdate(
          name: picked.name,
          moonrakerUrl: picked.moonrakerUrl,
          activeSpoolId: spool.id,
          enabled: picked.enabled,
        ),
      );
      container.invalidate(printingPrintersControllerProvider);
      if (context.mounted) {
        showHToast(context, l10n.printingSpoolLoaded(picked.name));
      }
    } catch (_) {
      if (context.mounted) {
        showHToast(context, l10n.printingSpoolLoadError, icon: Icons.error);
      }
    }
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

// ─── Low banner ───────────────────────────────────────────────────────────────

/// "Running low" banner; "Buy more" opens the shared add-to-shopping sheet
/// (list picker, never a silent write) only when Shopping is usable.
class _LowBanner extends ConsumerWidget {
  const _LowBanner({required this.spool, required this.name});

  final SpoolOut spool;
  final String name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final canShop = ref
        .watch(usableModulesProvider)
        .contains(HoomiModule.shopping.id);
    return HBanner(
      tone: HTone.danger,
      icon: Icons.warning_rounded,
      title: l10n.printingHomeRunningLow,
      subtitle: l10n.printingSpoolLowBannerBody(
        spool.weightRemaining.toStringAsFixed(0),
      ),
      actionLabel: canShop ? l10n.printingSpoolBuyMore : null,
      onAction: canShop
          ? () => showModalBottomSheet<bool>(
              context: context,
              isScrollControlled: true,
              useSafeArea: true,
              showDragHandle: true,
              builder: (_) => AddToShoppingListSheet(
                name: name,
                unit: PantryUnit.piece.toJson(),
              ),
            )
          : null,
    );
  }
}

// ─── Weigh the spool ──────────────────────────────────────────────────────────

/// "Weigh the spool" (`hoomi-details2.jsx:36-40`): a scale reading minus the
/// empty spool weight becomes the remaining weight (capped at the total),
/// saved through the existing weight entry (`adjustWeight`). A reading below
/// the empty spool is rejected, so remaining never goes negative.
class _WeighCard extends ConsumerStatefulWidget {
  const _WeighCard({required this.spool});

  final SpoolOut spool;

  @override
  ConsumerState<_WeighCard> createState() => _WeighCardState();
}

class _WeighCardState extends ConsumerState<_WeighCard> {
  final _controller = TextEditingController();
  String? _error;
  bool _saving = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final spool = widget.spool;
    final tare = printingSpoolTare(spool) ?? 0;
    final value = parsePrintingDecimal(_controller.text.trim());
    // `double.tryParse` also accepts "NaN" and "Infinity".
    if (value == null || !value.isFinite || value <= 0) {
      setState(() => _error = l10n.printingWeighInvalid);
      return;
    }
    if (value < tare) {
      setState(
        () => _error = l10n.printingWeighBelowEmpty(tare.toStringAsFixed(0)),
      );
      return;
    }
    final remaining = math.min(value - tare, spool.weightTotal);
    setState(() {
      _error = null;
      _saving = true;
    });
    final provider = printingSpoolDetailControllerProvider(spool.id);
    await ref
        .read(provider.notifier)
        .adjustWeight(
          WeightAdjustment(
            weightUsed: math.max(0, spool.weightTotal - remaining),
          ),
        );
    if (!mounted) return;
    setState(() => _saving = false);
    final failed =
        ref.read(provider).mutationStatus == PrintingMutationStatus.failure;
    if (!failed) _controller.clear();
    showHToast(
      context,
      failed
          ? l10n.printingWeightAdjustError
          : l10n.printingWeightAdjustSuccess,
      icon: failed ? Icons.error_rounded : Icons.check_circle_rounded,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final tare = printingSpoolTare(widget.spool);
    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            tare == null
                ? l10n.printingWeighBodyNoTare
                : l10n.printingWeighBody(tare.toStringAsFixed(0)),
            style: hText(context, 14.5, color: g.inkSoft, height: 1.4),
          ),
          const SizedBox(height: 10),
          LayoutBuilder(
            builder: (context, c) {
              final field = Semantics(
                label: l10n.printingWeighFieldLabel,
                child: HField(
                  controller: _controller,
                  hint: l10n.printingWeighHint,
                  icon: Icons.scale_outlined,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onSubmitted: (_) => _save(),
                ),
              );
              HButton save({bool full = false}) => HButton(
                label: l10n.commonSave,
                loading: _saving,
                full: full,
                onPressed: _save,
              );
              // Side by side (design) unless large text would squeeze the
              // field; then Save goes full width below it.
              if (c.maxWidth < MediaQuery.textScalerOf(context).scale(300)) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    field,
                    const SizedBox(height: 8),
                    save(full: true),
                  ],
                );
              }
              return Row(
                children: [
                  Expanded(child: field),
                  const SizedBox(width: 8),
                  save(),
                ],
              );
            },
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsetsDirectional.only(top: 8, start: 4),
              child: Semantics(
                liveRegion: true,
                child: Row(
                  children: [
                    Icon(Icons.error_rounded, size: 18, color: g.danger.fg),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        _error!,
                        style: hText(
                          context,
                          13.5,
                          weight: FontWeight.w600,
                          color: g.danger.fg,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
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

    return GlassCard(
      padding: EdgeInsets.zero,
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
