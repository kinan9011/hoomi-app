import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/utilities_contract_list_controller.dart';
import '../../data/utilities_device_list_controller.dart';
import '../../models/utilities_models.dart';
import '../utilities_meter_detail_screen.dart';

String _fmt(double v) {
  if (v.abs() >= 100) return v.toStringAsFixed(0);
  if (v.abs() >= 10) return v.toStringAsFixed(1);
  return v.toStringAsFixed(2);
}

class MeterDetailDevicesSection extends ConsumerWidget {
  const MeterDetailDevicesSection({super.key, required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(deviceListControllerProvider(meter.id));
    // Per-sub-meter consumption for the current window (deviceId -> consumed).
    final consumedByDevice = <String, double>{
      for (final b
          in ref
                  .watch(meterStatsProvider(meter.id))
                  .valueOrNull
                  ?.deviceBreakdown ??
              const <DeviceBreakdownItem>[])
        b.deviceId: b.consumed,
    };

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
                  if (consumedByDevice[d.id] case final used?)
                    Text(
                      '${_fmt(used)} ${meter.unit}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: colors.ink,
                      ),
                    )
                  else if (d.externalId != null && d.externalId!.isNotEmpty)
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
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: () => context.push(Routes.meterDevices_(id: meter.id)),
              child: Text(l10n.utilitiesContractsManageCta),
            ),
          ),
        );
        break;
    }

    return MeterDetailSectionCard(
      title: l10n.utilitiesDevicesSectionTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}

class MeterDetailContractsSection extends ConsumerWidget {
  const MeterDetailContractsSection({super.key, required this.meter});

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
            alignment: AlignmentDirectional.centerEnd,
            child: FilledButton.tonal(
              onPressed: () =>
                  context.push(Routes.meterContracts_(id: meter.id)),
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
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: () =>
                  context.push(Routes.meterContracts_(id: meter.id)),
              child: Text(l10n.utilitiesContractsManageCta),
            ),
          ),
        );
        break;
    }

    return MeterDetailSectionCard(
      title: l10n.utilitiesContractsSectionTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}
