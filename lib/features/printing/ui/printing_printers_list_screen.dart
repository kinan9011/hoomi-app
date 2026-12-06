import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/printing_printers_controller.dart';
import '../models/printing_models.dart';
import 'printer_status_label.dart';
import 'widgets/printing_printer_form_sheet.dart';
import 'widgets/printing_printer_slots_sheet.dart';

/// Browsable list of Klipper/Moonraker printers.
///
/// - 10s `Timer.periodic` calls `notifier.load()` so live status (divergence
///   #8) stays fresh without user interaction. Pull-to-refresh still works.
/// - Each row shows status chip + inline enabled Switch bound to the
///   dedicated /toggle endpoint (divergence #7+#19).
/// - Tapping the row opens the detail screen.
class PrintingPrintersListScreen extends ConsumerStatefulWidget {
  const PrintingPrintersListScreen({super.key, this.openCreate = false});

  /// Opens the create sheet on first frame (`/3d-printing/printers/create`).
  final bool openCreate;

  @override
  ConsumerState<PrintingPrintersListScreen> createState() =>
      _PrintingPrintersListScreenState();
}

class _PrintingPrintersListScreenState
    extends ConsumerState<PrintingPrintersListScreen> {
  /// Period between auto-refreshes. Aligned to a 10-second cycle so a
  /// user glancing at the list gets fresh Moonraker status within ~one
  /// status-poll window.
  static const Duration _refreshInterval = Duration(seconds: 10);

  // ponytail: nullable Timer + cancel on dispose; autoDispose the provider
  // to also stop the interval when the screen leaves the tree.
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    _refreshTimer = Timer.periodic(_refreshInterval, (_) {
      if (!mounted) return;
      // Trigger a non-blocking refresh; controller ignores in-flight loads.
      ref.read(printingPrintersControllerProvider.notifier).load();
    });
    if (widget.openCreate) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _openCreateSheet(context);
      });
    }
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    _refreshTimer = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingPrintersControllerProvider);
    final notifier = ref.read(printingPrintersControllerProvider.notifier);
    final printers = state.printers;
    final loading =
        state.status == PrintingPrintersStatus.loading && printers.isEmpty;
    final failed =
        state.status == PrintingPrintersStatus.failure && printers.isEmpty;
    // The empty state carries its own create button.
    final showFab = printers.isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: showFab
          ? HFab(
              label: l10n.printingPrintersAddTooltip,
              onPressed: () => _openCreateSheet(context),
            )
          : null,
      body: GlassScreen(
        top: shellTopBar(context),
        onRefresh: notifier.refresh,
        children: [
          BigTitle(
            title: l10n.printingPrintersTitle,
            subtitle: printers.isEmpty ? null : _subtitle(l10n, printers),
            module: HoomiModule.printing,
          ),
          if (loading)
            SizedBox(
              height: 320,
              child: LoadingView(message: l10n.printingPrintersLoading),
            )
          else if (failed)
            ErrorView(
              message: l10n.printingPrinterErrorState,
              retryLabel: l10n.retry,
              onRetry: notifier.refresh,
            )
          else if (printers.isEmpty)
            EmptyStateView(
              icon: Icons.print_outlined,
              title: l10n.printingPrintersEmptyHeading,
              subtitle: l10n.printingPrintersEmptyBody,
              actionLabel: l10n.printingPrintersEmptyCta,
              actionIcon: Icons.add_rounded,
              onAction: () => _openCreateSheet(context),
            )
          else
            GlassList(
              children: [
                for (final printer in printers)
                  _PrinterRow(
                    printer: printer,
                    onToggle: (value) =>
                        _onToggle(context, ref, l10n, notifier, printer, value),
                    onTap: () => context.push(
                      Routes.printingPrinterDetail_(id: printer.id),
                    ),
                  ),
              ],
            ),
          // Keeps the last row clear of the FAB.
          if (showFab) const SizedBox(height: 72),
        ],
      ),
    );
  }

  String _subtitle(AppLocalizations l10n, List<PrinterOut> printers) {
    final printing = printers.where((p) => p.status == 'printing').length;
    final count = l10n.printingPrintersCount(printers.length);
    return printing == 0
        ? count
        : '$count · ${l10n.printingPrintersPrintingCount(printing)}';
  }

  Future<void> _onToggle(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    PrintingPrintersController notifier,
    PrinterOut printer,
    bool value,
  ) async {
    try {
      await notifier.toggleEnabled(printer.id, value);
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(_toggleErrorMessage(l10n, error))),
        );
    }
  }

  void _openCreateSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const PrintingPrinterFormSheet(),
    );
  }
}

String _toggleErrorMessage(AppLocalizations l10n, Object error) {
  if (error is AppException) {
    return error.message;
  }
  return l10n.printingPrinterToggleFailedSnackbar;
}

// ─── Row widget ───────────────────────────────────────────────────────────────

class _PrinterRow extends StatelessWidget {
  const _PrinterRow({
    required this.printer,
    required this.onToggle,
    required this.onTap,
  });

  final PrinterOut printer;
  final ValueChanged<bool> onToggle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // The design's second line is the job on the bed. Finding it takes one
    // jobs request per printer, so the list names the loaded spool, else the
    // printer software and address; the detail shows the running job.
    // Bambu has no single active spool (it charges per AMS tray).
    final address = printer.moonrakerUrl.isEmpty ? '—' : printer.moonrakerUrl;
    final detail =
        printer.activeSpoolName.isNotEmpty && printer.kind != PrinterKind.bambu
        ? l10n.printingPrinterLoadedSpool(printer.activeSpoolName)
        : '${printingPrinterKindLabel(l10n, printer.kind)} · $address';

    return HRow(
      leading: HThumb(
        icon: Icons.precision_manufacturing_outlined,
        hue: HoomiModule.printing.hue,
        size: 48,
      ),
      title: Text(printer.name.isEmpty ? '—' : printer.name),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(detail, maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 6),
          PrinterStatusPill(status: printer.status),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (printer.kind == PrinterKind.bambu)
            IconButton(
              tooltip: l10n.printingSlotsButton,
              icon: const Icon(Icons.album_outlined),
              onPressed: () => showPrintingPrinterSlotsSheet(context, printer),
            ),
          HToggle(
            value: printer.enabled,
            onChanged: onToggle,
            semanticLabel: l10n.printingPrinterToggleMonitoring,
          ),
        ],
      ),
      onTap: onTap,
    );
  }
}
