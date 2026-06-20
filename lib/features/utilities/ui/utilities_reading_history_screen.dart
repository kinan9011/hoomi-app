import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_reading_history_controller.dart';
import '../data/utilities_repository.dart';
import '../models/utilities_models.dart';
import 'widgets/utilities_reading_form_sheet.dart';

// ─── Screen ───────────────────────────────────────────────────────────────────

class UtilitiesReadingHistoryScreen extends ConsumerStatefulWidget {
  const UtilitiesReadingHistoryScreen({super.key, required this.meterId});

  final String meterId;

  @override
  ConsumerState<UtilitiesReadingHistoryScreen> createState() =>
      _UtilitiesReadingHistoryScreenState();
}

class _UtilitiesReadingHistoryScreenState
    extends ConsumerState<UtilitiesReadingHistoryScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(readingHistoryControllerProvider(widget.meterId).notifier)
          .load();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref
          .read(readingHistoryControllerProvider(widget.meterId).notifier)
          .loadMore();
    }
  }

  void _showReadingSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: UtilitiesReadingFormSheet(meterId: widget.meterId),
      ),
    );
  }

  Future<void> _exportCsv(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final errorMsg = AppLocalizations.of(context)!.utilitiesCsvExportError;
    try {
      final allReadings = await ref
          .read(utilitiesRepositoryProvider)
          .fetchAllReadings(widget.meterId);
      final csv = _buildCsv(allReadings);
      final dir = await getTemporaryDirectory();
      final file = File(
        '${dir.path}/readings_${DateTime.now().millisecondsSinceEpoch}.csv',
      );
      await file.writeAsString(csv);
      if (Platform.isLinux) {
        await Process.run('xdg-open', [file.path]);
      } else {
        await Share.shareXFiles([XFile(file.path)], subject: 'Meter Readings');
      }
    } catch (_) {
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text(errorMsg)));
    }
  }

  String _buildCsv(List<MeterReadingOut> readings) {
    final buf = StringBuffer();
    buf.writeln('id,meter_id,value,mode,recorded_at,notes');
    for (final r in readings) {
      buf.writeln(
        '${r.id},${r.meterId},${r.value},${r.mode.name},'
        '"${r.recordedAt?.toIso8601String() ?? ''}","${r.notes.replaceAll('"', '""')}"',
      );
    }
    return buf.toString();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(readingHistoryControllerProvider(widget.meterId));

    // State guard 1: loading with no data yet
    if (state.status == ReadingHistoryStatus.loading &&
        state.readings.isEmpty) {
      return const Scaffold(body: LoadingView());
    }

    // State guard 2: failure with no data
    if (state.status == ReadingHistoryStatus.failure &&
        state.readings.isEmpty) {
      return Scaffold(
        body: ErrorView(
          message: l10n.utilitiesReadingsLoadError,
          retryLabel: l10n.retry,
          onRetry: () => ref
              .read(readingHistoryControllerProvider(widget.meterId).notifier)
              .load(),
        ),
      );
    }

    // State guard 3: empty (loaded, no readings)
    if (state.readings.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.utilitiesReadingsTitle)),
        floatingActionButton: FloatingActionButton(
          tooltip: l10n.utilitiesAddReadingTooltip,
          backgroundColor: colors.accent,
          foregroundColor: colors.accentInk,
          onPressed: () => _showReadingSheet(context),
          child: const Icon(Icons.add),
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.history_outlined, size: 64, color: colors.inkMuted),
              const SizedBox(height: HoomiSpacing.lg),
              Text(
                l10n.utilitiesReadingsEmpty,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: colors.ink,
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.utilitiesReadingsEmptyBody,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: colors.inkMuted,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    // Data view
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.utilitiesReadingsTitle),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'csv') _exportCsv(context);
            },
            itemBuilder: (_) => [
              PopupMenuItem<String>(
                value: 'csv',
                child: Text(l10n.utilitiesCsvExportAction),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.utilitiesAddReadingTooltip,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => _showReadingSheet(context),
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        controller: _scrollController,
        itemCount: state.readings.length + (state.hasMore ? 1 : 0),
        itemBuilder: (ctx, i) {
          if (i < state.readings.length) {
            return _ReadingRow(
              reading: state.readings[i],
              colors: colors,
              l10n: l10n,
            );
          }
          return _LoadMoreFooter(
            isLoading: state.isLoadingMore,
            hasError: state.isLoadingMoreError,
            onLoadMore: () => ref
                .read(readingHistoryControllerProvider(widget.meterId).notifier)
                .loadMore(),
            l10n: l10n,
            colors: colors,
          );
        },
      ),
    );
  }
}

// ─── Private Widgets ──────────────────────────────────────────────────────────

class _ReadingRow extends StatelessWidget {
  const _ReadingRow({
    required this.reading,
    required this.colors,
    required this.l10n,
  });

  final MeterReadingOut reading;
  final HoomiColors colors;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final dateStr = reading.recordedAt != null
        ? DateFormat('d MMM yyyy, HH:mm').format(reading.recordedAt!)
        : '—';
    final modeLabel = reading.mode == ReadingMode.cumulative
        ? l10n.utilitiesReadingModeCumulative
        : l10n.utilitiesReadingModeDelta;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.sm,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dateStr,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: colors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      '${reading.value}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: colors.ink,
                      ),
                    ),
                    if (reading.notes.isNotEmpty) ...[
                      const SizedBox(height: HoomiSpacing.xs),
                      Text(
                        reading.notes,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: colors.inkMuted,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Semantics(
                label: modeLabel,
                excludeSemantics: true,
                child: _ModeBadge(
                  mode: reading.mode,
                  l10n: l10n,
                  colors: colors,
                ),
              ),
            ],
          ),
        ),
        Divider(
          color: colors.hairlineSoft,
          indent: HoomiSpacing.md,
          endIndent: HoomiSpacing.md,
        ),
      ],
    );
  }
}

class _ModeBadge extends StatelessWidget {
  const _ModeBadge({
    required this.mode,
    required this.l10n,
    required this.colors,
  });

  final ReadingMode mode;
  final AppLocalizations l10n;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final isCumulative = mode == ReadingMode.cumulative;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: isCumulative
            ? colors.info.withValues(alpha: 0.12)
            : colors.warning.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Text(
        isCumulative
            ? l10n.utilitiesReadingModeCumulative
            : l10n.utilitiesReadingModeDelta,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isCumulative ? colors.info : colors.warning,
        ),
      ),
    );
  }
}

class _LoadMoreFooter extends StatelessWidget {
  const _LoadMoreFooter({
    required this.isLoading,
    required this.hasError,
    required this.onLoadMore,
    required this.l10n,
    required this.colors,
  });

  final bool isLoading;
  final bool hasError;
  final VoidCallback onLoadMore;
  final AppLocalizations l10n;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: isLoading
            ? const CircularProgressIndicator(strokeWidth: 2)
            : hasError
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.utilitiesReadingsLoadError,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: colors.inkMuted,
                    ),
                  ),
                  TextButton(onPressed: onLoadMore, child: Text(l10n.retry)),
                ],
              )
            : TextButton(
                onPressed: onLoadMore,
                child: Text(l10n.utilitiesReadingsLoadingMore),
              ),
      ),
    );
  }
}
