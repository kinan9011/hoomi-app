import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/utilities_contract_list_controller.dart';
import '../../data/utilities_device_list_controller.dart';
import '../../data/utilities_meter_form_controller.dart';
import '../../data/utilities_payment_list_controller.dart';
import '../../data/utilities_prepayment_list_controller.dart';
import '../../data/utilities_reading_edit_controller.dart';
import '../../data/utilities_reading_history_controller.dart';
import '../../data/utilities_repository.dart';
import '../../models/utilities_models.dart';
import '../utilities_csv_import_sheet.dart';
import '../utilities_meter_detail_screen.dart';
import 'utilities_meter_card.dart';
import 'utilities_meter_edit_sheet.dart';
import 'utilities_reading_form_sheet.dart';
import 'meter_detail_section_card.dart';
import 'meter_detail_usage_section.dart';
import 'meter_detail_contracts_section.dart';
import 'meter_detail_header.dart';

class MeterDetailMeterHeader extends StatelessWidget {
  const MeterDetailMeterHeader({required this.meter});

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
