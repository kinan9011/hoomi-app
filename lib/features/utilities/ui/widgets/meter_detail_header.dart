import 'package:flutter/material.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/utilities_models.dart';
import 'utilities_meter_card.dart';

class MeterDetailMeterHeader extends StatelessWidget {
  const MeterDetailMeterHeader({super.key, required this.meter});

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
