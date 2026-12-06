import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_repository.dart';
import '../../models/printing_models.dart';
import 'printing_spool_picker_sheet.dart';

/// Slots of one printer, refetched whenever the sheet opens. Hoomi clears
/// assignments itself when a tray is emptied or a different RFID spool goes
/// in, and sends no event for that, so never cache across openings.
final printingPrinterSlotsProvider = FutureProvider.autoDispose
    .family<List<PrinterSlot>, String>((ref, printerId) {
      return ref.read(printingRepositoryProvider).fetchPrinterSlots(printerId);
    });

/// Which Hoomi spool is in each tray of a multi-slot printer (Bambu AMS).
Future<void> showPrintingPrinterSlotsSheet(
  BuildContext context,
  PrinterOut printer,
) {
  final l10n = AppLocalizations.of(context)!;
  return showGlassSheet<void>(
    context,
    title: l10n.printingSlotsTitle(printer.name),
    tall: true,
    builder: (_) => PrintingPrinterSlotsBody(printer: printer),
  );
}

String printingSlotLabel(AppLocalizations l10n, PrinterSlot slot) =>
    slot.isExternal
    ? l10n.printingSlotExternal
    : l10n.printingSlotAms(slot.amsUnit, slot.tray);

class PrintingPrinterSlotsBody extends ConsumerStatefulWidget {
  const PrintingPrinterSlotsBody({super.key, required this.printer});

  final PrinterOut printer;

  @override
  ConsumerState<PrintingPrinterSlotsBody> createState() =>
      _PrintingPrinterSlotsBodyState();
}

class _PrintingPrinterSlotsBodyState
    extends ConsumerState<PrintingPrinterSlotsBody> {
  int? _saving;

  Future<void> _pick(PrinterSlot slot) async {
    final l10n = AppLocalizations.of(context)!;
    final choice = await showPrintingSpoolPickerSheet(
      context,
      ref,
      currentId: slot.spoolId,
      allowClear: true,
    );
    if (choice == null || !mounted) return;
    final spoolId = choice.spool?.id;
    if (spoolId == slot.spoolId) return;
    final provider = printingPrinterSlotsProvider(widget.printer.id);
    setState(() => _saving = slot.slotIndex);
    try {
      await ref
          .read(printingRepositoryProvider)
          .assignPrinterSlot(widget.printer.id, slot.slotIndex, spoolId);
      if (!mounted) return;
      showHToast(context, l10n.printingSlotsSaved);
    } catch (_) {
      if (!mounted) return;
      showHToast(
        context,
        l10n.printingSlotsSaveError,
        icon: Icons.error_outline_rounded,
      );
    } finally {
      // Success or not, show what the server actually holds.
      ref.invalidate(provider);
      if (mounted) setState(() => _saving = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final provider = printingPrinterSlotsProvider(widget.printer.id);
    final slots = ref.watch(provider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l10n.printingSlotsHint, style: hText(context, 13)),
        const SizedBox(height: 12),
        slots.when(
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (_, _) => ErrorView(
            message: l10n.printingSlotsLoadError,
            retryLabel: l10n.retry,
            onRetry: () => ref.invalidate(provider),
          ),
          data: (list) => list.isEmpty
              ? Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Text(
                    l10n.printingSlotsEmpty,
                    textAlign: TextAlign.center,
                    style: hText(context, 14, color: context.glass.inkMuted),
                  ),
                )
              : GlassList(
                  children: [
                    for (var i = 0; i < list.length; i++)
                      _SlotRow(
                        slot: list[i],
                        divider: i > 0,
                        busy: _saving == list[i].slotIndex,
                        onTap: _saving == null ? () => _pick(list[i]) : null,
                      ),
                  ],
                ),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton.icon(
            onPressed: () => ref.invalidate(provider),
            icon: const Icon(Icons.refresh_rounded),
            label: Text(l10n.printingSlotsRefresh),
          ),
        ),
      ],
    );
  }
}

class _SlotRow extends StatelessWidget {
  const _SlotRow({
    required this.slot,
    required this.divider,
    required this.busy,
    required this.onTap,
  });

  final PrinterSlot slot;
  final bool divider;
  final bool busy;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final color = slot.colorValue;
    final material = slot.reportedMaterial.isEmpty
        ? l10n.printingSlotEmpty
        : slot.reportedMaterial;
    final spool = slot.spoolName;

    return HRow(
      divider: divider,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color == null ? null : Color(color),
          border: Border.all(
            color: context.glass.inkMuted.withValues(alpha: 0.4),
          ),
        ),
        child: color == null
            ? Icon(
                Icons.album_outlined,
                size: 20,
                color: context.glass.inkMuted,
              )
            : null,
      ),
      title: Text(printingSlotLabel(l10n, slot)),
      subtitle: Text(
        spool == null || spool.isEmpty ? material : '$material · $spool',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: busy
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    );
  }
}
