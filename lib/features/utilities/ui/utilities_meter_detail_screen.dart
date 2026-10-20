import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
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
import 'widgets/meter_detail_data.dart';
import 'widgets/utilities_meter_card.dart';

export 'widgets/meter_detail_data.dart';

final _meterDetailProvider = FutureProvider.autoDispose
    .family<MeterOut, String>(
      (ref, id) => ref.watch(utilitiesRepositoryProvider).fetchMeter(id),
    );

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
        backgroundColor: Colors.transparent,
        appBar: shellTopBar(context, actions: const []),
        body: const SafeArea(child: LoadingView()),
      ),
      error: (e, _) => Scaffold(
        backgroundColor: Colors.transparent,
        appBar: shellTopBar(context, actions: const []),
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
    final added = await showUtilitiesReadingSheet(
      context,
      meterId: widget.meterId,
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

  Future<void> _refresh() async {
    ref.invalidate(_meterDetailProvider(widget.meterId));
    ref.invalidate(meterStatsProvider(widget.meterId));
    ref
        .read(readingHistoryControllerProvider(widget.meterId).notifier)
        .refresh();
    ref
        .read(contractPaymentListControllerProvider(widget.meterId).notifier)
        .refresh();
    ref.read(contractListControllerProvider(widget.meterId).notifier).refresh();
    ref.read(deviceListControllerProvider(widget.meterId).notifier).refresh();
    try {
      await ref.read(_meterDetailProvider(widget.meterId).future);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final meter = widget.meter;
    // `MeterDetail` (`hoomi-details2.jsx:51-90`): hero + add reading, recent
    // months, readings, your contract; then every older section restyled.
    final layout = DetailLayout(
      hero: _MeterHero(meter: meter, onAddReading: _showReadingSheet),
      body: [
        _RecentMonths(meter: meter),
        MeterDetailReadingsSection(meter: meter),
        _ContractFacts(meter: meter),
        SecTitle(title: l10n.utilitiesStatsSectionTitle),
        MeterDetailStatsSection(meter: meter),
        const SizedBox(height: 12),
        MeterDetailPriorPeriodStrip(meter: meter),
        const SizedBox(height: 12),
        MeterDetailUsageSection(meter: meter),
        const SizedBox(height: 12),
        MeterDetailDevicesSection(meter: meter),
        const SizedBox(height: 12),
        MeterDetailContractsSection(meter: meter),
        const SizedBox(height: 12),
        MeterDetailPrepaymentSection(meter: meter),
        const SizedBox(height: 12),
        MeterDetailPaymentsSection(meter: meter),
      ],
    );
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        onRefresh: _refresh,
        top: widget.showAppBar
            ? shellTopBar(
                context,
                actions: [
                  HIconButton(
                    icon: Icons.edit_outlined,
                    label: l10n.utilitiesEditMeterLabel,
                    onPressed: () => _showEditSheet(context, l10n),
                  ),
                  const SizedBox(width: 8),
                  HIconButton(
                    icon: Icons.delete_outline,
                    label: l10n.utilitiesMeterHeaderDelete,
                    onPressed: () => _showDeleteSheet(context, ref, l10n),
                  ),
                ],
              )
            : null,
        children: [layout],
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

/// Glass card with a 17/800 title row and optional [trailing] action(s);
/// the shared frame of the older meter detail sections.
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
    return GlassCard(
      padding: padding ?? const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: hText(context, 17, weight: FontWeight.w800),
                  ),
                ),
              ),
              if (trailing != null) Flexible(child: trailing!),
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

/// Hero (`hoomi-details2.jsx:57-69`): thumb + name, usage this period,
/// "About €x so far", change pill, then the full-width "Add reading".
class _MeterHero extends ConsumerWidget {
  const _MeterHero({required this.meter, required this.onAddReading});

  final MeterOut meter;
  final VoidCallback onAddReading;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final stats = ref.watch(meterStatsProvider(meter.id)).valueOrNull;
    final cost = meterCostSoFar(context, stats);
    final change = meterChange(context, stats);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GlassCard(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  MeterThumb(meter: meter, size: 48),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: Text(
                            meter.name,
                            style: hText(context, 18, weight: FontWeight.w800),
                          ),
                        ),
                        Text(
                          '${meterTypeLabel(l10n, meter.type)} · ${meter.unit}',
                          style: hText(context, 14, color: g.inkSoft),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                l10n.utilitiesGlassUsedThisPeriod,
                style: hText(
                  context,
                  14.5,
                  weight: FontWeight.w700,
                  color: g.inkSoft,
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  stats == null
                      ? '— ${meter.unit}'
                      : '${formatMeterValue(stats.consumed)} ${meter.unit}',
                  maxLines: 1,
                  style: hText(
                    context,
                    36,
                    weight: FontWeight.w800,
                    letterSpacing: -1,
                  ),
                ),
              ),
              if (cost != null)
                Text(cost, style: hText(context, 14.5, color: g.inkSoft)),
              if (change != null) ...[
                const SizedBox(height: 10),
                HPill(label: change.text, tone: change.tone, icon: change.icon),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),
        HButton(
          full: true,
          icon: Icons.add_rounded,
          label: l10n.utilitiesAddReadingTitle,
          onPressed: onAddReading,
        ),
      ],
    );
  }
}

/// "Recent months" bars (design "Last 6 months", `MiniBars(showValues)`,
/// 180 high) from the monthly stats buckets, with the link to full stats.
class _RecentMonths extends ConsumerWidget {
  const _RecentMonths({required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final stats = ref.watch(meterStatsProvider(meter.id)).valueOrNull;
    final bars = meterRecentMonths(context, stats);
    if (bars.values.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(
          title: l10n.utilitiesGlassRecentMonths,
          actionLabel: l10n.utilitiesStatsSectionTitle,
          onAction: () => context.push(Routes.meterStats_(id: meter.id)),
        ),
        GlassCard(
          child: MiniBars(
            values: bars.values,
            labels: bars.labels,
            hue: meterHue(meter.type),
            height: 180,
            showValues: true,
          ),
        ),
      ],
    );
  }
}

/// "Your contract" facts from the meter's active contract (provider, unit
/// price, base price, end date). Hidden when no contract is active.
class _ContractFacts extends ConsumerWidget {
  const _ContractFacts({required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final contracts = ref
        .watch(contractListControllerProvider(meter.id))
        .contracts;
    final now = DateTime.now();
    MeterContractOut? active;
    for (final c in contracts) {
      if (c.validFrom.isAfter(now)) continue;
      if (c.validUntil != null && c.validUntil!.isBefore(now)) continue;
      active = c;
      break;
    }
    final c = active;
    if (c == null) return const SizedBox.shrink();
    String money(double v) => utilitiesMoney(context, v, c.currency);
    final rate = switch (c.billingModel) {
      BillingModel.perUnit || BillingModel.allowance =>
        c.unitRate > 0
            ? l10n.utilitiesGlassPerUnit(money(c.unitRate), meter.unit)
            : null,
      BillingModel.flatRate => null,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(title: l10n.utilitiesGlassYourContract),
        HFacts(
          facts: [
            HFact(
              label: l10n.utilitiesContractProvider,
              value: c.provider,
              icon: Icons.apartment_rounded,
            ),
            HFact(
              label: l10n.utilitiesContractUnitRate,
              value: rate,
              icon: Icons.sell_outlined,
            ),
            HFact(
              label: l10n.utilitiesContractBasePrice,
              value: c.basePrice > 0 ? money(c.basePrice) : null,
              icon: Icons.calendar_month_outlined,
            ),
            HFact(
              label: l10n.utilitiesContractValidUntil,
              value: c.validUntil == null
                  ? null
                  : DateFormat.yMMMd(l10n.localeName).format(c.validUntil!),
              icon: Icons.event_outlined,
            ),
          ],
        ),
      ],
    );
  }
}
