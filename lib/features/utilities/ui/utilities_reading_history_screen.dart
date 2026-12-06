import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/utilities_reading_history_controller.dart';
import '../data/utilities_repository.dart';
import '../models/utilities_models.dart';
import 'widgets/meter_detail_data.dart';
import 'widgets/utilities_reading_form_sheet.dart';

// ─── Screen ───────────────────────────────────────────────────────────────────

class UtilitiesReadingHistoryScreen extends ConsumerStatefulWidget {
  const UtilitiesReadingHistoryScreen({super.key, required this.meterId});

  final String meterId;
  // final bool showAppBar;
  // Future constructor integration: this.showAppBar = true,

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
    showUtilitiesReadingSheet(context, meterId: widget.meterId);
  }

  Future<void> _exportCsv(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final errorMsg = AppLocalizations.of(context)!.utilitiesCsvExportError;
    try {
      // Server-side CSV covers the full history (last 2 years); the list
      // endpoint only returns one 50-row page.
      await ref
          .read(utilitiesRepositoryProvider)
          .exportReadingsCsv(widget.meterId);
    } catch (_) {
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text(errorMsg)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(readingHistoryControllerProvider(widget.meterId));
    final deviceNames = {
      for (final d
          in ref.watch(meterSubMetersProvider(widget.meterId)).valueOrNull ??
              const <MeterDeviceOut>[])
        d.id: d.name,
    };

    // State guard 1: loading with no data yet
    if (state.status == ReadingHistoryStatus.loading &&
        state.readings.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: shellTopBar(context, title: l10n.utilitiesReadingsTitle),
        body: _responsiveBody(const LoadingView()),
      );
    }

    // State guard 2: failure with no data
    if (state.status == ReadingHistoryStatus.failure &&
        state.readings.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: shellTopBar(context, title: l10n.utilitiesReadingsTitle),
        body: _responsiveBody(
          ErrorView(
            message: l10n.utilitiesReadingsLoadError,
            retryLabel: l10n.retry,
            onRetry: () => ref
                .read(readingHistoryControllerProvider(widget.meterId).notifier)
                .load(),
          ),
        ),
      );
    }

    // State guard 3: empty (loaded, no readings)
    if (state.readings.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: shellTopBar(context, title: l10n.utilitiesReadingsTitle),
        floatingActionButton: HFab(
          label: l10n.utilitiesAddReadingTooltip,
          onPressed: () => _showReadingSheet(context),
        ),
        body: _responsiveBody(
          EmptyStateView(
            icon: Icons.history_outlined,
            title: l10n.utilitiesReadingsEmpty,
            subtitle: l10n.utilitiesReadingsEmptyBody,
            action: HButton(
              icon: Icons.add_rounded,
              label: l10n.utilitiesAddReadingTitle,
              onPressed: () => _showReadingSheet(context),
            ),
          ),
        ),
      );
    }

    // Data view
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: shellTopBar(
        context,
        title: l10n.utilitiesReadingsTitle,
        actions: [
          PopupMenuButton<String>(
            tooltip: MaterialLocalizations.of(context).showMenuTooltip,
            icon: const Icon(Icons.more_horiz_rounded),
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
      floatingActionButton: HFab(
        label: l10n.utilitiesAddReadingTooltip,
        onPressed: () => _showReadingSheet(context),
      ),
      body: _responsiveBody(
        GlassBlurBudget(
          itemCount: state.readings.length,
          child: ListView.builder(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 16, 120),
            controller: _scrollController,
            itemCount: state.readings.length + (state.hasMore ? 1 : 0),
            itemBuilder: (ctx, i) {
              if (i < state.readings.length) {
                final deviceId = state.readings[i].deviceId;
                return _ReadingRow(
                  reading: state.readings[i],
                  deviceName: deviceId == null ? null : deviceNames[deviceId],
                  colors: colors,
                  l10n: l10n,
                );
              }
              return _LoadMoreFooter(
                isLoading: state.isLoadingMore,
                hasError: state.isLoadingMoreError,
                onLoadMore: () => ref
                    .read(
                      readingHistoryControllerProvider(widget.meterId).notifier,
                    )
                    .loadMore(),
                l10n: l10n,
                colors: colors,
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _responsiveBody(Widget child) {
    return SafeArea(
      child: HoomiFoldAwarePane(
        child: HoomiOneUiResponsiveContent(
          maxWidth: HoomiOneUi.detailMaxContentWidth,
          padding: EdgeInsets.zero,
          child: child,
        ),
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
    this.deviceName,
  });

  final MeterReadingOut reading;
  final String? deviceName;
  final HoomiColors colors;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat(
      'd MMM yyyy, HH:mm',
      l10n.localeName,
    ).format(reading.readingAt);
    final typeLabel = reading.readingType == ReadingType.cumulative
        ? l10n.utilitiesReadingModeCumulative
        : l10n.utilitiesReadingModeDelta;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        flat: true,
        padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 12, 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dateStr,
                    style: hText(context, 13.5, color: colors.inkMuted),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    '${reading.value}',
                    style: hText(context, 17, weight: FontWeight.w800),
                  ),
                  if (deviceName != null) ...[
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      deviceName!,
                      style: hText(
                        context,
                        13.5,
                        weight: FontWeight.w600,
                        color: colors.accent,
                      ),
                    ),
                  ],
                  if (reading.note.isNotEmpty) ...[
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      reading.note,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: hText(context, 13.5, color: colors.inkSoft),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: HoomiSpacing.md),
            Semantics(
              label: typeLabel,
              excludeSemantics: true,
              child: HPill(
                label: typeLabel,
                tone: reading.readingType == ReadingType.cumulative
                    ? HTone.info
                    : HTone.warn,
              ),
            ),
          ],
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
