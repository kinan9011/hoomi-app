import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../../data/location_detail_controller.dart';

class LocationBulkProgressDialog extends ConsumerWidget {
  const LocationBulkProgressDialog({super.key, required this.locationId});

  final String locationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final progress = ref.watch(
      locationDetailControllerProvider(
        locationId,
      ).select((s) => s.bulkProgress),
    );
    if (progress == null) return const SizedBox.shrink();
    final value = progress.total == 0 ? null : progress.done / progress.total;
    return AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.locationBulkProgressLabel(progress.done, progress.total)),
          const SizedBox(height: 12),
          LinearProgressIndicator(value: value),
          const SizedBox(height: 12),
          Text(progress.currentLabel),
        ],
      ),
      actions: [
        TextButton(
          onPressed: progress.status == BulkProgressStatus.cancelling
              ? null
              : () => ref
                    .read(locationDetailControllerProvider(locationId).notifier)
                    .cancelBulkProgress(),
          child: Text(l10n.locationBulkCancel),
        ),
      ],
    );
  }
}
