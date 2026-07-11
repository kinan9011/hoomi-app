import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_contract_list_controller.dart';
import '../data/utilities_device_list_controller.dart';
import '../data/utilities_meter_form_controller.dart';
import '../data/utilities_payment_list_controller.dart';
import '../data/utilities_prepayment_list_controller.dart';
import '../data/utilities_reading_edit_controller.dart';
import '../data/utilities_reading_history_controller.dart';
import '../data/utilities_repository.dart';
import '../models/utilities_models.dart';
import 'utilities_csv_import_sheet.dart';
import 'widgets/utilities_meter_card.dart';
import 'widgets/utilities_reading_form_sheet.dart';

// ─── Providers ────────────────────────────────────────────────────────────────

final _meterDetailProvider = FutureProvider.autoDispose
    .family<MeterOut, String>(
      (ref, id) => ref.watch(utilitiesRepositoryProvider).fetchMeter(id),
    );

final _meterStatsProvider = FutureProvider.autoDispose
    .family<MeterStatsOut?, String>((ref, id) async {
      try {
        return await ref
            .read(utilitiesRepositoryProvider)
            .fetchMeterStats(
              id,
              query: const StatsQuery(granularity: StatsGranularity.month),
            );
      } catch (_) {
        return null;
      }
    });

// ─── Reading-type / source labels ─────────────────────────────────────────────

String readingSourceLabel(AppLocalizations l10n, ReadingSource src) {
  return switch (src) {
    ReadingSource.manual => l10n.utilitiesReadingSourceManual,
    ReadingSource.api => l10n.utilitiesReadingSourceApi,
    ReadingSource.homeassistant => l10n.utilitiesReadingSourceHomeAssistant,
    ReadingSource.import => l10n.utilitiesReadingSourceImport,
  };
}

String readingTypeLabel(AppLocalizations l10n, ReadingType type) {
  return switch (type) {
    ReadingType.cumulative => l10n.utilitiesReadingModeCumulative,
    ReadingType.delta => l10n.utilitiesReadingModeDelta,
  };
}

// ─── Screen ───────────────────────────────────────────────────────────────────

class UtilitiesMeterDetailScreen extends ConsumerWidget {
  const UtilitiesMeterDetailScreen({super.key, required this.meterId});

  final String meterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final meterAsync = ref.watch(_meterDetailProvider(meterId));
    final query = GoRouterState.of(context).uri.queryParameters;

    return meterAsync.when(
      loading: () => const Scaffold(body: LoadingView()),
      error: (e, _) => Scaffold(
        body: ErrorView(
          message: l10n.utilitiesErrorState,
          retryLabel: l10n.retry,
          onRetry: () => ref.refresh(_meterDetailProvider(meterId)),
        ),
      ),
      data: (meter) => _DetailScaffold(
        meter: meter,
        meterId: meterId,
        openReading: query['openReading'] == '1',
        openContract: query['openContract'] == '1',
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
  });

  final MeterOut meter;
  final String meterId;
  final bool openReading;
  final bool openContract;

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
    context.push(AppRoutes.utilitiesContractCreate(widget.meterId));
  }

  void _showReadingSheet() {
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final meter = widget.meter;
    return Scaffold(
      appBar: AppBar(
        title: Text(meter.name),
        actions: [
          IconButton(
            tooltip: l10n.utilitiesMeterHeaderDelete,
            icon: Icon(Icons.delete_outline, color: colors.danger),
            onPressed: () => _showDeleteSheet(context, ref, l10n),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          children: [
            _MeterHeader(meter: meter),
            const SizedBox(height: HoomiSpacing.md),
            _InlineMeterEditor(meter: meter),
            const SizedBox(height: HoomiSpacing.md),
            _StatsSection(meter: meter),
            const SizedBox(height: HoomiSpacing.md),
            _PriorPeriodStrip(meter: meter),
            const SizedBox(height: HoomiSpacing.md),
            _UsageSection(meter: meter),
            const SizedBox(height: HoomiSpacing.md),
            _DevicesSection(meter: meter),
            const SizedBox(height: HoomiSpacing.md),
            _ContractsSection(meter: meter),
            const SizedBox(height: HoomiSpacing.md),
            _ReadingsSection(meter: meter),
            const SizedBox(height: HoomiSpacing.md),
            _PrepaymentSection(meter: meter),
            const SizedBox(height: HoomiSpacing.md),
            _PaymentsSection(meter: meter),
            const SizedBox(height: HoomiSpacing.lg),
          ],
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
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: colors.danger),
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n.utilitiesMeterHeaderDelete),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.utilitiesInlineCancelAction),
            ),
            const SizedBox(height: HoomiSpacing.lg),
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

class SectionCard extends StatelessWidget {
  const SectionCard({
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

class _MeterHeader extends StatelessWidget {
  const _MeterHeader({required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final typeColor = meterTypeColor(colors, meter.type);
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.hairlineSoft),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: typeColor.withValues(alpha: 0.12),
            ),
            child: Icon(meterTypeIcon(meter.type), size: 24, color: typeColor),
          ),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meter.name,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: colors.ink,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  '${meterTypeLabel(l10n, meter.type)} · ${meter.unit}',
                  style: TextStyle(fontSize: 14, color: colors.inkSoft),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Inline meter editor ────────────────────────────────────────────────────

class _InlineMeterEditor extends ConsumerStatefulWidget {
  const _InlineMeterEditor({required this.meter});

  final MeterOut meter;

  @override
  ConsumerState<_InlineMeterEditor> createState() => _InlineMeterEditorState();
}

class _InlineMeterEditorState extends ConsumerState<_InlineMeterEditor> {
  late final TextEditingController _nameController = TextEditingController(
    text: widget.meter.name,
  );
  late final TextEditingController _unitController = TextEditingController(
    text: widget.meter.unit,
  );
  late final TextEditingController _meterNumberController =
      TextEditingController(text: widget.meter.meterNumber ?? '');
  late final TextEditingController _notesController = TextEditingController(
    text: widget.meter.notes,
  );
  late final TextEditingController _iconController = TextEditingController(
    text: widget.meter.icon ?? '',
  );
  late MeterType _type = widget.meter.type;
  bool _saving = false;
  bool _dirty = false;

  @override
  void didUpdateWidget(covariant _InlineMeterEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.meter != oldWidget.meter && !_dirty) {
      _reset(widget.meter);
    }
  }

  void _reset(MeterOut meter) {
    _nameController.text = meter.name;
    _unitController.text = meter.unit;
    _meterNumberController.text = meter.meterNumber ?? '';
    _notesController.text = meter.notes;
    _iconController.text = meter.icon ?? '';
    _type = meter.type;
  }

  void _markDirty() {
    if (!_dirty) setState(() => _dirty = true);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _unitController.dispose();
    _meterNumberController.dispose();
    _notesController.dispose();
    _iconController.dispose();
    super.dispose();
  }

  Future<void> _save(AppLocalizations l10n) async {
    final name = _nameController.text.trim();
    final unit = _unitController.text.trim();
    if (name.isEmpty || unit.isEmpty) return;
    setState(() {
      _saving = true;
      _dirty = false;
    });
    final messenger = ScaffoldMessenger.of(context);
    final meterNumber = _meterNumberController.text.trim();
    final icon = _iconController.text.trim();
    try {
      await ref
          .read(utilitiesRepositoryProvider)
          .updateMeter(
            widget.meter.id,
            MeterUpdate(
              name: name,
              type: _type,
              unit: unit,
              icon: icon.isEmpty ? null : icon,
              meterNumber: meterNumber.isEmpty ? null : meterNumber,
              notes: _notesController.text.trim(),
              active: widget.meter.active,
            ),
          );
      ref.invalidate(_meterDetailProvider(widget.meter.id));
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesMeterUpdatedSuccess)),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesMeterSaveError)),
      );
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.hairlineSoft),
      ),
      child: ExpansionTile(
        initiallyExpanded: true,
        title: Text(
          l10n.utilitiesEditMeterLabel,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: colors.ink,
          ),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          0,
          HoomiSpacing.md,
          HoomiSpacing.md,
        ),
        children: [
          TextField(
            controller: _nameController,
            enabled: !_saving,
            maxLength: 255,
            decoration: InputDecoration(
              labelText: l10n.utilitiesMeterNameLabel,
              isDense: true,
            ),
            onChanged: (_) => _markDirty(),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          DropdownButtonFormField<MeterType>(
            initialValue: _type,
            decoration: const InputDecoration(labelText: 'Type', isDense: true),
            items: MeterType.values
                .map(
                  (type) => DropdownMenuItem(
                    value: type,
                    child: Text(meterTypeLabel(l10n, type)),
                  ),
                )
                .toList(),
            onChanged: _saving
                ? null
                : (type) {
                    if (type == null) return;
                    setState(() {
                      _type = type;
                      _dirty = true;
                    });
                  },
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextField(
            controller: _unitController,
            enabled: !_saving,
            decoration: InputDecoration(
              labelText: l10n.utilitiesMeterUnitLabel,
              isDense: true,
            ),
            onChanged: (_) => _markDirty(),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextField(
            controller: _meterNumberController,
            enabled: !_saving,
            maxLength: 64,
            decoration: const InputDecoration(
              labelText: 'Meter number',
              isDense: true,
            ),
            onChanged: (_) => _markDirty(),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextField(
            controller: _iconController,
            enabled: !_saving,
            decoration: const InputDecoration(
              labelText: 'Icon override',
              isDense: true,
            ),
            onChanged: (_) => _markDirty(),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextField(
            controller: _notesController,
            enabled: !_saving,
            maxLength: 500,
            maxLines: 2,
            decoration: InputDecoration(
              labelText: l10n.utilitiesMeterNotesLabel,
              isDense: true,
            ),
            onChanged: (_) => _markDirty(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: _saving
                    ? null
                    : () {
                        setState(() {
                          _reset(widget.meter);
                          _dirty = false;
                        });
                      },
                child: Text(l10n.utilitiesInlineCancelAction),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              FilledButton(
                onPressed: _dirty && !_saving ? () => _save(l10n) : null,
                child: Text(
                  _saving
                      ? l10n.utilitiesContractSaving
                      : l10n.utilitiesSaveChanges,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

extension MeterOutUpdate on MeterOut {
  MeterUpdate toUpdate() => MeterUpdate(
    name: name,
    unit: unit,
    type: type,
    icon: icon,
    meterNumber: meterNumber,
    notes: notes,
    active: active,
  );
}

// ─── Stats section (5 tiles) ─────────────────────────────────────────────────

class _StatsSection extends ConsumerWidget {
  const _StatsSection({required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final statsAsync = ref.watch(_meterStatsProvider(meter.id));

    final body = statsAsync.when<Widget>(
      loading: () => Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      ),
      error: (_, _) => Center(
        child: Text(
          l10n.utilitiesStatsLoadError,
          style: TextStyle(fontSize: 13, color: colors.danger),
        ),
      ),
      data: (stats) {
        if (stats == null) {
          return Center(
            child: Text(
              l10n.utilitiesStatsLoadError,
              style: TextStyle(fontSize: 13, color: colors.inkMuted),
            ),
          );
        }
        final tiles = <Widget>[
          _StatTile(
            label: l10n.utilitiesStatsConsumedTile,
            value: _format(stats.consumed),
            unit: meter.unit,
            color: colors.ink,
          ),
          _StatTile(
            label: l10n.utilitiesStatsMtdCostTile,
            value: stats.costToDate.total.toStringAsFixed(2),
            unit: '',
            color: colors.warning,
          ),
          _StatTile(
            label: l10n.utilitiesStatsPrepaidTile,
            value: stats.prepaidToDate.toStringAsFixed(2),
            unit: '',
            color: colors.info,
          ),
          _StatTile(
            label: l10n.utilitiesStatsBalanceTile,
            value: stats.balance.toStringAsFixed(2),
            unit: '',
            color: stats.balance >= 0 ? colors.success : colors.danger,
          ),
          _StatTile(
            label: l10n.utilitiesStatsProjectionTile,
            value: stats.projection.projectedSettlement.toStringAsFixed(2),
            unit: '',
            color: colors.accent,
          ),
        ];
        return LayoutBuilder(
          builder: (ctx, constraints) {
            return GridView.count(
              crossAxisCount: constraints.maxWidth > 480 ? 5 : 3,
              crossAxisSpacing: HoomiSpacing.sm,
              mainAxisSpacing: HoomiSpacing.sm,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.2,
              children: tiles,
            );
          },
        );
      },
    );

    return SectionCard(title: l10n.utilitiesStatsSectionTitle, child: body);
  }

  String _format(double v) {
    if (v.abs() >= 100) return v.toStringAsFixed(0);
    if (v.abs() >= 10) return v.toStringAsFixed(1);
    return v.toStringAsFixed(2);
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.unit,
    required this.color,
  });

  final String label;
  final String value;
  final String unit;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: colors.inkSoft,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
                if (unit.isNotEmpty) ...[
                  const SizedBox(width: 2),
                  Text(
                    unit,
                    style: TextStyle(fontSize: 12, color: colors.inkMuted),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Prior period strip ──────────────────────────────────────────────────────

class _PriorPeriodStrip extends ConsumerWidget {
  const _PriorPeriodStrip({required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final statsAsync = ref.watch(_meterStatsProvider(meter.id));

    return statsAsync.maybeWhen(
      data: (stats) {
        final cmp = stats?.comparison;
        if (cmp == null) return const SizedBox.shrink();
        final consDelta = _pctDelta(stats!.consumed, cmp.consumed);
        final costDelta = _pctDelta(
          stats.costToDate.total,
          cmp.costToDate.total,
        );
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: colors.surfaceAlt,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          child: Row(
            children: [
              Text(
                l10n.utilitiesPriorPeriodStripTitle,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colors.inkSoft,
                ),
              ),
              const Spacer(),
              _DeltaChip(
                label: l10n.utilitiesStatsDeltaConsumption,
                delta: consDelta,
                l10n: l10n,
              ),
              const SizedBox(width: HoomiSpacing.xs),
              _DeltaChip(
                label: l10n.utilitiesStatsDeltaCost,
                delta: costDelta,
                l10n: l10n,
              ),
            ],
          ),
        );
      },
      orElse: () => const SizedBox.shrink(),
    );
  }

  double? _pctDelta(double current, double prior) {
    if (prior == 0) return null;
    return ((current - prior) / prior.abs()) * 100;
  }
}

class _DeltaChip extends StatelessWidget {
  const _DeltaChip({
    required this.label,
    required this.delta,
    required this.l10n,
  });

  final String label;
  final double? delta;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final color = switch (delta) {
      null => colors.inkMuted,
      < 0 => colors.success,
      > 0 => colors.danger,
      _ => colors.inkMuted,
    };
    final text = delta == null
        ? '—'
        : (delta! > 0
              ? '+${delta!.toStringAsFixed(1)}%'
              : '${delta!.toStringAsFixed(1)}%');
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Text(
        '$label: $text',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

// ─── Usage section ───────────────────────────────────────────────────────────

class _UsageSection extends ConsumerWidget {
  const _UsageSection({required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final statsAsync = ref.watch(_meterStatsProvider(meter.id));

    return SectionCard(
      title: l10n.utilitiesUsageSectionTitle,
      trailing: TextButton(
        onPressed: () => context.push(AppRoutes.utilitiesStats(meter.id)),
        child: Text(l10n.utilitiesStatsSectionTitle),
      ),
      child: statsAsync.when(
        loading: () => const Padding(
          padding: EdgeInsets.all(HoomiSpacing.md),
          child: SizedBox(
            height: 60,
            child: Center(
              child: SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          ),
        ),
        error: (_, _) => Padding(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          child: Text(
            l10n.utilitiesStatsLoadError,
            style: TextStyle(color: colors.danger, fontSize: 13),
          ),
        ),
        data: (stats) {
          if (stats == null) {
            return Text(
              l10n.utilitiesStatsLoadError,
              style: TextStyle(color: colors.inkMuted, fontSize: 13),
            );
          }
          final anomalyText = l10n.utilitiesStatsAnomaliesBadge(
            stats.anomalies.length,
          );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (stats.timeSeries.isNotEmpty)
                _UsageChart(series: stats.timeSeries, colors: colors),
              const SizedBox(height: HoomiSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.sm,
                  vertical: HoomiSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color:
                      (stats.anomalies.isEmpty
                              ? colors.success
                              : colors.warning)
                          .withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
                ),
                child: Text(
                  anomalyText,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: stats.anomalies.isEmpty
                        ? colors.success
                        : colors.warning,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _UsageChart extends StatelessWidget {
  const _UsageChart({required this.series, required this.colors});

  final List<TimeSeriesBucket> series;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    if (series.isEmpty) return const SizedBox.shrink();
    final maxV = series.fold<double>(
      0,
      (a, b) => b.consumption > a ? b.consumption : a,
    );
    if (maxV == 0) return const SizedBox.shrink();
    return SizedBox(
      height: 80,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: series
            .take(30)
            .map((bucket) {
              final h = (bucket.consumption / maxV).clamp(0.0, 1.0) * 80;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 1),
                  child: Container(
                    height: h == 0 ? 2 : h,
                    decoration: BoxDecoration(
                      color: colors.accent,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              );
            })
            .toList(growable: false),
      ),
    );
  }
}

// ─── Devices section ─────────────────────────────────────────────────────────

class _DevicesSection extends ConsumerWidget {
  const _DevicesSection({required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(deviceListControllerProvider(meter.id));

    final children = <Widget>[];
    switch (state.status) {
      case DeviceListStatus.initial:
      case DeviceListStatus.loading:
        children.add(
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
      case DeviceListStatus.failure:
        children.add(
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.sm),
            child: Text(
              l10n.utilitiesDevicesLoadError,
              style: TextStyle(color: colors.danger, fontSize: 13),
            ),
          ),
        );
        break;
      case DeviceListStatus.empty:
        children.add(
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.sm),
            child: Text(
              l10n.utilitiesDevicesEmptyInline,
              style: TextStyle(fontSize: 13, color: colors.inkMuted),
            ),
          ),
        );
        break;
      case DeviceListStatus.loaded:
        for (final d in state.devices) {
          children.add(
            Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
              child: Row(
                children: [
                  Icon(Icons.devices_other, size: 18, color: colors.inkSoft),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: Text(
                      d.name,
                      style: TextStyle(fontSize: 14, color: colors.ink),
                    ),
                  ),
                  if (d.externalId != null && d.externalId!.isNotEmpty)
                    Text(
                      d.externalId!,
                      style: TextStyle(fontSize: 12, color: colors.inkMuted),
                    ),
                ],
              ),
            ),
          );
        }
        children.add(
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () =>
                  context.push(AppRoutes.utilitiesDevices(meter.id)),
              child: Text(l10n.utilitiesContractsManageCta),
            ),
          ),
        );
        break;
    }

    return SectionCard(
      title: l10n.utilitiesDevicesSectionTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}

// ─── Contracts section ───────────────────────────────────────────────────────

class _ContractsSection extends ConsumerWidget {
  const _ContractsSection({required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(contractListControllerProvider(meter.id));

    final children = <Widget>[];
    switch (state.status) {
      case ContractListStatus.initial:
      case ContractListStatus.loading:
        children.add(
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
      case ContractListStatus.failure:
        children.add(
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.sm),
            child: Text(
              l10n.utilitiesContractLoadError,
              style: TextStyle(color: colors.danger, fontSize: 13),
            ),
          ),
        );
        break;
      case ContractListStatus.empty:
        children.add(
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.sm),
            child: Text(
              l10n.utilitiesContractsEmptyInline,
              style: TextStyle(fontSize: 13, color: colors.inkMuted),
            ),
          ),
        );
        children.add(
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.tonal(
              onPressed: () =>
                  context.push(AppRoutes.utilitiesContracts(meter.id)),
              child: Text(l10n.utilitiesAddContractCta),
            ),
          ),
        );
        break;
      case ContractListStatus.loaded:
        for (final c in state.contracts) {
          children.add(
            Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
              child: Row(
                children: [
                  Icon(
                    Icons.description_outlined,
                    size: 18,
                    color: colors.inkSoft,
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: Text(
                      '${c.provider} · ${c.currency}',
                      style: TextStyle(fontSize: 14, color: colors.ink),
                    ),
                  ),
                  Text(
                    c.billingModel.name,
                    style: TextStyle(fontSize: 12, color: colors.inkMuted),
                  ),
                ],
              ),
            ),
          );
        }
        children.add(
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () =>
                  context.push(AppRoutes.utilitiesContracts(meter.id)),
              child: Text(l10n.utilitiesContractsManageCta),
            ),
          ),
        );
        break;
    }

    return SectionCard(
      title: l10n.utilitiesContractsSectionTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}

// ─── Readings section ────────────────────────────────────────────────────────

class _ReadingsSection extends ConsumerStatefulWidget {
  const _ReadingsSection({required this.meter});

  final MeterOut meter;

  @override
  ConsumerState<_ReadingsSection> createState() => _ReadingsSectionState();
}

class _ReadingsSectionState extends ConsumerState<_ReadingsSection> {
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
            _ReadingRow(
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
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () =>
                    context.push(AppRoutes.utilitiesReadings(widget.meter.id)),
                child: Text(l10n.utilitiesContractsManageCta),
              ),
            ),
          );
        }
        break;
    }

    return SectionCard(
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
              alignment: Alignment.centerRight,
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
                        DateFormat('d MMM yyyy, HH:mm').format(pickedDate),
                      ),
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
  }

  Future<void> _confirmDelete(
    BuildContext context,
    AppLocalizations l10n,
    MeterReadingOut reading,
  ) async {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.utilitiesReadingDeleteTitle),
        content: Text(
          l10n.utilitiesReadingDeleteBody(
            reading.value.toString(),
            DateFormat('d MMM yyyy, HH:mm').format(reading.readingAt),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.utilitiesInlineCancelAction),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: colors.danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.utilitiesMeterHeaderDelete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(readingHistoryControllerProvider(widget.meter.id).notifier)
          .deleteReading(widget.meter.id, reading.id);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesReadingDeleteSuccess)),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesReadingDeleteError)),
      );
    }
  }
}

class _ReadingRow extends StatelessWidget {
  const _ReadingRow({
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
    final date = DateFormat('d MMM yyyy, HH:mm').format(reading.readingAt);
    final typeLabel = readingTypeLabel(l10n, reading.readingType);
    final sourceLabel = readingSourceLabel(l10n, reading.source);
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

// ─── Prepayment adjustments section ──────────────────────────────────────────

class _PrepaymentSection extends ConsumerWidget {
  const _PrepaymentSection({required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final contracts = ref
        .watch(contractListControllerProvider(meter.id))
        .contracts;
    final contractId = contracts.isNotEmpty ? contracts.first.id : null;
    final prepayState = contractId == null
        ? null
        : ref.watch(contractPrepaymentListControllerProvider(contractId));

    final children = <Widget>[];
    if (contractId == null) {
      children.add(
        Padding(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          child: Text(
            l10n.utilitiesContractsNoContractSelected,
            style: TextStyle(fontSize: 13, color: colors.inkMuted),
          ),
        ),
      );
    } else if (prepayState == null) {
      children.add(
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
    } else {
      switch (prepayState.status) {
        case PrepaymentListStatus.initial:
        case PrepaymentListStatus.loading:
          children.add(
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
        case PrepaymentListStatus.failure:
          children.add(
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              child: Text(
                l10n.utilitiesDeleteContractError,
                style: TextStyle(color: colors.danger, fontSize: 13),
              ),
            ),
          );
          break;
        case PrepaymentListStatus.empty:
          children.add(
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              child: Text(
                l10n.utilitiesPrepaymentEmptyInline,
                style: TextStyle(fontSize: 13, color: colors.inkMuted),
              ),
            ),
          );
          break;
        case PrepaymentListStatus.loaded:
          for (final a in prepayState.items) {
            children.add(
              _PrepaymentRow(
                item: a,
                onEdit: () =>
                    _editAdjustment(context, ref, l10n, contractId, a),
                onDelete: () =>
                    _deleteAdjustment(context, ref, l10n, contractId, a),
              ),
            );
          }
          break;
      }
      children.add(
        _PrepaymentInlineAdd(contractId: contractId, meterId: meter.id),
      );
    }

    return SectionCard(
      title: l10n.utilitiesPrepaymentSectionTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  Future<void> _editAdjustment(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String contractId,
    PrepaymentAdjustmentOut a,
  ) async {
    final amountController = TextEditingController(text: a.amount.toString());
    final noteController = TextEditingController(text: a.note);
    DateTime pickedDate = a.effectiveFrom;
    bool submitting = false;
    String? amountError;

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
          builder: (ctx, setLocal) => Padding(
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
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(ctx).extension<HoomiColors>()!.ink,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: amountController,
                  enabled: !submitting,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesInlineAmountLabel,
                    errorText: amountError,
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
                          setLocal(() {
                            pickedDate = date;
                          });
                        },
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: l10n.utilitiesInlineDateLabel,
                    ),
                    child: Text(DateFormat('d MMM yyyy').format(pickedDate)),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextField(
                  controller: noteController,
                  enabled: !submitting,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesInlineNoteLabel,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: submitting ? null : () => Navigator.pop(ctx),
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
                                  amountController.text.trim(),
                                );
                                if (parsed == null) {
                                  setLocal(
                                    () => amountError =
                                        l10n.utilitiesReadingValueRequired,
                                  );
                                  return;
                                }
                                setLocal(() {
                                  submitting = true;
                                  amountError = null;
                                });
                                try {
                                  await ref
                                      .read(
                                        contractPrepaymentListControllerProvider(
                                          contractId,
                                        ).notifier,
                                      )
                                      .patch(
                                        a.id,
                                        PrepaymentAdjustmentUpdate(
                                          amount: parsed,
                                          effectiveFrom: pickedDate,
                                          note: noteController.text,
                                        ),
                                      );
                                  if (!ctx.mounted) return;
                                  Navigator.pop(ctx);
                                } catch (_) {
                                  setLocal(() {
                                    submitting = false;
                                  });
                                  if (ctx.mounted) {
                                    ScaffoldMessenger.of(ctx).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          l10n.utilitiesPrepaymentUpdateError,
                                        ),
                                      ),
                                    );
                                  }
                                }
                              },
                        child: Text(l10n.utilitiesReadingSaveChanges),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
    amountController.dispose();
    noteController.dispose();
  }

  Future<void> _deleteAdjustment(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String contractId,
    PrepaymentAdjustmentOut a,
  ) async {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.utilitiesReadingDeleteTitle),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.utilitiesInlineCancelAction),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: colors.danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.utilitiesMeterHeaderDelete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(contractPrepaymentListControllerProvider(contractId).notifier)
          .delete(a.id);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesPrepaymentDeleteSuccess)),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesPrepaymentDeleteError)),
      );
    }
  }
}

class _PrepaymentRow extends StatelessWidget {
  const _PrepaymentRow({
    required this.item,
    required this.onEdit,
    required this.onDelete,
  });

  final PrepaymentAdjustmentOut item;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final date = DateFormat('d MMM yyyy').format(item.effectiveFrom);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colors.hairlineSoft)),
      ),
      child: Row(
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
                  item.amount.toStringAsFixed(2),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: colors.ink,
                  ),
                ),
                if (item.note.isNotEmpty)
                  Text(
                    item.note,
                    style: TextStyle(fontSize: 12, color: colors.inkSoft),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.utilitiesInlineEditTooltip,
            icon: const Icon(Icons.edit_outlined, size: 18),
            onPressed: onEdit,
          ),
          IconButton(
            tooltip: l10n.utilitiesInlineDeleteTooltip,
            icon: Icon(Icons.delete_outline, size: 18, color: colors.danger),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

class _PrepaymentInlineAdd extends ConsumerStatefulWidget {
  const _PrepaymentInlineAdd({required this.contractId, required this.meterId});

  final String contractId;
  final String meterId;

  @override
  ConsumerState<_PrepaymentInlineAdd> createState() =>
      _PrepaymentInlineAddState();
}

class _PrepaymentInlineAddState extends ConsumerState<_PrepaymentInlineAdd> {
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  DateTime _date = DateTime.now();
  bool _submitting = false;
  String? _amountError;

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _submit(AppLocalizations l10n) async {
    final text = _amountController.text.trim();
    final parsed = double.tryParse(text);
    if (parsed == null) {
      setState(() => _amountError = l10n.utilitiesReadingValueRequired);
      return;
    }
    setState(() {
      _submitting = true;
      _amountError = null;
    });
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(
            contractPrepaymentListControllerProvider(
              widget.contractId,
            ).notifier,
          )
          .add(
            PrepaymentAdjustmentCreate(
              amount: parsed,
              effectiveFrom: _date,
              note: _noteController.text,
            ),
          );
      if (!mounted) return;
      _amountController.clear();
      _noteController.clear();
      setState(() {
        _submitting = false;
        _date = DateTime.now();
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesPrepaymentAddError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.only(top: HoomiSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.utilitiesPrepaymentAddCta,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: colors.inkSoft,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _amountController,
                  enabled: !_submitting,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: l10n.utilitiesInlineAmountLabel,
                    errorText: _amountError,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Expanded(
                child: InkWell(
                  onTap: _submitting
                      ? null
                      : () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: _date,
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now().add(
                              const Duration(days: 1),
                            ),
                          );
                          if (picked != null) {
                            setState(() => _date = picked);
                          }
                        },
                  child: InputDecorator(
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: l10n.utilitiesInlineDateLabel,
                    ),
                    child: Text(
                      DateFormat('d MMM yyyy').format(_date),
                      style: TextStyle(fontSize: 14, color: colors.ink),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          TextField(
            controller: _noteController,
            enabled: !_submitting,
            decoration: InputDecoration(
              isDense: true,
              hintText: l10n.utilitiesInlineNoteLabel,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.tonal(
              onPressed: _submitting ? null : () => _submit(l10n),
              child: Text(l10n.utilitiesInlineAddAction),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Payments section ────────────────────────────────────────────────────────

class _PaymentsSection extends ConsumerWidget {
  const _PaymentsSection({required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final contracts = ref
        .watch(contractListControllerProvider(meter.id))
        .contracts;
    final contractId = contracts.isNotEmpty ? contracts.first.id : null;
    final state = contractId == null
        ? null
        : ref.watch(contractPaymentListControllerProvider(contractId));

    final total = state?.items.fold<double>(0, (a, p) => a + p.amount) ?? 0;

    final children = <Widget>[];
    if (contractId == null) {
      children.add(
        Padding(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          child: Text(
            l10n.utilitiesContractsNoContractSelected,
            style: TextStyle(fontSize: 13, color: colors.inkMuted),
          ),
        ),
      );
    } else if (state == null) {
      children.add(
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
    } else {
      if (state.items.isNotEmpty) {
        children.add(
          Container(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
            child: Row(
              children: [
                Text(
                  l10n.utilitiesPaymentTotalLabel,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: colors.inkSoft,
                  ),
                ),
                const Spacer(),
                Text(
                  total.toStringAsFixed(2),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: colors.ink,
                  ),
                ),
              ],
            ),
          ),
        );
      }
      switch (state.status) {
        case PaymentListStatus.initial:
        case PaymentListStatus.loading:
          children.add(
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
        case PaymentListStatus.failure:
          children.add(
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              child: Text(
                l10n.utilitiesDeleteContractError,
                style: TextStyle(color: colors.danger, fontSize: 13),
              ),
            ),
          );
          break;
        case PaymentListStatus.empty:
          children.add(
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              child: Text(
                l10n.utilitiesPaymentEmptyInline,
                style: TextStyle(fontSize: 13, color: colors.inkMuted),
              ),
            ),
          );
          break;
        case PaymentListStatus.loaded:
          for (final p in state.items) {
            children.add(
              _PaymentRow(
                payment: p,
                onEdit: () => _editPayment(context, ref, l10n, contractId, p),
                onDelete: () =>
                    _deletePayment(context, ref, l10n, contractId, p),
              ),
            );
          }
          break;
      }
      children.add(
        _PaymentInlineAdd(contractId: contractId, meterId: meter.id),
      );
    }

    return SectionCard(
      title: l10n.utilitiesPaymentSectionTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  Future<void> _editPayment(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String contractId,
    MeterPaymentOut p,
  ) async {
    final amountController = TextEditingController(text: p.amount.toString());
    final noteController = TextEditingController(text: p.note);
    DateTime pickedDate = p.paidAt;
    bool submitting = false;
    String? amountError;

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
          builder: (ctx, setLocal) => Padding(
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
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(ctx).extension<HoomiColors>()!.ink,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: amountController,
                  enabled: !submitting,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesInlineAmountLabel,
                    errorText: amountError,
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
                          setLocal(() {
                            pickedDate = date;
                          });
                        },
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: l10n.utilitiesInlineDateLabel,
                    ),
                    child: Text(DateFormat('d MMM yyyy').format(pickedDate)),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextField(
                  controller: noteController,
                  enabled: !submitting,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesInlineNoteLabel,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: submitting ? null : () => Navigator.pop(ctx),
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
                                  amountController.text.trim(),
                                );
                                if (parsed == null) {
                                  setLocal(
                                    () => amountError =
                                        l10n.utilitiesReadingValueRequired,
                                  );
                                  return;
                                }
                                setLocal(() {
                                  submitting = true;
                                  amountError = null;
                                });
                                try {
                                  await ref
                                      .read(
                                        contractPaymentListControllerProvider(
                                          contractId,
                                        ).notifier,
                                      )
                                      .patch(
                                        p.id,
                                        MeterPaymentUpdate(
                                          amount: parsed,
                                          paidAt: pickedDate,
                                          note: noteController.text,
                                        ),
                                      );
                                  if (!ctx.mounted) return;
                                  Navigator.pop(ctx);
                                } catch (_) {
                                  setLocal(() {
                                    submitting = false;
                                  });
                                  if (ctx.mounted) {
                                    ScaffoldMessenger.of(ctx).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          l10n.utilitiesPaymentUpdateError,
                                        ),
                                      ),
                                    );
                                  }
                                }
                              },
                        child: Text(l10n.utilitiesReadingSaveChanges),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
    amountController.dispose();
    noteController.dispose();
  }

  Future<void> _deletePayment(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String contractId,
    MeterPaymentOut p,
  ) async {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.utilitiesReadingDeleteTitle),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.utilitiesInlineCancelAction),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: colors.danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.utilitiesMeterHeaderDelete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(contractPaymentListControllerProvider(contractId).notifier)
          .delete(p.id);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesPaymentDeleteSuccess)),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesPaymentDeleteError)),
      );
    }
  }
}

class _PaymentRow extends StatelessWidget {
  const _PaymentRow({
    required this.payment,
    required this.onEdit,
    required this.onDelete,
  });

  final MeterPaymentOut payment;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final date = DateFormat('d MMM yyyy').format(payment.paidAt);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colors.hairlineSoft)),
      ),
      child: Row(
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
                  payment.amount.toStringAsFixed(2),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: colors.ink,
                  ),
                ),
                if (payment.note.isNotEmpty)
                  Text(
                    payment.note,
                    style: TextStyle(fontSize: 12, color: colors.inkSoft),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.utilitiesInlineEditTooltip,
            icon: const Icon(Icons.edit_outlined, size: 18),
            onPressed: onEdit,
          ),
          IconButton(
            tooltip: l10n.utilitiesInlineDeleteTooltip,
            icon: Icon(Icons.delete_outline, size: 18, color: colors.danger),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

class _PaymentInlineAdd extends ConsumerStatefulWidget {
  const _PaymentInlineAdd({required this.contractId, required this.meterId});

  final String contractId;
  final String meterId;

  @override
  ConsumerState<_PaymentInlineAdd> createState() => _PaymentInlineAddState();
}

class _PaymentInlineAddState extends ConsumerState<_PaymentInlineAdd> {
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  DateTime _date = DateTime.now();
  bool _submitting = false;
  String? _amountError;

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _submit(AppLocalizations l10n) async {
    final parsed = double.tryParse(_amountController.text.trim());
    if (parsed == null) {
      setState(() => _amountError = l10n.utilitiesReadingValueRequired);
      return;
    }
    setState(() {
      _submitting = true;
      _amountError = null;
    });
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(
            contractPaymentListControllerProvider(widget.contractId).notifier,
          )
          .add(
            MeterPaymentCreate(
              amount: parsed,
              paidAt: _date,
              note: _noteController.text,
            ),
          );
      if (!mounted) return;
      _amountController.clear();
      _noteController.clear();
      setState(() {
        _submitting = false;
        _date = DateTime.now();
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesPaymentAddError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.only(top: HoomiSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.utilitiesPaymentAddCta,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: colors.inkSoft,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _amountController,
                  enabled: !_submitting,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: l10n.utilitiesInlineAmountLabel,
                    errorText: _amountError,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Expanded(
                child: InkWell(
                  onTap: _submitting
                      ? null
                      : () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: _date,
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now().add(
                              const Duration(days: 1),
                            ),
                          );
                          if (picked != null) {
                            setState(() => _date = picked);
                          }
                        },
                  child: InputDecorator(
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: l10n.utilitiesInlineDateLabel,
                    ),
                    child: Text(
                      DateFormat('d MMM yyyy').format(_date),
                      style: TextStyle(fontSize: 14, color: colors.ink),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          TextField(
            controller: _noteController,
            enabled: !_submitting,
            decoration: InputDecoration(
              isDense: true,
              hintText: l10n.utilitiesInlineNoteLabel,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.tonal(
              onPressed: _submitting ? null : () => _submit(l10n),
              child: Text(l10n.utilitiesInlineAddAction),
            ),
          ),
        ],
      ),
    );
  }
}
