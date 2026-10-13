import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_contract_list_controller.dart';
import '../data/utilities_device_list_controller.dart';
import '../data/utilities_meter_form_controller.dart';
import '../data/utilities_payment_list_controller.dart';
import '../data/utilities_reading_history_controller.dart';
import '../data/utilities_repository.dart';
import '../models/utilities_models.dart';
import 'widgets/utilities_meter_edit_sheet.dart';
import 'widgets/utilities_reading_form_sheet.dart';
import 'widgets/meter_detail_readings_section.dart';
import 'widgets/meter_detail_payments_section.dart';
import 'widgets/meter_detail_prepayment_section.dart';
import 'widgets/meter_detail_usage_section.dart';
import 'widgets/meter_detail_contracts_section.dart';
import 'widgets/meter_detail_header.dart';

// ─── Providers ────────────────────────────────────────────────────────────────

final _meterDetailProvider = FutureProvider.autoDispose
    .family<MeterOut, String>(
      (ref, id) => ref.watch(utilitiesRepositoryProvider).fetchMeter(id),
    );

final meterStatsProvider = FutureProvider.autoDispose
    .family<MeterStatsOut?, String>((ref, id) async {
      try {
        return await ref
            .read(utilitiesRepositoryProvider)
            .fetchMeterStats(
              id,
              query: const StatsQuery(
                granularity: StatsGranularity.month,
                // Fills `comparison` for the prior-period strip.
                compare: 'prior_period',
              ),
            );
      } catch (_) {
        return null;
      }
    });

// ─── Reading-type / source labels ─────────────────────────────────────────────

String utilitiesReadingSourceLabel(AppLocalizations l10n, ReadingSource src) {
  return switch (src) {
    ReadingSource.manual => l10n.utilitiesReadingSourceManual,
    ReadingSource.api => l10n.utilitiesReadingSourceApi,
    ReadingSource.homeassistant => l10n.utilitiesReadingSourceHomeAssistant,
    ReadingSource.import => l10n.utilitiesReadingSourceImport,
  };
}

String utilitiesReadingTypeLabel(AppLocalizations l10n, ReadingType type) {
  return switch (type) {
    ReadingType.cumulative => l10n.utilitiesReadingModeCumulative,
    ReadingType.delta => l10n.utilitiesReadingModeDelta,
  };
}

// ─── Screen ───────────────────────────────────────────────────────────────────

class UtilitiesMeterDetailScreen extends ConsumerWidget {
  const UtilitiesMeterDetailScreen({
    super.key,
    required this.meterId,
    this.showAppBar = true,
  });

  final String meterId;
  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final meterAsync = ref.watch(_meterDetailProvider(meterId));
    final query = GoRouterState.of(context).uri.queryParameters;

    return meterAsync.when(
      loading: () => Scaffold(
        appBar: AppBar(),
        body: SafeArea(child: LoadingView()),
      ),
      error: (e, _) => Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          child: ErrorView(
            message: l10n.utilitiesErrorState,
            retryLabel: l10n.retry,
            onRetry: () => ref.refresh(_meterDetailProvider(meterId)),
          ),
        ),
      ),
      data: (meter) => _DetailScaffold(
        meter: meter,
        meterId: meterId,
        openReading: query['openReading'] == '1',
        openContract: query['openContract'] == '1',
        showAppBar: showAppBar,
      ),
    );
  }
}

class _DetailScaffold extends ConsumerStatefulWidget {
  const _DetailScaffold({
    required this.meter,
    required this.meterId,
    required this.openReading,
    required this.openContract,
    required this.showAppBar,
  });

  final MeterOut meter;
  final String meterId;
  final bool openReading;
  final bool openContract;
  final bool showAppBar;

  @override
  ConsumerState<_DetailScaffold> createState() => _DetailScaffoldState();
}

class _DetailScaffoldState extends ConsumerState<_DetailScaffold> {
  bool _handledDeepLink = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _openDeepLink());
  }

  @override
  void didUpdateWidget(covariant _DetailScaffold oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.meterId != oldWidget.meterId ||
        widget.openReading != oldWidget.openReading ||
        widget.openContract != oldWidget.openContract) {
      _handledDeepLink = false;
      WidgetsBinding.instance.addPostFrameCallback((_) => _openDeepLink());
    }
  }

  void _openDeepLink() {
    if (!mounted || _handledDeepLink) return;
    if (!widget.openReading && !widget.openContract) return;
    _handledDeepLink = true;
    if (widget.openReading) {
      _showReadingSheet();
      return;
    }
    context.push(Routes.meterContractCreate_(id: widget.meterId));
  }

  Future<void> _showReadingSheet() async {
    final added = await showModalBottomSheet<bool>(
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
    if (added == true) {
      ref.invalidate(_meterDetailProvider(widget.meterId));
      ref.invalidate(meterStatsProvider(widget.meterId));
    }
  }

  void _showEditSheet(BuildContext context, AppLocalizations l10n) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (ctx) => UtilitiesMeterEditSheet(meter: widget.meter),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    return AppBar(
      title: Text(widget.meter.name),
      actions: [
        IconButton(
          tooltip: l10n.utilitiesEditMeterLabel,
          icon: const Icon(Icons.edit_outlined),
          onPressed: () => _showEditSheet(context, l10n),
        ),
        IconButton(
          tooltip: l10n.utilitiesMeterHeaderDelete,
          icon: Icon(Icons.delete_outline, color: colors.danger),
          onPressed: () => _showDeleteSheet(context, ref, l10n),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final meter = widget.meter;
    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(context, l10n, colors) : null,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showReadingSheet(),
        icon: const Icon(Icons.add),
        label: Text(l10n.utilitiesAddReadingTitle),
      ),
      body: SafeArea(
        child: HoomiFoldAwarePane(
          child: HoomiOneUiResponsiveContent(
            maxWidth: HoomiOneUi.detailMaxContentWidth,
            padding: EdgeInsets.zero,
            child: RefreshIndicator(
              onRefresh: () async {
                ref.invalidate(_meterDetailProvider(widget.meterId));
                ref.invalidate(meterStatsProvider(widget.meterId));
                ref
                    .read(
                      readingHistoryControllerProvider(widget.meterId).notifier,
                    )
                    .refresh();
                ref
                    .read(
                      contractPaymentListControllerProvider(
                        widget.meterId,
                      ).notifier,
                    )
                    .refresh();
                ref
                    .read(
                      contractListControllerProvider(widget.meterId).notifier,
                    )
                    .refresh();
                ref
                    .read(deviceListControllerProvider(widget.meterId).notifier)
                    .refresh();
                try {
                  await ref.read(_meterDetailProvider(widget.meterId).future);
                } catch (_) {}
              },
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth >= 800) {
                    // Desktop/Tablet 2-column layout
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(HoomiSpacing.md),
                            children: [
                              MeterDetailMeterHeader(meter: meter),
                              const SizedBox(height: HoomiSpacing.md),
                              HoomiOneUiFocusBlock(
                                child: Column(
                                  children: [
                                    MeterDetailStatsSection(meter: meter),
                                    const SizedBox(height: HoomiSpacing.md),
                                    MeterDetailPriorPeriodStrip(meter: meter),
                                    const SizedBox(height: HoomiSpacing.md),
                                    MeterDetailUsageSection(meter: meter),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsetsDirectional.only(
                              top: HoomiSpacing.md,
                              end: HoomiSpacing.md,
                              bottom: HoomiSpacing.md,
                            ),
                            children: [
                              HoomiOneUiFocusBlock(
                                child: Column(
                                  children: [
                                    MeterDetailDevicesSection(meter: meter),
                                    const SizedBox(height: HoomiSpacing.md),
                                    MeterDetailContractsSection(meter: meter),
                                  ],
                                ),
                              ),
                              const SizedBox(height: HoomiSpacing.md),
                              HoomiOneUiFocusBlock(
                                child: Column(
                                  children: [
                                    MeterDetailReadingsSection(meter: meter),
                                    const SizedBox(height: HoomiSpacing.md),
                                    MeterDetailPrepaymentSection(meter: meter),
                                    const SizedBox(height: HoomiSpacing.md),
                                    MeterDetailPaymentsSection(meter: meter),
                                  ],
                                ),
                              ),
                              const SizedBox(height: HoomiSpacing.lg),
                            ],
                          ),
                        ),
                      ],
                    );
                  }

                  // Mobile Layout
                  return ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    children: [
                      MeterDetailMeterHeader(meter: meter),
                      const SizedBox(height: HoomiSpacing.md),
                      HoomiOneUiFocusBlock(
                        child: Column(
                          children: [
                            MeterDetailStatsSection(meter: meter),
                            const SizedBox(height: HoomiSpacing.md),
                            MeterDetailPriorPeriodStrip(meter: meter),
                            const SizedBox(height: HoomiSpacing.md),
                            MeterDetailUsageSection(meter: meter),
                          ],
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      HoomiOneUiFocusBlock(
                        child: Column(
                          children: [
                            MeterDetailDevicesSection(meter: meter),
                            const SizedBox(height: HoomiSpacing.md),
                            MeterDetailContractsSection(meter: meter),
                          ],
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      HoomiOneUiFocusBlock(
                        child: Column(
                          children: [
                            MeterDetailReadingsSection(meter: meter),
                            const SizedBox(height: HoomiSpacing.md),
                            MeterDetailPrepaymentSection(meter: meter),
                            const SizedBox(height: HoomiSpacing.md),
                            MeterDetailPaymentsSection(meter: meter),
                          ],
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.lg),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showDeleteSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete_outline, size: 48, color: colors.danger),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.utilitiesMeterHeaderDeleteTitle(widget.meter.name),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.utilitiesMeterDeleteBody,
              style: TextStyle(fontSize: 14, color: colors.inkMuted),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.xl),
            HoomiOneUiSubmitBar(
              isSubmitting: false,
              submitLabel: l10n.utilitiesMeterHeaderDelete,
              cancelLabel: l10n.utilitiesInlineCancelAction,
              onSubmit: () => Navigator.pop(ctx, true),
              onCancel: () => Navigator.pop(ctx, false),
            ),
          ],
        ),
      ),
    );
    if (confirmed != true) return;
    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(utilitiesMeterFormControllerProvider.notifier)
          .deleteMeter(widget.meterId);
      if (!context.mounted) return;
      context.pop();
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesDeleteMeterSuccess)),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesDeleteMeterError)),
      );
    }
  }
}

// ─── Section card primitives ──────────────────────────────────────────────────

class MeterDetailSectionCard extends StatelessWidget {
  const MeterDetailSectionCard({
    super.key,
    required this.title,
    required this.child,
    this.trailing,
    this.padding,
  });

  final String title;
  final Widget child;
  final Widget? trailing;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      padding: padding ?? const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.hairlineSoft),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                ),
              ),
              ?trailing,
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          child,
        ],
      ),
    );
  }
}

// ─── Meter header ─────────────────────────────────────────────────────────────

// ─── Stats section (5 tiles) ─────────────────────────────────────────────────

// ─── Prior period strip ──────────────────────────────────────────────────────

// ─── Usage section ───────────────────────────────────────────────────────────

// ─── Devices section ─────────────────────────────────────────────────────────

// ─── Contracts section ───────────────────────────────────────────────────────

// ─── Readings section ────────────────────────────────────────────────────────

// ─── Prepayment adjustments section ──────────────────────────────────────────

// ─── Payments section ────────────────────────────────────────────────────────
