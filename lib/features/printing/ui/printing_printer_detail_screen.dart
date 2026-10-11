import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_printer_detail_controller.dart';
import '../data/printing_printers_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_printer_auto_jobs_section.dart';
import 'widgets/printing_printer_card.dart';
import 'widgets/printing_printer_form_sheet.dart';

/// Detail view for one Klipper/Moonraker printer. Surfaces status (overlaid
/// live — divergence #8), monitoring toggle, test connection, edit, and
/// delete.
class PrintingPrinterDetailScreen extends ConsumerWidget {
  const PrintingPrinterDetailScreen({super.key, required this.printerId});

  final String printerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(printingPrinterDetailControllerProvider(printerId));
    final notifier = ref.read(
      printingPrinterDetailControllerProvider(printerId).notifier,
    );

    if (state.status == PrintingPrinterDetailStatus.loading &&
        state.printer == null) {
      return Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          child: LoadingView(message: l10n.printingPrinterLoading),
        ),
      );
    }

    if (state.status == PrintingPrinterDetailStatus.notFound) {
      return Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          child: Center(
            child: ErrorView(
              message: l10n.printingPrinterNotFound,
              retryLabel: l10n.printingPrinterNotFoundAction,
              onRetry: () => Navigator.of(context).maybePop(),
            ),
          ),
        ),
      );
    }

    if (state.status == PrintingPrinterDetailStatus.failure &&
        state.printer == null) {
      return Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          child: Center(
            child: ErrorView(
              message: l10n.printingPrinterNotFound,
              retryLabel: l10n.printingPrinterNotFoundAction,
              onRetry: () => Navigator.of(context).maybePop(),
            ),
          ),
        ),
      );
    }

    final printer = state.printer!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          printer.name.isEmpty
              ? l10n.printingPrinterDetailFallbackTitle
              : printer.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.printingPrinterEditTooltip,
            onPressed: () => _openEditSheet(context, printer),
          ),
          IconButton(
            icon: const Icon(Icons.wifi_tethering),
            tooltip: l10n.printingPrinterTestTooltip,
            onPressed: () => _runConnectionTest(context, ref, l10n, notifier),
          ),
          PopupMenuButton<_DetailAction>(
            itemBuilder: (_) => [
              PopupMenuItem(
                value: _DetailAction.delete,
                child: ListTile(
                  leading: Icon(Icons.delete_outline, color: colors.danger),
                  title: Text(
                    l10n.printingPrinterDeleteTooltip,
                    style: TextStyle(color: colors.danger),
                  ),
                  dense: true,
                ),
              ),
            ],
            onSelected: (a) {
              if (a == _DetailAction.delete) {
                _confirmDelete(context, ref, l10n, notifier);
              }
            },
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: notifier.refresh,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    HoomiSpacing.md,
                    HoomiSpacing.md,
                    HoomiSpacing.md,
                    0,
                  ),
                  child: PrintingPrinterCard(printer: printer),
                ),
              ),

              // Connection section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SectionHeader(
                        label: l10n.printingPrinterSectionConnection,
                      ),
                      _DetailRow(
                        label: l10n.printingPrinterFieldUrl,
                        value: printer.moonrakerUrl,
                      ),
                      _DetailRow(
                        label: l10n.printingPrinterFieldApiKey,
                        value: printer.hasApiKey
                            ? l10n.printingPrinterApiKeyStored
                            : l10n.printingPrinterApiKeyNotSet,
                      ),
                    ],
                  ),
                ),
              ),

              // Active spool section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SectionHeader(
                        label: l10n.printingPrinterSectionActiveSpool,
                      ),
                      if (printer.activeSpoolId != null &&
                          printer.activeSpoolId!.isNotEmpty)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.inbox_outlined),
                          title: Text(
                            printer.activeSpoolName.isEmpty
                                ? printer.activeSpoolId!
                                : printer.activeSpoolName,
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => context.push(
                            Routes.printingSpoolDetail_(
                              id: printer.activeSpoolId!,
                            ),
                          ),
                        )
                      else
                        Text(
                          l10n.printingPrinterNoActiveSpool,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: colors.inkMuted),
                        ),
                    ],
                  ),
                ),
              ),

              // Monitoring section (toggle uses /toggle, divergence #7+#19)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SectionHeader(
                        label: l10n.printingPrinterSectionMonitoring,
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(l10n.printingPrinterToggleMonitoring),
                        value: printer.enabled,
                        onChanged: (v) =>
                            _onToggle(context, ref, l10n, notifier, v),
                      ),
                    ],
                  ),
                ),
              ),

              // Auto-tracked jobs section (Phase 98) — fetches jobs for
              // printer.activeSpoolId and filters by printerId/printerName.
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SectionHeader(label: 'Auto-tracked jobs'),
                      PrintingPrinterAutoJobsSection(printer: printer),
                    ],
                  ),
                ),
              ),

              // Actions section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                    vertical: HoomiSpacing.sm,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SectionHeader(label: l10n.printingPrinterSectionActions),
                      OutlinedButton.icon(
                        icon: const Icon(Icons.wifi_tethering),
                        label: Text(l10n.printingPrinterTestConnectionButton),
                        onPressed: () =>
                            _runConnectionTest(context, ref, l10n, notifier),
                      ),
                      const SizedBox(height: HoomiSpacing.sm),
                      OutlinedButton.icon(
                        icon: const Icon(Icons.edit_outlined),
                        label: Text(l10n.printingPrinterEditTooltip),
                        onPressed: () => _openEditSheet(context, printer),
                      ),
                      const SizedBox(height: HoomiSpacing.sm),
                      OutlinedButton.icon(
                        icon: Icon(Icons.delete_outline, color: colors.danger),
                        label: Text(
                          l10n.printingPrinterDeleteTooltip,
                          style: TextStyle(color: colors.danger),
                        ),
                        onPressed: () =>
                            _confirmDelete(context, ref, l10n, notifier),
                      ),
                    ],
                  ),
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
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
            child: Text(
              l10n.printingPrinterDeleteTooltip,
              style: TextStyle(color: colors.danger),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    // Route through the list controller (spool pattern) so the list
    // refreshes after the user pops back. The detail controller's delete()
    // is preserved for non-list callers.
    await ref
        .read(printingPrintersControllerProvider.notifier)
        .deletePrinter(printerId);
    if (!context.mounted) return;
    final listState = ref.read(printingPrintersControllerProvider);
    if (listState.mutationStatus == PrintingPrintersMutationStatus.success) {
      context.pop();
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.printingPrinterDeletedSnackbar)),
        );
    } else if (listState.mutationStatus ==
        PrintingPrintersMutationStatus.failure) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_errorMessage(l10n, listState.error))),
      );
    }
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
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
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

enum _DetailAction { delete }

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
            ),
          ),
          Flexible(
            child: Text(
              value.isEmpty ? '—' : value,
              style: textTheme.bodySmall,
              textAlign: TextAlign.end,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
