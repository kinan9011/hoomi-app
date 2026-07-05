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

/// Browsable list of Klipper/Moonraker printers.
///
/// Each row shows a status chip + an inline enabled Switch bound to the
/// dedicated /toggle endpoint (divergence #7+#19). Tapping the row opens
/// the detail screen (Phase 89 Plan 03 ships that screen). Pull to refresh
/// re-fetches the list so the live status overlay (divergence #8) shows
/// up-to-date values.
class PrintingPrintersListScreen extends ConsumerWidget {
  const PrintingPrintersListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingPrintersControllerProvider);
    final notifier = ref.read(printingPrintersControllerProvider.notifier);
    final density = ref.watch(appearanceNotifierProvider).density;

    if (state.status == PrintingPrintersStatus.loading &&
        state.printers.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingPrintersTitle)),
        body: LoadingView(message: l10n.printingPrintersLoading),
      );
    }

    if (state.status == PrintingPrintersStatus.failure &&
        state.printers.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingPrintersTitle)),
        body: ErrorView(
          message: l10n.printingPrinterErrorState,
          retryLabel: l10n.retry,
          onRetry: notifier.refresh,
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
      body: RefreshIndicator(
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
          onToggle: (value) => _onToggle(context, ref, l10n, notifier, printer, value),
          onTap: () => context.push(AppRoutes.printersDetail(printer.id)),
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
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      // The form sheet is added by Plan 89-03. Until then, the Add action
      // gracefully degrades to a no-op so the existing routes still compile.
      builder: (_) {
        // ponytail: form sheet ships in Plan 03; Add button is a no-op
        // until then rather than guarding every call site.
        return Padding(
          padding: const EdgeInsets.all(HoomiSpacing.xl),
          child: Text(l10n.printingPrintersTitle),
        );
      },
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
    final statusColor = _statusColor(printer.status, colors);
    final statusLabel = _localizedStatus(printer.status, l10n);

    return HoomiCard(
      onTap: onTap,
      child: Row(
        children: [
          Icon(
            Icons.precision_manufacturing,
            color: colors.accent,
            size: 28,
          ),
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
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.inkMuted,
                  ),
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
          Switch(
            value: printer.enabled,
            onChanged: onToggle,
          ),
        ],
      ),
    );
  }
}

// ─── Helpers ──────────────────────────────────────────────────────────────────

Color _statusColor(String status, HoomiColors colors) {
  switch (status) {
    case 'ready':
      return colors.success;
    case 'connecting':
    case 'paused':
      return colors.warning;
    case 'printing':
      return colors.accent;
    case 'error':
      return colors.danger;
    case 'disconnected':
    default:
      return colors.inkMuted;
  }
}

String _localizedStatus(String status, AppLocalizations l10n) {
  switch (status) {
    case 'ready':
      return l10n.printingPrinterStatusReady;
    case 'connecting':
      return l10n.printingPrinterStatusConnecting;
    case 'printing':
      return l10n.printingPrinterStatusPrinting;
    case 'paused':
      return l10n.printingPrinterStatusPaused;
    case 'error':
      return l10n.printingPrinterStatusError;
    case 'disconnected':
    default:
      return l10n.printingPrinterStatusDisconnected;
  }
}
