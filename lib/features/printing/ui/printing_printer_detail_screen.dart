import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/printing_printer_detail_controller.dart';
import '../data/printing_printers_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_printer_auto_jobs_section.dart';
import 'widgets/printing_printer_card.dart';
import 'widgets/printing_printer_form_sheet.dart';
import 'widgets/printing_printer_slots_sheet.dart';

/// Detail view for one Klipper/Moonraker printer. Surfaces status (overlaid
/// live — divergence #8), monitoring toggle, test connection, edit, and
/// delete.
class PrintingPrinterDetailScreen extends ConsumerWidget {
  const PrintingPrinterDetailScreen({super.key, required this.printerId});

  final String printerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final state = ref.watch(printingPrinterDetailControllerProvider(printerId));
    final notifier = ref.read(
      printingPrinterDetailControllerProvider(printerId).notifier,
    );
    final printer = state.printer;

    // One bar for every state, so the user is never stuck.
    final top = shellTopBar(
      context,
      actions: [
        if (printer != null)
          PopupMenuButton<_DetailAction>(
            tooltip: l10n.printingPrinterMoreActions,
            icon: const Icon(Icons.more_horiz_rounded),
            style: IconButton.styleFrom(
              backgroundColor: g.bar.color,
              side: BorderSide(color: g.rim),
              fixedSize: const Size.square(44),
            ),
            itemBuilder: (_) => [
              PopupMenuItem(
                value: _DetailAction.edit,
                child: Text(l10n.printingPrinterEditTooltip),
              ),
              PopupMenuItem(
                value: _DetailAction.delete,
                child: Text(
                  l10n.printingPrinterDeleteTooltip,
                  style: TextStyle(color: g.danger.fg),
                ),
              ),
            ],
            onSelected: (a) {
              switch (a) {
                case _DetailAction.edit:
                  _openEditSheet(context, printer);
                case _DetailAction.delete:
                  _confirmDelete(context, ref, l10n, notifier);
              }
            },
          ),
      ],
    );

    Widget scaffold(
      List<Widget> children, {
      Future<void> Function()? onRefresh,
    }) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: GlassScreen(top: top, onRefresh: onRefresh, children: children),
      );
    }

    if (state.status == PrintingPrinterDetailStatus.loading &&
        printer == null) {
      return scaffold([
        SizedBox(
          height: 320,
          child: LoadingView(message: l10n.printingPrinterLoading),
        ),
      ]);
    }

    if (state.status == PrintingPrinterDetailStatus.notFound) {
      return scaffold([
        ErrorView(
          message: l10n.printingPrinterNotFound,
          retryLabel: l10n.printingPrinterNotFoundAction,
          onRetry: () => Navigator.of(context).maybePop(),
        ),
      ]);
    }

    if (state.status == PrintingPrinterDetailStatus.failure &&
        printer == null) {
      return scaffold([
        ErrorView(
          message: l10n.printingPrinterErrorState,
          retryLabel: l10n.retry,
          onRetry: notifier.refresh,
        ),
      ]);
    }

    final p = printer!;
    final hasSpool = p.activeSpoolId != null && p.activeSpoolId!.isNotEmpty;

    return scaffold(onRefresh: notifier.refresh, [
      DetailLayout(
        hero: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PrintingPrinterCard(
              printer: p,
              // Same provider instance as the auto-tracked jobs list below,
              // so this costs no extra request.
              job: currentPrintJob(
                p,
                ref.watch(printerJobsProvider(printerJobsKey(p))).valueOrNull ??
                    const [],
              ),
            ),
            const SizedBox(height: 16),
            HActions(
              actions: [
                HAction(
                  label: l10n.printingPrinterTestConnectionButton,
                  icon: Icons.wifi_tethering,
                  onTap: () => _runConnectionTest(context, ref, l10n, notifier),
                ),
                if (p.kind == PrinterKind.bambu)
                  HAction(
                    label: l10n.printingSlotsButton,
                    icon: Icons.album_outlined,
                    onTap: () => showPrintingPrinterSlotsSheet(context, p),
                  ),
                HAction(
                  label: l10n.printingPrinterEditTooltip,
                  icon: Icons.edit_outlined,
                  onTap: () => _openEditSheet(context, p),
                ),
              ],
            ),
          ],
        ),
        body: [
          SecTitle(title: l10n.printingPrinterSectionConnection),
          HFacts(
            facts: [
              HFact(
                label: l10n.printingPrinterFieldKind,
                value: printingPrinterKindLabel(l10n, p.kind),
                icon: Icons.precision_manufacturing_outlined,
              ),
              HFact(
                label: p.kind == PrinterKind.bambu || p.kind == PrinterKind.sdcp
                    ? l10n.printingPrinterFieldAddress
                    : l10n.printingPrinterFieldUrl,
                value: p.moonrakerUrl.isEmpty ? '—' : p.moonrakerUrl,
                icon: Icons.link_rounded,
              ),
              if (p.deviceSerial?.isNotEmpty == true)
                HFact(
                  label: p.kind == PrinterKind.sdcp
                      ? l10n.printingPrinterFieldSerialSdcp
                      : l10n.printingPrinterFieldSerialBambu,
                  value: p.deviceSerial!,
                  icon: Icons.tag_rounded,
                ),
              // SDCP has no login.
              if (p.kind != PrinterKind.sdcp)
                HFact(
                  label: p.kind == PrinterKind.bambu
                      ? l10n.printingPrinterFieldAccessCode
                      : l10n.printingPrinterFieldApiKey,
                  value: p.hasApiKey
                      ? l10n.printingPrinterApiKeyStored
                      : l10n.printingPrinterApiKeyNotSet,
                  icon: Icons.key_rounded,
                ),
            ],
          ),
          // Bambu charges per AMS tray (slots), not one active spool.
          if (p.kind != PrinterKind.bambu) ...[
            SecTitle(title: l10n.printingPrinterSectionActiveSpool),
            if (hasSpool)
              GlassList(
                children: [
                  HRow(
                    leading: HThumb(
                      icon: Icons.inbox_outlined,
                      hue: HoomiModule.printing.hue,
                      size: 44,
                    ),
                    title: Text(
                      p.activeSpoolName.isEmpty
                          ? p.activeSpoolId!
                          : p.activeSpoolName,
                    ),
                    trailing: Icon(
                      Icons.chevron_right_rounded,
                      color: g.inkMuted,
                    ),
                    onTap: () => context.push(
                      Routes.printingSpoolDetail_(id: p.activeSpoolId!),
                    ),
                  ),
                ],
              )
            else
              Padding(
                padding: const EdgeInsetsDirectional.symmetric(horizontal: 4),
                child: Text(
                  l10n.printingPrinterNoActiveSpool,
                  style: hText(context, 14, color: g.inkMuted),
                ),
              ),
          ],
          SecTitle(title: l10n.printingPrinterSectionMonitoring),
          GlassList(
            children: [
              HRow(
                title: Text(l10n.printingPrinterToggleMonitoring),
                trailing: HToggle(
                  value: p.enabled,
                  onChanged: (v) => _onToggle(context, ref, l10n, notifier, v),
                  semanticLabel: l10n.printingPrinterToggleMonitoring,
                ),
              ),
            ],
          ),
          // Auto-tracked jobs (Phase 98) — fetches jobs for
          // printer.activeSpoolId and filters by printerId/printerName.
          SecTitle(title: l10n.printingPrinterAutoJobsTitle),
          PrintingPrinterAutoJobsSection(printer: p),
          const SizedBox(height: HoomiSpacing.lg),
          HButton.danger(
            full: true,
            icon: Icons.delete_outline,
            label: l10n.printingPrinterDeleteTooltip,
            onPressed: () => _confirmDelete(context, ref, l10n, notifier),
          ),
        ],
      ),
    ]);
  }

  Future<void> _runConnectionTest(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    PrintingPrinterDetailController notifier,
  ) async {
    try {
      final result = await notifier.testConnection();
      if (!context.mounted) return;
      // divergence #4: always inspect success first. HTTP 200 with
      // success:false is failure — show the verbatim message.
      if (result.success) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(
                result.version.isEmpty
                    ? l10n.printingPrinterTestSuccessNoVersion
                    : l10n.printingPrinterTestSuccess(result.version),
              ),
            ),
          );
      } else {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(
                '${l10n.printingPrinterTestFailure}: ${result.message}',
              ),
            ),
          );
      }
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_errorMessage(l10n, error))));
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    PrintingPrinterDetailController notifier,
  ) async {
    final printer = ref
        .read(printingPrinterDetailControllerProvider(printerId))
        .printer;
    if (printer == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.printingPrinterDeleteTooltip),
        content: Text(l10n.printingPrinterDeleteConfirm(printer.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialogContext).colorScheme.error,
              foregroundColor: Theme.of(dialogContext).colorScheme.onError,
            ),
            child: Text(l10n.printingPrinterDeleteTooltip),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;

    // Route through the list controller (spool pattern) so the list
    // refreshes after the user pops back. deletePrinter rethrows on failure.
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(printingPrintersControllerProvider.notifier)
          .deletePrinter(printerId);
    } catch (error) {
      messenger.showSnackBar(
        SnackBar(content: Text(_errorMessage(l10n, error))),
      );
      return;
    }
    if (!context.mounted) return;
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.printingPrinters_);
    }
    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text(l10n.printingPrinterDeletedSnackbar)),
      );
  }

  Future<void> _onToggle(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    PrintingPrinterDetailController notifier,
    bool value,
  ) async {
    try {
      await notifier.toggleEnabled(value);
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_errorMessage(l10n, error))));
    }
  }

  void _openEditSheet(BuildContext context, PrinterOut printer) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => PrintingPrinterFormSheet(existing: printer),
    );
  }
}

String _errorMessage(AppLocalizations l10n, Object? error) {
  if (error is AppException) {
    return error.message;
  }
  return l10n.printingPrinterSaveErrorSnackbar;
}

// ─── Private helpers ──────────────────────────────────────────────────────────

enum _DetailAction { edit, delete }
