import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_printers_controller.dart';
import '../models/printing_models.dart';
import 'printer_status_label.dart';
import 'widgets/printing_printer_form_sheet.dart';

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
    final density = ref.watch(appearanceNotifierProvider).density;

    if (state.status == PrintingPrintersStatus.loading &&
        state.printers.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingPrintersTitle)),
        body: SafeArea(
          child: LoadingView(message: l10n.printingPrintersLoading),
        ),
      );
    }

    if (state.status == PrintingPrintersStatus.failure &&
        state.printers.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingPrintersTitle)),
        body: SafeArea(
          child: ErrorView(
            message: l10n.printingPrinterErrorState,
            retryLabel: l10n.retry,
            onRetry: notifier.refresh,
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.printingPrintersTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_outlined),
            tooltip: l10n.printingPrintersAddTooltip,
            onPressed: () => _openCreateSheet(context),
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: notifier.refresh,
          child: state.printers.isEmpty
              ? _buildEmptyState(context, l10n)
              : _buildList(
                  context,
                  ref,
                  l10n,
                  state.printers,
                  notifier,
                  density,
                ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, AppLocalizations l10n) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xl),
        child: Center(
          child: EmptyStateView(
            icon: Icons.print_outlined,
            title: l10n.printingPrintersEmptyHeading,
            subtitle: l10n.printingPrintersEmptyBody,
            action: FilledButton(
              onPressed: () => _openCreateSheet(context),
              child: Text(l10n.printingPrintersEmptyCta),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    List<PrinterOut> printers,
    PrintingPrintersController notifier,
    HoomiDensity density,
  ) {
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      itemCount: printers.length,
      separatorBuilder: (context, index) => SizedBox(height: density.gap),
      itemBuilder: (context, index) {
        final printer = printers[index];
        return _PrinterRow(
          printer: printer,
          onToggle: (value) =>
              _onToggle(context, ref, l10n, notifier, printer, value),
          onTap: () =>
              context.push(Routes.printingPrinterDetail_(id: printer.id)),
        );
      },
    );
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
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final statusColor = printerStatusColor(printer.status, colors);
    final statusLabel = localizedPrinterStatus(printer.status, l10n);

    return HoomiCard(
      onTap: onTap,
      child: Row(
        children: [
          Icon(Icons.precision_manufacturing, color: colors.accent, size: 28),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  printer.name.isEmpty ? '—' : printer.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  printer.moonrakerUrl.isEmpty ? '—' : printer.moonrakerUrl,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.sm,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
                  ),
                  child: Text(
                    statusLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: statusColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Semantics(
            label: l10n.printingPrinterToggleMonitoring,
            child: Switch(value: printer.enabled, onChanged: onToggle),
          ),
        ],
      ),
    );
  }
}
