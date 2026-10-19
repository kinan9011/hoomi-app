import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/utilities_reading_edit_controller.dart';
import '../../data/utilities_reading_history_controller.dart';
import '../../data/utilities_repository.dart';
import '../../models/utilities_models.dart';
import '../utilities_csv_import_sheet.dart';
import '../utilities_meter_detail_screen.dart';

class MeterDetailReadingsSection extends ConsumerStatefulWidget {
  const MeterDetailReadingsSection({super.key, required this.meter});

  final MeterOut meter;

  @override
  ConsumerState<MeterDetailReadingsSection> createState() =>
      MeterDetailReadingsSectionState();
}

class MeterDetailReadingsSectionState
    extends ConsumerState<MeterDetailReadingsSection> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final state = ref.read(readingHistoryControllerProvider(widget.meter.id));
      if (state.status == ReadingHistoryStatus.initial) {
        ref
            .read(readingHistoryControllerProvider(widget.meter.id).notifier)
            .load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final state = ref.watch(readingHistoryControllerProvider(widget.meter.id));

    ref.listen(readingHistoryControllerProvider(widget.meter.id), (
      previous,
      next,
    ) {
      if (next.status == ReadingHistoryStatus.initial &&
          previous?.status != ReadingHistoryStatus.initial) {
        ref
            .read(readingHistoryControllerProvider(widget.meter.id).notifier)
            .refresh();
      }
      if (next.error != null && previous?.error != next.error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.utilitiesReadingDeleteError)),
        );
      }
    });

    final body = <Widget>[];
    switch (state.status) {
      case ReadingHistoryStatus.initial:
      case ReadingHistoryStatus.loading:
        body.add(
          const Padding(
            padding: EdgeInsets.all(HoomiSpacing.md),
            child: SizedBox(
              height: 24,
              child: Center(
                child: SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            ),
          ),
        );
        break;
      case ReadingHistoryStatus.failure:
        body.add(
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.sm),
            child: Text(
              l10n.utilitiesReadingsLoadError,
              style: TextStyle(color: colors.danger, fontSize: 13),
            ),
          ),
        );
        break;
      case ReadingHistoryStatus.empty:
        body.add(
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.sm),
            child: Text(
              l10n.utilitiesReadingsEmptyInline,
              style: TextStyle(fontSize: 13, color: colors.inkMuted),
            ),
          ),
        );
        break;
      case ReadingHistoryStatus.loaded:
        for (final r in state.readings.take(15)) {
          body.add(
            MeterDetailReadingRow(
              reading: r,
              unit: widget.meter.unit,
              onEdit: () => _showEditSheet(context, l10n, r),
              onDelete: () => _confirmDelete(context, l10n, r),
            ),
          );
        }
        if (state.readings.length > 15) {
          body.add(
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: () =>
                    context.push(Routes.meterReadings_(id: widget.meter.id)),
                child: Text(l10n.utilitiesContractsManageCta),
              ),
            ),
          );
        }
        break;
    }

    return MeterDetailSectionCard(
      title: l10n.utilitiesReadingsSectionTitle,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: l10n.utilitiesDownloadCsvAction,
            icon: const Icon(Icons.file_download_outlined, size: 20),
            onPressed: () => _exportCsv(context, ref, l10n),
          ),
          IconButton(
            tooltip: l10n.utilitiesImportCsvAction,
            icon: const Icon(Icons.file_upload_outlined, size: 20),
            onPressed: () => _importCsv(context),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _exportCsv(context, ref, l10n),
                  icon: const Icon(Icons.file_download_outlined, size: 18),
                  label: Text(l10n.utilitiesDownloadCsvAction),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: () => _importCsv(context),
                  icon: const Icon(Icons.file_upload_outlined, size: 18),
                  label: Text(l10n.utilitiesImportCsvAction),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          ...body,
          if (state.hasMore) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: state.isLoadingMore
                    ? null
                    : () => ref
                          .read(
                            readingHistoryControllerProvider(
                              widget.meter.id,
                            ).notifier,
                          )
                          .loadMore(),
                child: Text(l10n.utilitiesReadingsLoadingMore),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _exportCsv(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(utilitiesRepositoryProvider)
          .exportReadingsCsv(
            widget.meter.id,
            from: widget.meter.createdAt,
            to: DateTime.now().toUtc(),
          );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesCsvExportError)),
      );
    }
  }

  void _importCsv(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (ctx) => UtilitiesCsvImportSheet(meterId: widget.meter.id),
    );
  }

  Future<void> _showEditSheet(
    BuildContext context,
    AppLocalizations l10n,
    MeterReadingOut reading,
  ) async {
    final valueController = TextEditingController(
      text: reading.value.toString(),
    );
    final noteController = TextEditingController(text: reading.note);
    DateTime pickedDate = reading.readingAt;
    bool submitting = false;
    String? error;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setLocal) {
            return Padding(
              padding: EdgeInsets.only(
                left: HoomiSpacing.lg,
                right: HoomiSpacing.lg,
                top: HoomiSpacing.lg,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + HoomiSpacing.lg,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.utilitiesReadingEditTitle,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(ctx).extension<HoomiColors>()!.ink,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextField(
                    controller: valueController,
                    enabled: !submitting,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: l10n.utilitiesReadingValue,
                      errorText: error,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  InkWell(
                    onTap: submitting
                        ? null
                        : () async {
                            final now = DateTime.now();
                            final date = await showDatePicker(
                              context: ctx,
                              initialDate: pickedDate,
                              firstDate: DateTime(2000),
                              lastDate: now.add(const Duration(days: 1)),
                            );
                            if (date == null) return;
                            if (!ctx.mounted) return;
                            final time = await showTimePicker(
                              context: ctx,
                              initialTime: TimeOfDay.fromDateTime(pickedDate),
                            );
                            if (time == null) return;
                            setLocal(() {
                              pickedDate = DateTime(
                                date.year,
                                date.month,
                                date.day,
                                time.hour,
                                time.minute,
                              );
                            });
                          },
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: l10n.utilitiesReadingTimestamp,
                      ),
                      child: Text(
                        DateFormat(
                          'd MMM yyyy, HH:mm',
                          l10n.localeName,
                        ).format(pickedDate),
                      ),
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  TextField(
                    controller: noteController,
                    enabled: !submitting,
                    maxLines: 2,
                    minLines: 1,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      labelText: l10n.utilitiesReadingNotes,
                      hintText: l10n.utilitiesReadingNotesHint,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: submitting
                              ? null
                              : () => Navigator.pop(ctx),
                          child: Text(l10n.utilitiesInlineCancelAction),
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.md),
                      Expanded(
                        child: FilledButton(
                          onPressed: submitting
                              ? null
                              : () async {
                                  final parsed = double.tryParse(
                                    valueController.text.trim(),
                                  );
                                  if (parsed == null) {
                                    setLocal(
                                      () => error =
                                          l10n.utilitiesReadingValueRequired,
                                    );
                                    return;
                                  }
                                  setLocal(() {
                                    submitting = true;
                                    error = null;
                                  });
                                  try {
                                    await ref
                                        .read(
                                          readingEditControllerProvider
                                              .notifier,
                                        )
                                        .patch(
                                          widget.meter.id,
                                          reading.id,
                                          value: parsed,
                                          readingAt: pickedDate,
                                          note: noteController.text.trim(),
                                        );
                                    if (!ctx.mounted) return;
                                    Navigator.pop(ctx);
                                  } catch (_) {
                                    setLocal(() {
                                      submitting = false;
                                      error = l10n.utilitiesReadingEditError;
                                    });
                                  }
                                },
                          child: Text(l10n.utilitiesReadingSaveChanges),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
    valueController.dispose();
    noteController.dispose();
  }

  Future<void> _confirmDelete(
    BuildContext context,
    AppLocalizations l10n,
    MeterReadingOut reading,
  ) async {
    final locale = Localizations.localeOf(context).toLanguageTag();
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.utilitiesReadingDeleteTitle,
        description: l10n.utilitiesReadingDeleteBody(
          reading.value.toString(),
          DateFormat('d MMM yyyy, HH:mm', locale).format(reading.readingAt),
        ),
        destructiveLabel: l10n.utilitiesInlineDeleteTooltip,
        keepLabel: l10n.utilitiesInlineCancelAction,
        onConfirm: () async {
          if (!context.mounted) return;
          final messenger = ScaffoldMessenger.of(context);
          try {
            await ref
                .read(
                  readingHistoryControllerProvider(widget.meter.id).notifier,
                )
                .deleteReading(widget.meter.id, reading.id);
            messenger.showSnackBar(
              SnackBar(content: Text(l10n.utilitiesReadingDeleteSuccess)),
            );
          } catch (_) {
            messenger.showSnackBar(
              SnackBar(content: Text(l10n.utilitiesReadingDeleteError)),
            );
          }
        },
      ),
    );
  }
}

class MeterDetailReadingRow extends StatelessWidget {
  const MeterDetailReadingRow({
    super.key,
    required this.reading,
    required this.unit,
    required this.onEdit,
    required this.onDelete,
  });

  final MeterReadingOut reading;
  final String unit;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final date = DateFormat(
      'd MMM yyyy, HH:mm',
      l10n.localeName,
    ).format(reading.readingAt);
    final typeLabel = utilitiesReadingTypeLabel(l10n, reading.readingType);
    final sourceLabel = utilitiesReadingSourceLabel(l10n, reading.source);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colors.hairlineSoft)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  style: TextStyle(fontSize: 12, color: colors.inkMuted),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  '${reading.value} $unit',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: colors.ink,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Wrap(
                  spacing: HoomiSpacing.xs,
                  runSpacing: HoomiSpacing.xs,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.sm,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: colors.info.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusXs,
                        ),
                      ),
                      child: Text(
                        typeLabel,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: colors.info,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.sm,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: colors.surfaceAlt,
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusXs,
                        ),
                      ),
                      child: Text(
                        sourceLabel,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: colors.inkSoft,
                        ),
                      ),
                    ),
                  ],
                ),
                if (reading.note.isNotEmpty) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    reading.note,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: colors.inkSoft),
                  ),
                ],
              ],
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: l10n.utilitiesReadingRowEditTooltip,
                icon: const Icon(Icons.edit_outlined, size: 18),
                onPressed: onEdit,
              ),
              IconButton(
                tooltip: l10n.utilitiesReadingRowDeleteTooltip,
                icon: Icon(
                  Icons.delete_outline,
                  size: 18,
                  color: colors.danger,
                ),
                onPressed: onDelete,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
