import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/utilities_meters_controller.dart';
import '../../models/utilities_models.dart';
import 'utilities_meter_card.dart';

/// Quick-create step 1 for a meter reading: pick which meter, then the
/// caller opens `UtilitiesReadingFormSheet(meterId:)`. Pops the picked
/// [MeterOut.id], or null if dismissed.
class UtilitiesMeterPickerSheet extends ConsumerWidget {
  const UtilitiesMeterPickerSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(utilitiesMetersControllerProvider);

    return SafeArea(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 480),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.utilitiesMeterPickerTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: HoomiSpacing.md),
              if (state.status == UtilitiesMetersStatus.loading &&
                  state.meters.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(HoomiSpacing.md),
                  child: LoadingView(),
                )
              else if (state.meters.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: Text(l10n.utilitiesMeterPickerEmpty),
                )
              else
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: state.meters.length,
                    itemBuilder: (context, index) {
                      final meter = state.meters[index];
                      return HRow(
                        divider: index > 0,
                        leading: MeterThumb(meter: meter, size: 40),
                        title: Text(meter.name),
                        onTap: () => Navigator.of(context).pop(meter.id),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
