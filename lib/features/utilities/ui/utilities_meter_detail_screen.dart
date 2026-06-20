import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_meter_form_controller.dart';
import '../data/utilities_repository.dart';
import '../models/utilities_models.dart';
import 'widgets/utilities_meter_card.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────

final _meterDetailProvider = FutureProvider.autoDispose
    .family<MeterOut, String>(
      (ref, id) => ref.watch(utilitiesRepositoryProvider).fetchMeter(id),
    );

final _haIngestionProvider = FutureProvider.autoDispose
    .family<HaIngestionOut?, String>(
      (ref, meterId) =>
          ref.watch(utilitiesRepositoryProvider).fetchHaIngestion(meterId),
    );

// ─── Screen ───────────────────────────────────────────────────────────────────

/// Read-only detail view for a single utility meter with edit/delete actions.
class UtilitiesMeterDetailScreen extends ConsumerWidget {
  const UtilitiesMeterDetailScreen({super.key, required this.meterId});

  final String meterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final meterAsync = ref.watch(_meterDetailProvider(meterId));

    return meterAsync.when(
      loading: () => const Scaffold(body: LoadingView()),
      error: (e, _) => Scaffold(
        body: ErrorView(
          message: l10n.utilitiesErrorState,
          retryLabel: l10n.retry,
          onRetry: () => ref.refresh(_meterDetailProvider(meterId)),
        ),
      ),
      data: (meter) => _buildDetail(context, ref, meter, l10n),
    );
  }

  Widget _buildDetail(
    BuildContext context,
    WidgetRef ref,
    MeterOut meter,
    AppLocalizations l10n,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Scaffold(
      appBar: AppBar(
        title: Text(meter.name),
        actions: [
          IconButton(
            tooltip: l10n.utilitiesEditMeterTooltip,
            icon: const Icon(Icons.edit_outlined),
            onPressed: () =>
                context.push(AppRoutes.utilitiesMeterEdit(meterId)),
          ),
          IconButton(
            tooltip: l10n.utilitiesDeleteMeterTooltip,
            icon: Icon(Icons.delete_outline, color: colors.danger),
            onPressed: () => _showDeleteSheet(context, ref, meter, l10n),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _MeterTypeChip(meter: meter),
              const SizedBox(height: HoomiSpacing.lg),
              _DetailRow(
                label: l10n.utilitiesMeterUnitDetailLabel,
                value: Text(meter.unit),
              ),
              Divider(color: colors.hairlineSoft),
              _DetailRow(
                label: l10n.utilitiesMeterIconDetailLabel,
                value: Icon(
                  meterTypeIcon(meter.type),
                  size: 20,
                  color: meterTypeColor(colors, meter.type),
                ),
              ),
              if (meter.notes.isNotEmpty) ...[
                Divider(color: colors.hairlineSoft),
                _DetailRow(
                  label: l10n.utilitiesMeterNotesDetailLabel,
                  value: Text(meter.notes),
                ),
              ],
              Divider(color: colors.hairlineSoft),
              ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  vertical: HoomiSpacing.xs,
                  horizontal: 0,
                ),
                leading: Icon(
                  Icons.description_outlined,
                  color: colors.inkSoft,
                  size: 22,
                ),
                title: Text(
                  l10n.utilitiesContractsRowLabel,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                ),
                trailing: Icon(
                  Icons.chevron_right,
                  color: colors.inkMuted,
                  size: 20,
                ),
                onTap: () =>
                    context.push(AppRoutes.utilitiesContracts(meterId)),
              ),
              Divider(color: colors.hairlineSoft),
              ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  vertical: HoomiSpacing.xs,
                  horizontal: 0,
                ),
                leading: Icon(
                  Icons.history_outlined,
                  color: colors.inkSoft,
                  size: 22,
                ),
                title: Text(
                  l10n.utilitiesReadingsRowLabel,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                ),
                trailing: Icon(
                  Icons.chevron_right,
                  color: colors.inkMuted,
                  size: 20,
                ),
                onTap: () => context.push(AppRoutes.utilitiesReadings(meterId)),
              ),
              Divider(color: colors.hairlineSoft),
              ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  vertical: HoomiSpacing.xs,
                  horizontal: 0,
                ),
                leading: Icon(
                  Icons.devices_outlined,
                  color: colors.inkSoft,
                  size: 22,
                ),
                title: Text(
                  l10n.utilitiesDevicesRowLabel,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                ),
                trailing: Icon(
                  Icons.chevron_right,
                  color: colors.inkMuted,
                  size: 20,
                ),
                onTap: () => context.push(AppRoutes.utilitiesDevices(meterId)),
              ),
              Divider(color: colors.hairlineSoft),
              ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  vertical: HoomiSpacing.xs,
                  horizontal: 0,
                ),
                leading: Icon(
                  Icons.query_stats_outlined,
                  color: colors.inkSoft,
                  size: 22,
                ),
                title: Text(
                  l10n.utilitiesCostEngineRowLabel,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                ),
                trailing: Icon(
                  Icons.chevron_right,
                  color: colors.inkMuted,
                  size: 20,
                ),
                onTap: () =>
                    context.push(AppRoutes.utilitiesCostEngine(meterId)),
              ),
              Divider(color: colors.hairlineSoft),
              ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  vertical: HoomiSpacing.xs,
                  horizontal: 0,
                ),
                leading: Icon(
                  Icons.show_chart_outlined,
                  color: colors.inkSoft,
                  size: 22,
                ),
                title: Text(
                  l10n.utilitiesStatsRowLabel,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                ),
                trailing: Icon(
                  Icons.chevron_right,
                  color: colors.inkMuted,
                  size: 20,
                ),
                onTap: () => context.push(AppRoutes.utilitiesStats(meterId)),
              ),
              ref.watch(_haIngestionProvider(meterId)).when(
                    loading: () => const SizedBox.shrink(),
                    error: (_, _) => const SizedBox.shrink(),
                    data: (ha) {
                      if (ha == null || ha.devices.isEmpty) {
                        return const SizedBox.shrink();
                      }
                      return _HaIngestionCard(ha: ha);
                    },
                  ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteSheet(
    BuildContext context,
    WidgetRef ref,
    MeterOut meter,
    AppLocalizations l10n,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    showModalBottomSheet<void>(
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
              'Delete ${meter.name}?',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.utilitiesDeleteMeterBody,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.xl),
            Semantics(
              button: true,
              label: l10n.utilitiesDeleteMeterConfirm,
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: colors.danger),
                  onPressed: () async {
                    Navigator.pop(ctx);
                    await _doDelete(context, ref, meter, l10n);
                  },
                  child: Text(l10n.utilitiesDeleteMeterConfirm),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.utilitiesDeleteMeterCancel),
            ),
            const SizedBox(height: HoomiSpacing.lg),
          ],
        ),
      ),
    );
  }

  Future<void> _doDelete(
    BuildContext context,
    WidgetRef ref,
    MeterOut meter,
    AppLocalizations l10n,
  ) async {
    final formController = ref.read(
      utilitiesMeterFormControllerProvider.notifier,
    );
    try {
      await formController.deleteMeter(meter.id);
      if (!context.mounted) return;
      context.pop();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.utilitiesDeleteMeterSuccess)));
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.utilitiesDeleteMeterError)));
    }
  }
}

// ─── Private Widgets ──────────────────────────────────────────────────────────

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final Widget value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: colors.inkSoft,
              ),
            ),
          ),
          Expanded(flex: 2, child: value),
        ],
      ),
    );
  }
}

class _HaIngestionCard extends StatelessWidget {
  const _HaIngestionCard({required this.ha});

  final HaIngestionOut ha;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(top: HoomiSpacing.md),
      child: HoomiCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.utilitiesHaSectionTitle, style: theme.textTheme.titleMedium),
            const SizedBox(height: HoomiSpacing.sm),
            ...ha.devices.map(
              (device) => _DetailRow(
                label: device.deviceName,
                value: Text(
                  '${device.consumptionKwh.toStringAsFixed(2)} kWh '
                  '(${device.percentageShare.toStringAsFixed(0)}%)',
                  style: TextStyle(fontSize: 14, color: colors.ink),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MeterTypeChip extends StatelessWidget {
  const _MeterTypeChip({required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final icon = meterTypeIcon(meter.type);
    final label = meterTypeLabel(l10n, meter.type);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: colors.accentSoft,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.accent),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: colors.accent),
          const SizedBox(width: HoomiSpacing.xs),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: colors.accent,
            ),
          ),
        ],
      ),
    );
  }
}
